SET @med_id := (
  SELECT m.id
  FROM Consult c
  JOIN Prescription p ON p.id = c.id_prescription
  JOIN Medicine m ON m.id = p.id_medicine
  WHERE YEAR(c.date) = YEAR(CURDATE()) AND MONTH(c.date) = 6
  GROUP BY m.id
  ORDER BY COUNT(*) DESC
  LIMIT 1
);

SELECT
  DATE(c.date) AS day,
  COUNT(*) AS uses_on_day
FROM Consult c
JOIN Prescription p ON p.id = c.id_prescription
WHERE p.id_medicine = @med_id
  AND YEAR(c.date) = YEAR(CURDATE())
  AND MONTH(c.date) = 6
GROUP BY day
ORDER BY uses_on_day DESC, day ASC
LIMIT 1;