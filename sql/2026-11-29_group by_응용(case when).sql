/************************************
   Group by 실습 - 03(Group by절에 가공 컬럼 및 case when 적용)
*************************************/

-- 입사년도별 직원수 구하기
select to_char(hiredate, 'yyyy') as hire_year, count(*)
from hr.emp 
group by hire_year
order by 1;


-- emp 테이블에서 입사년도별 평균 급여 구하기.  
select to_char(hiredate, 'yyyy') as hire_year, avg(sal) as avg_sal --, count(*) as cnt
from hr.emp
group by to_char(hiredate, 'yyyy')
order by 1;


-- 1000미만, 1000-1999, 2000-2999와 같이 1000단위 범위내에 sal이 있는 레벨로 group by 하고 해당 건수를 구함. 
select floor(sal/1000)*1000, count(*) from hr.emp
group by floor(sal/1000)*1000;
select *, floor(sal/1000)*1000 as bin_range --, sal/1000, floor(sal/1000)
from hr.emp; 

-- flooor = 소수점 아래자리 다 버림
-- group by 절에  쓰인 컬럼이 무조건 select 절에 쓰여야 하는건 아니지만 (ex. select sal *1000, group by sal(O), select sal group by sal*1000 (X))
-- group by가 원자단위라고 생각하셈 (group by 기반으로 생각하셈)

select floor(sal/1000)*1000, count(*), sum(sal)
from hr.emp
group by floor(sal/1000)*1000
order by 1;

-- job이 SALESMAN인 경우와 그렇지 않은 경우만 나누어서 평균/최소/최대 급여를 구하기. 
/*
 * case문 사용 시작 (if else 와 비슷)
 * select * case when job = 'SALESMAN' then sal else 0 end (case 문에는 무조건 end로 종결) 
 * from hr.emp
 */


select case when job = 'SALESMAN' then 'SALESMAN'
	else 'OTHERS' end as job_gubun,
avg(sal) as avg ,max(sal) as max_sal, min(sal) as min_sal
from hr.emp 
group by case when job = 'SALESMAN' then 'SALESMAN'
		else 'OTHERS' end;

-- group by 절에 case문 사용


select case when job = 'SALESMAN' then 'SALESMAN'
		      else 'OTHERS' end as job_gubun
	   , avg(sal) as avg_sal, max(sal) as max_sal, min(sal) as min_sal --, count(*) as cnt
from hr.emp
group by case when job = 'SALESMAN' then 'SALESMAN'
		      else 'OTHERS' end ;