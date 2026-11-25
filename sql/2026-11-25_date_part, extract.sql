/********************************************************************
extract와 date_part를 이용하여 Date/Timestamp에서 년,월,일/시간,분,초 추출
*********************************************************************/

-- extract와 date_part를 이용하여 년, 월, 일 추출
select a.* 
	, extract(year from hiredate) as year
	, extract(month from hiredate) as month
	, extract(day from hiredate) as day
from hr.emp a;

select a.*
	, date_part('year', hiredate) as year
	, date_part('month', hiredate) as month
	, date_part('day', hiredate) as day
from hr.emp a;


select a.*
	,date_part('year',hiredate) as  year -- date_part(추출하겠다, 수행할 칼럼)
	,date_part('month',hiredate) as month
	,date_part('day',hiredate) as day
from hr.emp a;
-- 선생님은 extract 보단 date_part를 권장 -

-- extract와 date_part를 이용하여 시간, 분, 초 추출. 
select date_part('hour', '2022-02-03 13:04:10'::timestamp) as hour
	, date_part('minute', '2022-02-03 13:04:10'::timestamp) as minute
	, date_part('second', '2022-02-03 13:04:10'::timestamp) as second
; 

select extract(hour from '2022-02-03 13:04:10'::timestamp) as hour
	, extract(minute from '2022-02-03 13:04:10'::timestamp) as minute
	, extract(second from '2022-02-03 13:04:10'::timestamp) as second
