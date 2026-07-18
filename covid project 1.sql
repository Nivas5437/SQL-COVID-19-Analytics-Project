---Basic level SQL---
--1--
select * from covid_dataset;
--2--
select country,confirmed
from covid_dataset;
--3--
select country 
from covid_dataset
where confirmed>50000;
--4--
select country
from covid_dataset
where deaths > 1000;
--5--
select top 10 country ,confirmed
from covid_dataset
order by confirmed desc;
--6--
select country, recovered
from covid_dataset
order by recovered desc;
--7--
select  count(*) as total_countries
from covid_dataset;
--8--
select max(confirmed) as  max_confirmed_cases
from  covid_dataset;
--9-
select min(deaths) as  min_deaths_cases
from  covid_dataset;
--10--
select country 
from covid_dataset
where recovered > deaths;

--Intermediate SQL-- (l2-filtering & aggregation)-
--1--
select country,confirmed as confirmed_cases
from covid_dataset;
--2--
select max(deaths) as max_total_deaths
from covid_dataset
--3--
select country,avg(confirmed) as avg_confirmed_cases
from covid_dataset
group by country;
--4--
select country
from  covid_dataset
where critical > 500;
--5--
select country ,confirmed as confirmed_cases
from covid_dataset 
where confirmed between 100000 and 500000;
--6--
select top 1 country ,max(deaths) as max_dealths
from  covid_dataset
group by country
order by max(deaths) desc;

--7--
select top 1 country ,min(recovered) as low_recovery
from covid_dataset
group by country
order by min(recovered)
--8--
select country,(recovered/confirmed * 100) as recovery_rate
from covid_dataset;
--9--
select country,((confirmed - recovered) * 100/confirmed)as death_rate
from covid_dataset
where ((confirmed - recovered) * 100/confirmed)>5
--10--
select top 5 country ,max(recovered) as high_recovery
from covid_dataset
group by country
order by max(recovered) desc;

--Advaced SQL (l3 - grouping,ranking,subqueries)--
--1--
select country ,code ,sum(confirmed) as confirmed_cases
from covid_dataset
group by country,code
order by confirmed_cases desc
---2--
select top 10 country ,max(deaths) as highest_no_of_dealths
from covid_dataset
group by country
order by highest_no_of_dealths desc
--3--
select country,confirmed,rank() over(order by confirmed desc) as confirmed_cases
from covid_dataset
--4--
select country, confirmed
from covid_dataset
where confirmed = (select max(confirmed) from covid_dataset
where confirmed < (select max(confirmed) from covid_dataset)
);
--5--
select country,confirmed
from covid_dataset
where confirmed <(select avg(confirmed) as global_average
from covid_dataset);
--6--
select country,recovered
from covid_dataset
where recovered < (select avg(recovered) from covid_dataset);
--7--
select country,(max(deaths) * 100.0) as death_percentage,rank() over (order by max(deaths) * 100.0 desc) as rank
from covid_dataset
group by country;
--8--

--9--
select country,critical
from covid_dataset
where critical = 0;
--10--
select top 3 country,(deaths/confirmed) as mortality_rate
from covid_dataset;

---
--expert sql-(l4 - analytical thinking)--
--1--
select country,(sum(recovered) * 1.0/nullif(sum(deaths),0)) as recovery_to_death_ratio
from covid_dataset
group by country
order by recovery_to_death_ratio desc

--2--
select (sum(recovered) * 100.0 / sum(confirmed)) as global_recovery_rate,(sum(deaths) * 100.0 / sum(confirmed)) as global_death_rate
from covid_dataset

--3--
select country,(sum(confirmed) * 100.0) as global_confirmed_cases
from covid_dataset
group by country
--4--
select country,confirmed
from covid_dataset
where confirmed > (select avg(confirmed) + 2 * STDEV(confirmed)
from covid_dataset
)
order by confirmed desc
--6--
SELECT 
    country,
    SUM(deaths) AS total_deaths,
    CASE 
        WHEN SUM(deaths) > 100000 THEN 'High Risk'
        WHEN SUM(deaths) BETWEEN 50000 AND 100000 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_category
FROM covid_dataset
GROUP BY country;
--8--
select country,confirmed
from covid_dataset
where deaths = 0
--7--
SELECT 
    country,
    deaths,
    ROUND((deaths * 100.0 / (SELECT SUM(deaths) FROM covid_dataset)), 2) AS percentage_contribution
FROM 
    covid_dataset
ORDER BY 
    percentage_contribution DESC;
--9--
SELECT 
    country,
    lastchange,
    confirmed,
    SUM(confirmed) OVER (
        PARTITION BY country 
        ORDER BY lastchange
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_confirmed_cases
FROM 
    covid_dataset
ORDER BY 
    country, lastchange;
--10--
select  top 5 country ,recovered,confirmed,(recovered * 1.0 /confirmed)*100 as recovery_rate
from covid_dataset
where confirmed > 0
order by recovery_rate desc

;




