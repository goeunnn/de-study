-- 주문이 단 한번도 없는 고객 정보 구하기. 

select a.customer_id, a.contact_name , b.order_id ,b.customer_id 
from nw.customers a
	left outer join nw.orders b on a.customer_id = b.customer_id 
where b.order_id is null;
-- 주문 정보가 존재하지 않는 고객도 출력해야 하니까 left outer join의 왼쪽이 customers 테이블
-- 주문 정보 없는 고객-> 바로 null 조건으로 구할 생각함


-- 부서정보와 부서에 소속된 직원명 정보 구하기. 부서가 직원을 가지고 있지 않더라도 부서정보는 표시되어야 함. 

select a.*, b.ename, b.job, b.empno
from hr.dept a 
	left outer join hr.emp b on a.deptno = b.deptno ;
-- outer join 사용할때 outer 생략 가능

-- RIGHT OUTER JOIN 으로 변경 시도

select b.*, a.ename, a.deptno 
from hr.emp a
	right outer join hr.dept b on a.deptno = b.deptno;


-- Madrid에 살고 있는 고객이 주문한 주문 정보를 구할것.
-- 고객명, 주문id, 주문일자, 주문접수 직원명, 배송업체명을 구하되, 
-- 만일 고객이 주문을 한번도 하지 않은 경우라도 고객정보는 빠지면 안됨. 이경우 주문 정보가 없으면 주문id를 0으로 나머지는 Null로 구할것. 


select a.customer_id ,a.contact_name ,coalesce( b.order_id,0) as order_id  , b.order_date , c.first_name ||' '||c.last_name as employee_name, d.company_name 
from nw.customers a
	left outer join nw.orders b on a.customer_id = b.customer_id 
	left join nw.employees c on b.employee_id = c.employee_id 
	left join nw.shippers d on b.ship_via = d.shipper_id 
where a.city = 'Madrid';

-- customer, order 테이블의 outer 조인은 이해했으나, 타 테이블의 outer 조인은 생각하지 못했음
-- coalesce 사용하여 null 값 대체

--[비교용: 요구사항을 불충족 쿼리]
-- 만일 아래와 같이 중간에 연결되는 집합을 명확히 left outer join 표시하지 않으면 원하는 집합을 가져 올 수 없음.  
select a.customer_id, a.contact_name, coalesce(b.order_id, 0) as order_id, b.order_date
	, c.first_name||' '||c.last_name as employee_name, d.company_name as shipper_name  
from nw.customers a
	left join nw.orders b on a.customer_id = b.customer_id
	join nw.employees c on b.employee_id = c.employee_id
	join nw.shippers d on b.ship_via = d.shipper_id
where a.city = 'Madrid';

-- orders_items에 주문번호(order_id)가 없는 order_id를 가진 orders 데이터 찾기 
select *
from nw.orders a
	left join nw.order_items b on a.order_id = b.order_id
where b.order_id is null;
-- outer 조인으로 정확성 판단도 가능 :) 

-- orders 테이블에 없는 order_id가 있는 order_items 데이터 찾기. 
select * 
from nw.order_items a 
	left join nw.orders b on a.order_id = b.order_id
where b.order_id is null;

