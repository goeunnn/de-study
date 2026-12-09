/*
 * sum(), max(), min(), avg(), count() 와 같은 집계 함수를 window를 이용하여 로우 레벨로 자유 자재로 집계할 수 있는 기능 제공
 * <Analytice function> (인자1,...)
 * over (
 * [partition by 절] -- 그룹화 컬럼명
 * [sorting 절] (order by) -- 정렬 컬럼명 (window 이동 방향 기준 컬럼명)
 * [window 절] -- window 범위 (Rows, Range) 
 * ㄴ Analytic SQL에서 학습해야할 syntax가 길다 : 필요성을 혼자 판단하는 힘 기르기
 * ㄴ order by를 쓰는 순간 window절이 있는데, 생략된거임
 * 
 * <sum()>
 * - 집계(aggregate) 계열 Analytic 함수는 order by 절이 있을 경우 window 절은 기본적으로 range unbounded between preceding and current row임
 * - 만약 order by 절이 없다면 window는 해당 partition의 모든 row를 대상
 * - 만약 partition 절도 없다면 window는 전체 데이터의 row를 대상
 * 
 * partition by만 있을 경우 : 그룹화한 그룹의 총합을 노출
 * order by까지 있을 경우 : window 절 생략되어 노출되고 직전 값과 같이 합산하여 running_sum 노출
 * 
 * max(), min(),avg(),count() Analytice SQL 활용
 * - sum() 과 동일 형식 
 * - partition by 만 사용했을 경우, 해당 그룹 내 최댓값/최소값/평균값/건수 노출 (모든 행에)
 * - order by 사용 했을 경우, 순차적으로 최댓값/최소값/평균값/건수 노출
*/

-- 문제를 보고 코드를 작성하는 것과 더불어 한글로 문제를 작성해보기 
-- order_items 테이블에서 order_id 별 amount 총합까지 표시
-- 내가 작성한 쿼리
select *, sum(amount) over (partition by order_id) as total_sum_by_ord
from nw.order_items;

-- 실습 코드
select order_id, line_prod_seq, product_id, amount
	, sum(amount) over (partition by order_id) as total_sum_by_ord from nw.order_items ;

-- order_items 테이블에서시 order_id별 line_prod_seq순으로  누적 amount 합까지 표시

-- 내가 작성한 코드
select order_id, line_prod_seq, product_id, amount
	, sum(amount) over (partition by order_id) as total_sum_by_ord,
	sum(amount) over (partition by order_id order by line_prod_seq) as total_sum
from nw.order_items ;

-- 실습 코드
select order_id, line_prod_seq, product_id, amount
	, sum(amount) over (partition by order_id) as total_sum_by_ord 
	, sum(amount) over (partition by order_id order by line_prod_seq) as cum_sum_by_ord
from nw.order_items;
-- order by 절 뒤에 'rows between unbounded preceding and current row' 생략

-- order_items 테이블에서 order_id별 line_prod_seq순으로  누적 amount 합 - partition 또는 order by 절이 없을 경우 windows. 

-- 내가 작성한 코드
select order_id, line_prod_seq, product_id, amount
	, sum(amount) over (partition by order_id) as total_sum_by_ord,
	sum(amount) over (partition by order_id order by line_prod_seq) as running_total_sum,
	sum(amount) over () as sum
from nw.order_items
where order_id between 10248 and 10250 ; -- 범위 지정

-- 실습 코드
select order_id, line_prod_seq, product_id, amount
	, sum(amount) over (partition by order_id) as total_sum_by_ord 
	, sum(amount) over (partition by order_id order by line_prod_seq) as cum_sum_by_ord_01
	, sum(amount) over (partition by order_id order by line_prod_seq rows between unbounded preceding and current row) as cum_sum_by_ord_02
	, sum(amount) over ( ) as total_sum
from nw.order_items where order_id between 10248 and 10250;

-- order_items 테이블에서 order_id 별 상품 최대 구매금액, order_id별 상품 누적 최대 구매금액
select order_id, line_prod_seq, product_id, amount
	, max(amount) over (partition by order_id) as max_by_ord 
	, max(amount) over (partition by order_id order by line_prod_seq) as cum_max_by_ord
from nw.order_items;

-- order_items 테이블에서 order_id 별 상품 최소 구매금액, order_id별 상품 누적 최소 구매금액
select order_id, line_prod_seq, product_id, amount
	, min(amount) over (partition by order_id) as min_by_ord 
	, min(amount) over (partition by order_id order by line_prod_seq) as cum_min_by_ord
from nw.order_items;

-- order_items 테이블에서 order_id 별 상품 평균 구매금액, order_id별 상품 누적 평균 구매금액
select order_id, line_prod_seq, product_id, amount
	, avg(amount) over (partition by order_id) as avg_by_ord 
	, avg(amount) over (partition by order_id order by line_prod_seq) as cum_avg_by_ord
from nw.order_items;
