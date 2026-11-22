/*
 학습일 : 2026-11-22
 학습 출처 : 권철민 - 데이터 분석 SQL Fundamentals
 학습 주제 : 다중 테이블 JOIN, 날짜 조건, CTE와 집계
 
 아래 쿼리는 강의를 따라 실행한 실습 코드입니다.
 직접 변형한 문제와 학습 회고는 파일 하단에 구분했습니다.
 */

-- 직원 정보와 직원이 속한 부서명을 가져오기
select a.*, b.dname 
from hr.emp a
	join hr.dept b on a.deptno = b.deptno;

-- job이 SALESMAN인 직원정보와 직원이 속한 부서명을 가져오기. 
select a.*, b.dname 
from hr.emp a
	join hr.dept b on a.deptno = b.deptno
where job = 'SALESMAN';
	
-- 부서명 SALES와 RESEARCH의 소속 직원들의 부서명, 직원번호, 직원명, JOB 그리고 과거 급여 정보 추출 
select a.dname, b.empno, b.ename, b.job, c.fromdate, c.todate, c.sal 
from hr.dept a
	join hr.emp b on a.deptno = b.deptno
	join hr.emp_salary_hist c on b.empno = c.empno 
where a.dname in('SALES', 'RESEARCH')
order by a.dname, b.empno, c.fromdate;

-- 부서명 SALES와 RESEARCH의 소속 직원들의 부서명, 직원번호, 직원명, JOB 그리고 과거 급여 정보중 1983년 이전 데이터는 무시하고 데이터 추출 
select a.dname, b.empno, b.ename, b.job, c.fromdate, c.todate, c.sal 
from hr.dept a
	join hr.emp b on a.deptno = b.deptno
	join hr.emp_salary_hist c on b.empno = c.empno
where  a.dname in('SALES', 'RESEARCH')
and fromdate >= to_date('19830101', 'yyyymmdd') -- where 조건으로 급여 이력 시작일 구분하기
order by a.dname, b.empno, c.fromdate;

-- 부서명 SALES와 RESEARCH 소속 직원별로 과거부터 현재까지 모든 급여를 취합한 평균 급여
with 
temp_01 as 
(
select a.dname, b.empno, b.ename, b.job, c.fromdate, c.todate, c.sal 
from hr.dept a
	join hr.emp b on a.deptno = b.deptno
	join hr.emp_salary_hist c on b.empno = c.empno
where  a.dname in('SALES', 'RESEARCH')
order by a.dname, b.empno, c.fromdate
) -- 조회 결과에 이름을 붙여 넣은 뒤 쿼리에서 사용, 영구테이블 x
select empno, max(ename) as ename, avg(sal) as avg_sal
from temp_01 
group by empno; 



-- 직원명 SMITH의 과거 소속 부서 정보를 구할 것. 
select a.ename, a.empno, b.deptno, c.dname, b.fromdate, b.todate  
from hr.emp a
	join hr.emp_dept_hist b on a.empno = b.empno
	join hr.dept c on b.deptno = c.deptno
where a.ename = 'SMITH';

-- [직접 변형한 문제]
-- SALES 부서 직원의 1983년 이후 시작한 급여 이력 평균 조회
select b.empno ,b.ename, avg(c.sal) as avg_sal
from hr.dept a 
	join hr.emp b on a.deptno = b.deptno 
	join hr.emp_salary_hist c on b.empno =c.empno 
where a.dname ='SALES'And c.fromdate >= To_Date('19830101', 'yyyymmdd')
group by b.empno , b.ename
order by avg_sal desc ;


/*
1. 이해한 점
- JOIN 결과의 한 행이 무엇을 나타내는지 생각해야 하는 것
- SALES 부서 조건과 급여 이력 시작일 조건을 직접 작성
- 부서와 직원은 deptno, 직원과 급여 이력은 empno 으로 연결
- 직원 한 명에게 급여 이력이 여러 건 있으면, 조인 결과에서도 같은 직원이 여러 행으로 나타날 수 있음

2. 아직 헷갈리는 점
- 필요한 이력을 조회한 뒤 직원별 평균으로 요약하는 단계가 익숙치 않다
- 직접 변형한 문제에서 join과 where 절은 작성했지만, group by 는 아직 미숙
- 상세 이력 조회와 직원별 집계에서 select 절에 어떤 컬럼을 넣어야 하는지 더 연습 필요
*/
