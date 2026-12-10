-- 직원 정보 및 부서별로 직원 급여의 hiredate순으로 누적 급여합. 

select empno, ename, deptno, sal, hiredate,
	sum(sal) over (partition by deptno order by hiredate) as sal_hiredate
from hr.emp;

select empno, ename, deptno, sal, hiredate, sum(sal) over (partition by deptno order by hiredate) cum_sal from hr.emp; 

--직원 정보 및 부서별 평균 급여와 개인 급여와의 차이 출력

select empno, ename, deptno, sal,
	sal-avg(sal) over (partition by deptno) as sal_avg
from hr.emp;


select empno, ename, deptno, sal, avg(sal) over (partition by deptno) dept_avg_sal
	, sal - avg(sal) over (partition by deptno) dept_avg_sal_diff
from hr.emp;

-- analytic을 사용하지 않고 위와 동일한 결과 출력

-- 실습 전 혼자 풀이
-- 1. with 절 안에 group by로 평균 연봉 구하기
-- 2. 바깥 절에서 계산하기

-- 내가 작성한 코드
with temp_01 as (
	select deptno, avg(sal) as dept_avg_sal
	from hr.emp 
	group by deptno
	order by deptno
)

select a.deptno, a.empno, a.ename, a.sal, b.dept_avg_sal , a.sal-b.dept_avg_sal as diff_sal
from hr.emp a join temp_01 b on a.deptno = b.deptno
order by a.deptno ;

-- 실습 코드
with 
temp_01 as (
	select deptno, avg(sal) as dept_avg_sal 
	from hr.emp group by deptno
)
select a.empno, a.ename, a.deptno, b.dept_avg_sal,
	a.sal - b.dept_avg_sal as dept_avg_sal_diff
from hr.emp a 
	join temp_01 b
		on a.deptno = b.deptno
order by a.deptno
;

-- 직원 정보및 부서별 총 급여 대비 개인 급여의 비율 출력(소수점 2자리까지로 비율 출력)

select empno, ename, deptno, sal, sum(sal) over (partition by deptno) as dept_sum_sal,
	round(sal/sum(sal) over (partition by deptno), 2) as dept_sum_sal_ratio
from hr.emp;


select empno, ename, deptno, sal, sum(sal) over (partition by deptno) as dept_sum_sal
	, round(sal/sum(sal) over (partition by deptno), 2) as dept_sum_sal_ratio
from hr.emp;


-- 직원 정보 및 부서에서 가장 높은 급여 대비 비율 출력(소수점 2자리까지로 비율 출력)

select empno, ename, deptno, sal, max(sal) over (partition by deptno) as dept_max_sal
	, round(sal/max(sal) over (partition by deptno), 2) as dept_max_sal_ratio
from hr.emp;

 	
select empno, ename, deptno, sal, max(sal) over (partition by deptno) as dept_max_sal
	, round(sal/max(sal) over (partition by deptno), 2) as dept_max_sal_ratio
from hr.emp;
