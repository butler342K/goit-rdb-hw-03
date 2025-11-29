-- essential
SELECT supplier_id, COUNT(*) AS cnt, AVG(price) AS avg_price  
FROM shop_db.products
GROUP BY supplier_id;

-- pretty good
SELECT p.supplier_id, s.name, COUNT(p.id) AS cnt, ROUND(AVG(p.price),2) AS avg_price  
FROM shop_db.products p
LEFT JOIN shop_db.suppliers s ON p.supplier_id = s.id
GROUP BY supplier_id;