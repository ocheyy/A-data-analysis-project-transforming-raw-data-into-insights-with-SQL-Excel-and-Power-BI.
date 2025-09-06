-- Calculate the total sum of all donations
SELECT SUM(donation) AS total_donation
FROM donation_data;

-- Show total donation amount grouped by donor gender
SELECT gender, SUM(donation) AS total_donation
FROM donation_data
GROUP BY gender;

-- Count number of donations and total sum grouped by gender
SELECT gender,
 COUNT(donation) AS number_of_donations,
 SUM(donation) AS total_donation
FROM donation_data
GROUP BY gender;

-- Total donation and number of donations, grouped by donation frequency
SELECT donor_data.donation_frequency,
 COUNT(donation_data.donation) AS number_of_donations,
 SUM(donation_data.donation) AS total_donation
FROM donor_data
JOIN donation_data ON donor_data.id = donation_data.id
GROUP BY donor_data.donation_frequency;

-- Total donation and number of donations, grouped by job field
SELECT job_field,
COUNT(donation) AS number_of_donations,
SUM(donation) AS total_donations
FROM donation_data
GROUP BY job_field;

-- Total donation and number of donations where the amount was greater than $200
SELECT COUNT(donation) AS number_of_donations,
 SUM(donation) AS total_donation
FROM donation_data
WHERE donation > 200;

-- Total donation and number of donations where the amount was less than $200
SELECT COUNT(donation) AS number_of_donations,
 SUM(donation) AS total_donation
FROM donation_data
WHERE donation < 200;

-- List the top 10 states that contributed the highest total donations
SELECT state,
    SUM(donation) AS total_donation
FROM donation_data
GROUP BY state
ORDER BY total_donation DESC
LIMIT 10;

-- List the top 10 states that contributed the least total donations
SELECT state,
    SUM(donation) AS total_donation
FROM donation_data
GROUP BY state
ORDER BY total_donation
LIMIT 10;

-- List the top 10 car models driven by the highest donors
SELECT donor_data.car,
    SUM(donation_data.donation) AS total_donation
FROM donor_data
JOIN donation_data ON donor_data.id = donation_data.id
GROUP BY donor_data.car
ORDER BY total_donation DESC
LIMIT 10;