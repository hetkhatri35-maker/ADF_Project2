/* ============================================================
   DELIVERY & LOGISTICS ANALYTICS
   Database: DeliveryAnalyticsDB
   ============================================================ */


/* 1. TOTAL SHIPMENTS */
SELECT
    COUNT(DISTINCT ShipmentID) AS TotalShipments
FROM FactShipments;


/* 2. DELIVERED SHIPMENTS */
SELECT
    COUNT(DISTINCT ShipmentID) AS DeliveredShipments
FROM FactDeliveryScans
WHERE ScanStatus = 'DELIVERED';


/* 3. DELIVERY RATE */
SELECT
    CAST(
        COUNT(DISTINCT CASE
            WHEN ScanStatus = 'DELIVERED' THEN ShipmentID
        END) * 100.0
        / NULLIF((SELECT COUNT(DISTINCT ShipmentID)
                  FROM FactShipments), 0)
        AS DECIMAL(10,2)
    ) AS DeliveryRatePercentage
FROM FactDeliveryScans;


/* 4. UNDELIVERED SHIPMENTS */
SELECT
    (SELECT COUNT(DISTINCT ShipmentID)
     FROM FactShipments)
    -
    (SELECT COUNT(DISTINCT ShipmentID)
     FROM FactDeliveryScans
     WHERE ScanStatus = 'DELIVERED')
    AS UndeliveredShipments;


/* 5. TOTAL SCAN EVENTS */
SELECT
    COUNT(*) AS TotalScanEvents
FROM FactDeliveryScans;


/* 6. AVERAGE SCANS PER SHIPMENT */
SELECT
    CAST(
        (SELECT COUNT(*) FROM FactDeliveryScans) * 1.0
        / NULLIF(
            (SELECT COUNT(DISTINCT ShipmentID)
             FROM FactShipments), 0
        )
        AS DECIMAL(10,2)
    ) AS AverageScansPerShipment;


/* 7. SHIPMENT WORKLOAD BY DRIVER */
SELECT
    d.DriverName,
    d.VehicleType,
    COUNT(DISTINCT f.ShipmentID) AS TotalShipments
FROM DimDriver d
JOIN FactShipments f
    ON d.DriverKey = f.DriverKey
GROUP BY
    d.DriverName,
    d.VehicleType
ORDER BY TotalShipments DESC;


/* 8. SHIPMENT VOLUME BY ORIGIN HUB */
SELECT
    h.HubName,
    h.City,
    COUNT(DISTINCT f.ShipmentID) AS TotalShipments
FROM DimHub h
JOIN FactShipments f
    ON h.HubKey = f.OriginHubKey
GROUP BY
    h.HubName,
    h.City
ORDER BY TotalShipments DESC;


/* 9. SHIPMENT VOLUME BY DESTINATION HUB */
SELECT
    h.HubName,
    h.City,
    COUNT(DISTINCT f.ShipmentID) AS TotalShipments
FROM DimHub h
JOIN FactShipments f
    ON h.HubKey = f.DestinationHubKey
GROUP BY
    h.HubName,
    h.City
ORDER BY TotalShipments DESC;


/* 10. DELIVERY SCAN ACTIVITY BY STATUS */
SELECT
    ScanStatus,
    COUNT(*) AS TotalScanEvents,
    COUNT(DISTINCT ShipmentID) AS UniqueShipments
FROM FactDeliveryScans
GROUP BY ScanStatus
ORDER BY TotalScanEvents DESC;


/* 11. SHIPMENTS WITH DELIVERY STATUS */
SELECT
    f.ShipmentID,
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM FactDeliveryScans s
            WHERE s.ShipmentID = f.ShipmentID
              AND s.ScanStatus = 'DELIVERED'
        )
        THEN 'Delivered'
        ELSE 'Undelivered'
    END AS DeliveryStatus
FROM FactShipments f;


/* 12. ON-TIME DELIVERIES */
SELECT
    COUNT(*) AS OnTimeDeliveries
FROM FactShipments f
WHERE EXISTS (
    SELECT 1
    FROM FactDeliveryScans s
    WHERE s.ShipmentID = f.ShipmentID
      AND s.ScanStatus = 'DELIVERED'
      AND s.ScanDateKey <= f.PromisedDeliveryDateKey
);


/* 13. LATE DELIVERIES */
SELECT
    COUNT(*) AS LateDeliveries
FROM FactShipments f
WHERE EXISTS (
    SELECT 1
    FROM FactDeliveryScans s
    WHERE s.ShipmentID = f.ShipmentID
      AND s.ScanStatus = 'DELIVERED'
      AND s.ScanDateKey > f.PromisedDeliveryDateKey
);


/* 12. ON-TIME DELIVERIES */
WITH ActualDelivery AS (
    SELECT
        ShipmentID,
        MIN(ScanDateKey) AS ActualDeliveryDateKey
    FROM FactDeliveryScans
    WHERE ScanStatus = 'DELIVERED'
    GROUP BY ShipmentID
)
SELECT
    COUNT(*) AS OnTimeDeliveries
FROM FactShipments f
JOIN ActualDelivery a
    ON f.ShipmentID = a.ShipmentID
WHERE a.ActualDeliveryDateKey <= f.PromisedDeliveryDateKey;


/* 13. LATE DELIVERIES */
WITH ActualDelivery AS (
    SELECT
        ShipmentID,
        MIN(ScanDateKey) AS ActualDeliveryDateKey
    FROM FactDeliveryScans
    WHERE ScanStatus = 'DELIVERED'
    GROUP BY ShipmentID
)
SELECT
    COUNT(*) AS LateDeliveries
FROM FactShipments f
JOIN ActualDelivery a
    ON f.ShipmentID = a.ShipmentID
WHERE a.ActualDeliveryDateKey > f.PromisedDeliveryDateKey;
