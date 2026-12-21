-- Window Functions


Select * from employee_demographics ;
Select * from employee_salary ;

-- Lets Understand  this topic step by step 
-- first - Why we need window function 

SELECT dept_id ,   AVG(salary) as avg_salary 
FROM employee_salary 
GROUP BY dept_id ;  

SELECT gender , AVG(salary)
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id 
GROUP BY gender ;

-- The GROUP BY clause combines rows that have the same values in a specified column and creates groups to perform aggregate calculations such as SUM(), AVG().
--  As a result, multiple rows are combined into a single row for each group.


-- Now understand window function 
-- A Window Function in SQL performs calculations across a set of related rows without removing, combining, or reducing the original rows.

SELECT dem.first_name , dem.last_name , salary , gender , AVG(salary) OVER(partition by gender ) as avg_salary 
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id ;


SELECT dem.first_name , dem.last_name  , gender , salary , SUM(salary) OVER(partition by gender ORDER BY dem.employee_id ) AS ROLLING_Total
FROM employee_demographics dem 
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id ;


SELECT
    first_name ,
    salary,
    MIN(salary) OVER(
        PARTITION BY dept_id
    ) AS min_salary,
    MAX(salary) OVER(
        PARTITION BY dept_id
    ) AS max_salary
FROM employee_salary;


-- RANK Function 

-- ROW_NUMBER -- ROW_NUMBER() assigns a unique sequential number to each row in a result set, according to the specified ORDER BY clause.

SELECT dem.first_name , dem.last_name , gender , salary , 
			row_number() OVER(partition by gender  Order by salary DESC ) AS row_num
	FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id ;
    


-- RANK -- it assign the same rank for same salary  , with skipping the next rank.
 
 SELECT dem.first_name , dem.last_name , gender , salary , 
			row_number() OVER(partition by gender  Order by salary DESC ) AS row_num ,
            Rank() OVER (partition by gender ORDER BY salary DESC ) as rank_
	FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id ;
    
    
-- DENSE_rank -- it can also assigns the same rank to identical salaries, but it does not skip any ranks."
  
SELECT dem.first_name , dem.last_name , gender , salary , 		   				
		row_number() OVER(partition by gender ORDER bY salary DESC) as row_num , 
        rank() OVER(partition by gender ORDER bY salary DESC) as rank_ , 
        dense_rank() OVER(partition by gender ORDER bY salary DESC) as dense_rank_ 
	FROM employee_demographics dem
JOIN employee_salary sal 
	ON dem.employee_id = sal.employee_id ;
    

-- AGGREGATED FUNCTION -:
-- SUM() AVG() MIN() MAX() COUNT() 

-- VALUES FUCNTION -:
-- LAG() -- access the previous row value 

    
    
    