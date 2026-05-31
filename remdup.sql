with duplicate_cte1 as (
select *, row_number() over(
partition by empid,empname,age) as row_num
from employee
)
-- common table expression - temporary result set
select * from duplicate_cte1
where row_num>1;

CREATE TABLE `employeedup1` (
  `empid` int DEFAULT NULL,
  `empname` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `salary` float DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  row_num int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * from employeedup1;

Insert into employeedup1
select *, row_number() over(
partition by empid,empname,age) as row_num
from employee;

select * from employeedup1
where row_num>1;

delete from employeedup1
where row_num>1;

select * from employeedup1;

alter table employeedup1
drop column row_num;

