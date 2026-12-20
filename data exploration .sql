
-- Q1. For each doctor, count how many distinct patients they have treated.--
SELECT 
doc.DoctorID,
    CONCAT(doc.FirstName, ' ', doc.LastName) AS DoctorName,
    COUNT(DISTINCT v.PatientID) AS DistinctPatients
FROM PatientVisits AS v
JOIN Dim_Doctor AS doc
    ON v.DoctorID = doc.DoctorID
GROUP BY
    doc.DoctorID,
    doc.FirstName,
    doc.LastName
ORDER BY
    DistinctPatients DESC;

-- Q2. Show the revenue split by each payment method, along with total visits.

SELECT
    pm.PaymentMethod,
    COUNT(v.VisitID) AS TotalVisits,
    SUM(v.BillAmount) AS TotalRevenue 
FROM PatientVisits AS v
JOIN Dim_PaymentMethod AS pm
    ON v.PaymentMethodID = pm.PaymentMethodID
GROUP BY
    pm.PaymentMethod;

-- Q3. Find total revenue and number of visits for each department. */
SELECT
    d.DepartmentName,
    COUNT(v.VisitID) AS TotalVisits,
    SUM(v.BillAmount) AS TotalRevenue
FROM PatientVisits AS v
JOIN DIM_Department_Clean AS d
    ON v.DepartmentID = d.DepartmentID
GROUP BY
    d.DepartmentName
ORDER BY
    TotalRevenue DESC;

-- Q4. Rank departments based on their total revenue within each department category.

SELECT
    DepartmentCategory,
    DepartmentName,
    TotalRevenue,
    RANK() OVER (
        PARTITION BY DepartmentCategory
        ORDER BY TotalRevenue DESC
    ) AS RevenueRank
FROM (
    SELECT
        d.DepartmentCategory,
        d.DepartmentName,
        SUM(v.BillAmount) AS TotalRevenue
    FROM PatientVisits AS v
    JOIN DIM_Department_Clean AS d
        ON v.DepartmentID = d.DepartmentID
    GROUP BY
        d.DepartmentCategory,
        d.DepartmentName
) AS dept_revenue
ORDER BY
    DepartmentCategory,
    RevenueRank;

