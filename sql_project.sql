create database job_market;
use job_market;
select * from job_market_dataset;

-- 1.Find the number of jobs posted by each company in each year.--

select company,year,count(*) as total_jobs_posted
from job_market_dataset
group by company,year
order by year,total_jobs_posted desc;

-- 2.Find the average employment in each location.--

select avg(employment_type),location,count(*) as count_employment
from job_market_dataset
group by location;

-- 3.Display the top 3 companies with the highest number of job postings.--
select company,count(*) as total_jobs_posted
from job_market_dataset
group by company
order by total_jobs_posted desc limit 3;

-- 4.Find job categories that are available in more than 5 locations.--
select job_Category,count(location) as location_count
from job_market_dataset
group by job_Category
having  count(location) >5;

-- 5. Rank jobs within each location based on experience required--

SELECT job_id,job_title,location,
 rank() over (
 partition by location 
 order by experience_required_years desc
 )
  as job_market from job_market_dataset;
  
  -- 6.Find the average experience required for each job category.--
  
  select job_category,avg(experience_required_years) as avg
  from job_market_dataset
  group by job_category;
  
  -- 7.Find the second most common job category--
  select job_category,count(*) as total_jobs
  from job_market_dataset
  group by job_category
  order by total_jobs
  limit 1 offset 1;
  
  -- 8.Find the company that posted the maximum number of jobs in a particular year.--
  SELECT company, COUNT(*) AS jobs
FROM job_market_dataset
WHERE (year) = 2025
GROUP BY company
ORDER BY jobs DESC
LIMIT 1;

-- 9.Find locations where more than 10 jobs were posted.--
select location,count(*) as top10_jobs
from job_market_dataset
group by location
having count(*) >10;

-- 10.Display the latest job posting year available for each company.--
select company,max(year) as latest_year
from job_market_dataset
group by company;


  
  
  








