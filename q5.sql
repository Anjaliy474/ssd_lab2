DELIMITER $$

CREATE PROCEDURE GetAllSubscribersWatchHistory()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE current_sub_id INT;
    DECLARE cur CURSOR FOR SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;

    history_loop: LOOP
        FETCH cur INTO current_sub_id;
        IF done THEN
            LEAVE history_loop;
        END IF;
        
        CALL GetWatchHistoryBySubscriber(current_sub_id);
    END LOOP;

    CLOSE cur;
END$$

DELIMITER ;