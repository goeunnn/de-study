/*
 * [DATE/TIMESTAMP/TIME/INTERVAL 타입]
 * date : 일자로서 년, 월, 일 정보를 가짐. YYYY-MM-DD
 * timestamp : 일자를 시간 정보까지 같이 가짐. YYYY-MM-DD HH24:MI:SS
 * time : 오직 시간 정보만 가짐 HH24:MI:SS
 * interval : N days HH24:MI_SS
 *
 * [문자열을 Date, Timestamp로 변환]
 * to_date('2022-01-01' -- 변환할 문자열 ,'yyyy-mm-dd' -- 문자열의 년, 월, 일이 어떻게 구성되어 있는지 알려주는 포맷팅) > 2022-01-01
 * to_timestamp ('2022-01-01','yyyy-mm-dd') > 2022-01-01 00:00:000 +0900
 * to_timestamp ('2022-01-01 14:36:52','yyyy-mm-dd hh24:mi:ss') > 2022-01-01 14:36:52.000 +0900  
 * to_char(hiredate, 'yyyy-mm-dd') > 1980-12-17
 * 
 * [::date, ::timestamp, ::text 를 이용하여 편리하게 형 변환]
 * - date 를 timestamp로 변환
 * select to_date('2022-01-01','yyyy-mm-dd')::timestamp;
 * 
 * -timestamp를 text로 변환
 * select to_timestamp('2022-01-01','yyyy-mm-dd')::text;
 * 
 * -timestamp를 date로 변환
 * select to_timestamp('2022-01-01 14:36:52','yyyy-mm-dd hh24:mi:ss')::date;
 */


/******************************************************
to_date, to_timestamp 로 문자열을 Date, Timestamp로 변환.
to_char로 Date, Timestamp를 문자열로 변환. 
*******************************************************/

-- 문자열을 formating에 따라 Date, Timestamp로 변환. 
select pg_typeof(to_date('2022-01-01', 'yyyy-mm-dd')); -- pg_typeof 사용하여 타입 확인

select to_timestamp('2022-01-01', 'yyyy-mm-dd');

select to_timestamp('2022-01-01 14:36:52', 'yyyy-mm-dd hh24:mi:ss')

-- Date를 Timestamp로 변환
select to_date('2022-01-01', 'yyyy-mm-dd')::timestamp;

-- Timestamp를 Text로 변환
select to_timestamp('2022-01-01', 'yyyy-mm-dd')::text;

-- Timestamp를 Date로 변환. 
select to_timestamp('2022-01-01 14:36:52', 'yyyy-mm-dd hh24:mi:ss')::date;


-- to_date, to_timestamp, to_char 실습-1
with
temp_01 as (
select a.*
	  , to_char(hiredate, 'yyyy-mm-dd') as hiredate_str
from hr.emp a
)
select empno, ename, hiredate, hiredate_str
	, to_date(hiredate_str, 'yyyy-mm-dd') as hiredate_01
	, to_timestamp(hiredate_str, 'yyyy-mm-dd') as hiretime_01
	--, to_timestamp(hiredate_str, 'yyyy-mm-dd hh24:mi:ss') as hiretime_02
	, to_char(hiredate, 'yyyymmdd hh24:mi:ss') as hiredate_str_01
	, to_char(hiredate, 'month dd yyyy') as hiredate_str_02
	, to_char(hiredate, 'MONTH dd yyyy') as hiredate_str_03
	, to_char(hiredate, 'yyyy month') as hiredate_str_04
	-- w 는 해당 달의 week, d는 일요일(1) 부터 토요일(7)
	, to_char(hiredate, 'MONTH w d') as hiredate_str_05
	-- day는 요일을 문자열로 나타냄. 
	, to_char(hiredate, 'Month, Day') as hiredate_str_06
from temp_01;

-- to_date, to_timestamp, to_char 실습-2 
with
temp_01 as (
select a.*
	  , to_char(hiredate, 'yyyy-mm-dd') as hire_date_str
	  , hiredate::timestamp as hiretime
from hr.emp a
)
select empno, ename, hiredate, hire_date_str, hiretime
	, to_char(hiretime, 'yyyy/mm/dd hh24:mi:ss') as hiretime_01
	, to_char(hiretime, 'yyyy/mm/dd PM hh12:mi:ss') as hiretime_02
	, to_timestamp('2022-03-04 22:10:15', 'yyyy-mm-dd hh24:mi:ss') as timestamp_01
	, to_char(to_timestamp('2022-03-04 22:10:15', 'yyyy-mm-dd hh24:mi:ss'), 'yyyy/mm/dd AM hh12:mi:ss') as timestr_01
from temp_01;  




/*
 * [핵심 정리]
- to_date: 문자열 → date
- to_char: 날짜·시간 값 → 원하는 형식의 문자열
- ::타입: 해당 타입으로 형 변환
- 출력 모양이 같아도 실제 타입은 다를 수 있으므로
  pg_typeof()로 확인할 수 있다.
*/
