DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE name_count INT;

    SELECT COUNT(*)
    INTO name_count
    FROM Subscribers
    WHERE SubscriberName = subName;

    IF name_count = 0 THEN
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES ((SELECT COALESCE(MAX(SubscriberID), 0) + 1 FROM Subscribers AS s), subName, CURDATE());
        SELECT 'Subscriber added.' AS Message;
    ELSE
        SELECT 'Subscriber with that name already exists.' AS Message;
    END IF;
END$$

DELIMITER ;