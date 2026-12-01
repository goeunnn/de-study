/*Analytic SQL (Analytic Functions = Window Functions)

1. Group by 집계 함수 차이
- group by는 원본 데이터 집합의 레벨을 변경하여 적용

- Analytic SQL은 원본 데이터 집합의 레벨을 그대로 유지하면서 적용
-window를 이용하여 Row 단위의 집합 연산 수행 가능

-원본 데이터의 레벨을 그대로 유지하면서, 그룹핑 레벨에서 자유롭게 window의 이동과 크기를 조절하면서 Analytic을 수행


순위 Analytic SQL
- 일반적인 순위 : rank, dense_rank, row_number
- 0~1 사이 정규화 순위 : cume_dist, percent_rank
- 분위 : ntile


순위 Analytic - rank, densc_rank, row_number
- 전체 데이터/특정 그룹핑 내에서 특정 기준으로 순위를 매기는 함수
- Rank, dense_rank, row_number는 공동순위를 정하는 로직이 조금씩 다름

- rank : 공동 순위가 있을  경우 다음 순위는 공동 순위 개수만큼 밀려서 정함 (1,2,2,4 또는 1,2,2,2,5)
- dense_rank : 공동 순위가 있더라도 다음 순위는 바로 이어서 정함 (1,2,2,3 또는 1,2,2,2,3)
- row_number : 공동 순위가 있더라도 반드시 unique한 순위를 정함 (1,2,3,4,5)
*/

-- rank, dense_rank, row_number 사용하기 -1

select a.empno, ename, job, sal
, rank() over (order by sal desc) as rank
, dense_rank() over(order by sal desc) as dense_rank
, row_number() over (order by sal desc) as row_number
from hr.emp a;

-- rank, dense_rank, row_number 사용하기 -2

select a.empno, ename, job, sal
, rank() over (partition by deptno order by sal desc) as rank
, dense_rank() over(partition by deptno order by sal desc) as dense_rank
, row_number() over (partition by deptno order by sal desc) as row_number
from hr.emp a;

