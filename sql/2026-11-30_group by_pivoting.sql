/*Group by와 Aggregate 함수의 case when을 이용한 피봇팅 (pivoting)
 * Group by 시 행 레벨로 만들어진데이터를 열 레벨로 전환할 때 Aggregate와 case when을 결합하여 사용
 * (Aggregation 할때 null은 계산하지 않음 > case when 사용 시, end 전에 else null 생략 되어 있음)
 *
*/

/************************************
   Group by 실습 - 04(Group by와 Aggregate 함수의 case when 을 이용한 pivoting)
*************************************/

select job, sum(sal) as sales_sum
from hr.emp a
group by job;


-- deptno로 group by하고 job으로 pivoting 


-- 내가 작성한 코드
select 
sum (case when job = 'SALESMAN' then sal end) as salesman,
sum (case when job = 'MANAGER' then sal end) as MANAGER,
sum (case when job = 'ANALYST' then sal end) as ANALYST,
sum (case when job = 'CLERK'then sal end) as CLERK,
sum (case when job = 'PRESIDENT'then sal end) as PRESIDENT
from hr.emp;

-- 강의 코드
select sum(case when job = 'SALESMAN' then sal end) as sales_sum
	, sum(case when job = 'MANAGER' then sal end) as manager_sum
	, sum(case when job = 'ANALYST' then sal end) as analyst_sum
	, sum(case when job = 'CLERK' then sal end) as clerk_sum
	, sum(case when job = 'PRESIDENT' then sal end) as president_sum
from emp;


-- deptno + job 별로 group by 		     
select deptno, job, sum(sal) as sal_sum
from hr.emp
group by deptno, job
order by 1,2;


-- deptno로 group by하고 job으로 pivoting 


-- 내가 작성한 코드

select deptno, sum(sal) -- 별칭 깜빡함
,sum (case when job = 'SALESMAN' then sal end) as salesman,
sum (case when job = 'MANAGER' then sal end) as MANAGER,
sum (case when job = 'ANALYST' then sal end) as ANALYST,
sum (case when job = 'CLERK'then sal end) as CLERK,
sum (case when job = 'PRESIDENT'then sal end) as PRESIDENT
from hr.emp
group by deptno; 


select deptno, sum(sal) as sal_sum
	, sum(case when job = 'SALESMAN' then sal end) as sales_sum
	, sum(case when job = 'MANAGER' then sal end) as manager_sum
	, sum(case when job = 'ANALYST' then sal end) as analyst_sum
	, sum(case when job = 'CLERK' then sal end) as clerk_sum
	, sum(case when job = 'PRESIDENT' then sal end) as president_sum
from emp
group by deptno;

-- group by Pivoting시 조건에 따른 건수 계산 유형(count case when then 1 else null end)
-- count 1의 의미 = 그냥 세라 (1,2,3,4 를 적어도 값은 동일하다) 
select deptno, count(*) as cnt
	, count(case when job = 'SALESMAN' then 1 end) as sales_cnt
	, count(case when job = 'MANAGER' then 1 end) as manager_cnt
	, count(case when job = 'ANALYST' then 1 end) as analyst_cnt
	, count(case when job = 'CLERK' then 1 end) as clerk_cnt
	, count(case when job = 'PRESIDENT' then 1 end) as president_cnt
from emp
group by deptno;

-- group by Pivoting시 조건에 따른 건수 계산 시 잘못된 사례(count case when then 1 else null end)
select deptno, count(*) as cnt
	, count(case when job = 'SALESMAN' then 1 else 0 end) as sales_cnt
	, count(case when job = 'MANAGER' then 1 else 0 end) as manager_cnt
	, count(case when job = 'ANALYST' then 1 else 0 end) as analyst_cnt
	, count(case when job = 'CLERK' then 1 else 0 end) as clerk_cnt
	, count(case when job = 'PRESIDENT' then 1 else 0 end) as president_cnt
from emp
group by deptno;

-- group by Pivoting시, count 보다는 sum을 선호 !!

-- group by Pivoting시 조건에 따른 건수 계산 시 sum()을 이용
select deptno, count(*) as cnt
	, sum(case when job = 'SALESMAN' then 1 else 0 end) as sales_cnt
	, sum(case when job = 'MANAGER' then 1 else 0 end) as manager_cnt
	, sum(case when job = 'ANALYST' then 1 else 0 end) as analyst_cnt
	, sum(case when job = 'CLERK' then 1 else 0 end) as clerk_cnt
	, sum(case when job = 'PRESIDENT' then 1 else 0 end) as president_cnt
from emp
group by deptno;