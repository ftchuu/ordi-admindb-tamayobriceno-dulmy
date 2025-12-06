SELECT
  p.id,
  CONCAT(p.first_name, ' ', COALESCE(p.last_name,'')) AS patient_name,
  SUM(
    TIMESTAMPDIFF(SECOND,
      GREATEST(a.admitted_at, CONCAT(YEAR(CURDATE()),'-01-01')),
      COALESCE(a.discharged_at, NOW())
    )
  ) AS seconds_in_hospital
FROM Admissions a
JOIN Paciente p ON p.id = a.id_pacient
WHERE
  (a.discharged_at IS NULL OR a.discharged_at >= CONCAT(YEAR(CURDATE()),'-01-01'))
  AND (a.admitted_at <= NOW())
GROUP BY p.id
ORDER BY seconds_in_hospital DESC
LIMIT 5;