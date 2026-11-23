-- Equi 조인 : 조인 시 연결하는 키값이 서로 같은 경우 (즉, =로 연결)
-- Non Equi 조인 : 키 값으로 연결 시, =이 아닌 다른 연산자(between, >,>=,<,<=)를 사용하는 조인


select *
from hr.salgrade ;

- 직원정보와 급여등급 정보를 추출. 

select a.empno ,a.ename , b.grade as salgrade
from hr.emp a 
	join hr.salgrade b on a.sal between b.losal and b.hisal;


-- 직원 급여의 이력정보를 나타내며, 해당 급여를 가졌던 시점에서의 부서번호도 함께 가져올것. 

select a.*, b.*
from hr.emp_salary_hist a
	join hr.emp_dept_hist b on a.empno =b.empno 
and a.fromdate between b.fromdate and b.todate ;

-- cross 조인
with
temp_01 as (
select 1 as rnum 
union all
select 2 as rnum
)
select a.*, b.*
from hr.dept a 
	cross join temp_01 b;