/*
 순위 함수 실습 퀴즈
 - 회사내 근무기간 순위(hiredate) : 공동 순위가 있을 경우 차순위는 밀려서 순위 정함
 - 부서별로 가장 급여가 높은/낮은 순으로 순위 : 공동 순위 시 차순위는 밀리지 않음
 - 부서별 가장 급여가 높은 직원 정보 : 공동 순위는 없으며 반드시 고유 순위를 정함
 - 부서별 급여 top2 직원 정보 : 공동 순위는 없으며 반드시 고유 순위를 정함
 - 부서별 가장 급여가 높은 직원과 가장 급여가 낮은 직원 정보. 공동 순위는 없으며 반드시 고유 순위를 정함
 - 회사내 커미션 순위
*/

/*
 * 모두 공동순위가 있다는 조건 하에
 * rank() : 공동순위 출력 후 차순위 건너뜀 (ex. 1,2,2,4)
 * dense_rank() : 공동순위 출력 후 차순위 포함 출력 (ex. 1,2,2,3)
 * row_number() : 공동순위 생략, 정렬기준 값 동일한 경우 추가 정렬조건 부여하지 않는 이상 어떤 기준 순으로 출력되는지 미지수
 * ㄴ 하지만, 매 출력마다 바뀌진 않음 : RDBMS 고유의 매커니즘을 따를 뿐 > 고정 노출
 */

/* 1. 순위 함수 실습 */

-- 회사내 근무 기간 순위(hiredate) : 공동 순위가 있을 경우 차순위는 밀려서 순위 정함

-- 내가 작성한 코드 (rank 사용 판단)
select *
	, rank() over (order by hiredate)
from hr.emp

-- 부서별로 가장 급여가 높은/낮은 순으로 순위: 공동 순위 시 차순위는 밀리지 않음.
-- 내가 작성한 코드 (dense_rank 사용 판단)
select *
	, dense_rank() over (partition by deptno order by sal desc) as rank_desc
	, dense_rank() over (partition by deptno order by sal) as rank_asc
from hr.emp;

-- 부서별 가장 급여가 높은 직원 정보:  공동 순위는 없으며 반드시 고유 순위를 정함.  

-- 내가 작성한 코드 : row_number 활용하여 직원 정보는 뽑았으나, 가장 높은 사람만 뽑는건 어려웠음
select *
	,row_number() over (partition by deptno order by sal desc) as sal_desc
	,row_number() over (partition by deptno order by sal ) as sal_asc
from hr.emp;

-- 정답코드
select *
from (select *
	,row_number() over (partition by deptno order by sal desc) as sal_rn
from hr.emp)
a where sal_rn = 1;
-- 서브쿼리 뒤에 a를 붙이는 이유 :
-- 서브쿼리 조회 결과를 하나의 테이블처럼 사용하기 위해 별칭 사용


-- 부서별 급여 top 2 직원 정보: 공동 순위는 없으며 반드시 고유 순위를 정함. 
-- 내가 작성한 코드
select *
from (select *, 
		row_number() over (partition by deptno order by sal desc) as sal_rn
		from hr.emp)
a where sal_rn <= 2;
		
-- 실습 코드		
select *
from (select *
	,row_number() over (partition by deptno order by sal desc) as sal_rn
from hr.emp)
a where sal_rn <= 2;

-- 부서별 가장 급여가 높은 직원과 가장 급여가 낮은 직원 정보. 공동 순위는 없으며 반드시 고유 순위를 정함

-- 1순위 : 부서별 가장 급여가 높은 직원과 가장 낮은 직원 정보 추출 (row_number절 2개 작성하기) 
-- 2순위 : 1순위에서 작성한 정보를 기반으로 조건 추가

-- 내가 작성한 코드
select * 
	,case when sal_rn_desc = 1 then 'TOP' else 'BOTTOM' end as gubun
from ( 
	select * , 
		row_number() over (partition by deptno order by sal desc) as sal_rn_desc,
		row_number() over (partition by deptno order by sal ) as sal_rn_asc
	from hr.emp)
a where sal_rn_desc = 1 or sal_rn_asc = 1;

-- 실습코드
select a.*
	, case when sal_rn_desc=1 then 'top'
	       when sal_rn_asc=1 then 'bottom'
	       else 'middle' end as gubun
from (
	select a.*
		, row_number() over (partition by deptno order by sal desc) as sal_rn_desc
		, row_number() over (partition by deptno order by sal asc) as sal_rn_asc
	from hr.emp a
) a where sal_rn_desc = 1 or sal_rn_asc=1;


-- 부서별 가장 급여가 높은 직원과 가장 급여가 낮은 직원 정보 그리고 두 직원값의 급여차이도 함께 추출. 공동 순위는 없으며 반드시 고유 순위를 정함

-- 내가 작성한 코드
with temp_03 as (
	select * 
		,case when sal_rn_desc = 1 then 'TOP' else 'BOTTOM' end as gubun
	from ( 
		select * , 
			row_number() over (partition by deptno order by sal desc) as sal_rn_desc,
			row_number() over (partition by deptno order by sal ) as sal_rn_asc
		from hr.emp)
	a where sal_rn_desc = 1 or sal_rn_asc = 1),
	
 temp_04 as (
	select deptno, max(sal) as max_sal , min(sal) as min_sal
	from temp_03
	group by deptno)
	
select a.*, b.max_sal - b.min_sal as sal_difference
from temp_03 a
	join temp_04 b on a.deptno = b.deptno;


-- 실습 코드
with
temp_01 as (
	select a.*
		, case when sal_rn_desc=1 then 'top'
		       when sal_rn_asc=1 then 'bottom'
		       else 'middle' end as gubun
	from (
		select a.*
			, row_number() over (partition by deptno order by sal desc) as sal_rn_desc
			, row_number() over (partition by deptno order by sal asc) as sal_rn_asc
		from hr.emp a 
	) a where sal_rn_desc = 1 or sal_rn_asc=1
),
temp_02 as (
	select deptno
		, max(sal) as max_sal, min(sal) as min_sal
	from temp_01 group by deptno
)
select a.*, b.max_sal - b.min_sal as diff_sal 
from temp_01 a 
	join temp_02 b on a.deptno = b.deptno
order by a.deptno, a.sal desc;

-- 회사내 커미션 높은 순위. rank와 row_number 모두 추출. 

-- 내가 작성한 쿼리
with temp_01 as
 ( 	select *, rank() over (order by comm desc) as rank_comm,
	row_number() over (order by comm desc) as rn_comm
	from hr.emp)
	
select *
from temp_01;

-- 실습 코드
select a.*
	, rank() over (order by comm desc) as comm_rank
	, row_number() over (order by comm desc) as comm_rnum
from hr.emp a;

