select * from india_job_market_2024_2026 limit 10

1.What is the average, minimum, and maximum salary (Salary_LPA) across all jobs?

SELECT
    AVG("Salary_LPA") AS avg_salary,
    MIN("Salary_LPA") AS min_salary,
    MAX("Salary_LPA") AS max_salary
FROM "india_job_market_2024_2026";

"avg_salary"	        "min_salary"	"max_salary"
19.829439999999998	        0.8	            115.4

2.Which Job_Type (Full-Time/Part-Time/Internship/Contract) has the most postings?

SELECT 
    "Job_Type",
    COUNT(*) AS total_postings
FROM "india_job_market_2024_2026"
GROUP BY "Job_Type"
ORDER BY total_postings DESC;

"Full-time job has most openings"
1.full-time
2.cotract
3.internship
4.part-time

3.Whats the average salary per Industry?


SELECT 
    "Industry",
    ROUND(AVG("Salary_LPA")::NUMERIC, 2) AS avg_salary
FROM "india_job_market_2024_2026"
GROUP BY "Industry"
ORDER BY avg_salary DESC;

"Industry"                "avg_salary"

"Logistics"	                 24.43
"Retail"	                 22.28
"Banking & Finance"	         20.85
"Manufacturing"	             20.70
"Telecom"	                 20.63
"EdTech"	                 20.47
"Information Technology"	 20.40
"Automobile"	             19.31
"E-Commerce"	             19.27
"Government/PSU"           	 19.27
"FinTech"	                 18.88
"Gaming"	                 18.62
"Media & Entertainment"	     18.55
"Consulting"	             18.47
"HealthTech"	             17.29

4.Whats the average Company_Rating per Company_Type (MNC/Startup/Unicorn/PSU)?

SELECT 
    "Company_Type",
    ROUND(AVG("Company_Rating")::NUMERIC, 2) AS avg_rating,
    ROUND(AVG("Salary_LPA")::NUMERIC, 2) AS avg_salary,
    COUNT(*) AS total_jobs
FROM "india_job_market_2024_2026"
GROUP BY "Company_Type"
ORDER BY avg_rating DESC;

"Company_Type"	  "avg_rating"
"PSU/Govt"	          3.74
"Startup"	          3.70
"MNC"	              3.69
"Indian Unicorn"	  3.69

5.What are the top 5 highest paying job titles on average?

SELECT 
    "Job_Title",
    ROUND(AVG("Salary_LPA")::NUMERIC, 2) AS avg_salary
FROM "india_job_market_2024_2026"
GROUP BY "Job_Title"
ORDER BY avg_salary DESC
LIMIT 5;

"Job_Title"	                "avg_salary"
"Research Scientist"	       26.04
"AI Engineer"	               24.86
"Data Scientist"	           24.26
"Computer Vision Engineer"	   23.26
"NLP Engineer"	               22.42

6.What are the top 5 most in-demand skills overall?

CREATE TABLE skills AS
SELECT 
    "Job_ID",
    TRIM(UNNEST(STRING_TO_ARRAY("Skills_Required", ','))) AS skill
FROM "india_job_market_2024_2026";

SELECT * FROM skills LIMIT 10;

SELECT 
    skill,
    COUNT(*) AS demand_count
FROM skills
GROUP BY skill
ORDER BY demand_count DESC
LIMIT 10;

"skill"      	"demand_count"

"Python"	         1579
"REST APIs"	         998
"AWS"	             867
"SQL"	             847
"Docker"	         836
"Java"	             636

7.For each Experience_Level, find the single highest-paying job posting.

SELECT 
    "Experience_Level",
    "Job_Title",    
    "Salary_LPA"
FROM "india_job_market_2024_2026" j1
WHERE "Salary_LPA" = (
    SELECT MAX("Salary_LPA")
    FROM "india_job_market_2024_2026" j2
    WHERE j2."Experience_Level" = j1."Experience_Level"
)
ORDER BY "Salary_LPA" DESC;


"Experience_Level"           "Job_Title"	             "Salary_LPA"

"Lead (10+ yrs)"	         "MLOps Engineer"	            115.4
"Senior (6-10 yrs)"	         "NLP Engineer"	                77.4
"Mid (3-6 yrs)"	             "MLOps Engineer"	            40.7
"Junior (1-3 yrs)"	         "Machine Learning Engineer"	21.2
"Fresher (0-1 yr)"	         "Data Scientist"	            11.7

8.top 6 highest number of job postings cities?

SELECT 
    "City",
    COUNT(*) AS total_postings,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM "india_job_market_2024_2026"), 1) AS percentage
FROM "india_job_market_2024_2026"
GROUP BY "City"
ORDER BY total_postings DESC;

"City"	       "total_postings"

"Remote"	         1992
"Mumbai"	         372
"Pune"	             371
"Hyderabad"	         359
"Bangalore"	         344
"Chennai"	         322

9.Whats the total number of Openings per Experience_Level?

SELECT 
    "Experience_Level",
    SUM("Openings") AS total_openings
FROM "india_job_market_2024_2026"
GROUP BY "Experience_Level"
ORDER BY total_openings DESC;

SELECT 
    "Experience_Level",
    SUM("Openings") AS total_openings,
    COUNT(*) AS total_postings,
    ROUND(AVG("Salary_LPA")::NUMERIC, 2) AS avg_salary
FROM "india_job_market_2024_2026"
GROUP BY "Experience_Level"
ORDER BY 
    CASE "Experience_Level"
        WHEN 'Fresher (0-1 yr)' THEN 1
        WHEN 'Junior (1-3 yrs)' THEN 2
        WHEN 'Mid (3-6 yrs)' THEN 3
        WHEN 'Senior (6-10 yrs)' THEN 4
        WHEN 'Lead (10+ yrs)' THEN 5
    END;

"Experience_Level"	    "total_openings"

"Fresher (0-1 yr)"       	 3980
"Junior (1-3 yrs)"	         4504
"Mid (3-6 yrs)"	             4894
"Senior (6-10 yrs)"	         2967
"Lead (10+ yrs)"	         1868	

10.Which job title has the highest competition (applicants per opening)?

SELECT 
    "Job_Title",
    SUM("Applicants") AS total_applicants,
    SUM("Openings") AS total_openings,
    ROUND((SUM("Applicants")::NUMERIC / SUM("Openings")::NUMERIC), 1) AS applicants_per_opening
FROM "india_job_market_2024_2026"
GROUP BY "Job_Title"
ORDER BY applicants_per_opening DESC;

'Job_Title'                    'applicants_per_opening'

"Product Manager"                       87.9
"Engineering Manager"                   87.7
"Technical Lead"                        87.4
"Frontend Developer"                    86.3
"Machine Learning Engineer"             85.3

11.'top 4 industry that has highest no of openings in 2026?'

SELECT 
    "Industry",
    SUM("Openings") AS total_openings
FROM "india_job_market_2024_2026"
WHERE "Posted_Year" = 2026
GROUP BY "Industry"
ORDER BY total_openings DESC;

"Industry"	                "total_openings"

"Information Technology"	      860
"E-Commerce"	                  365
"FinTech"	                      314
"EdTech"	                      221