DELIMITER //
CREATE TRIGGER trg_check_voltage BEFORE INSERT ON circuit_data
FOR EACH ROW
BEGIN
    IF NEW.voltage > 37000 THEN
        SET NEW.data_status = '异常';
        INSERT INTO alarm (alarm_id, equip_id, type, level, content, occur_time, status)
        VALUES (UUID(), NEW.circuit_id, '越限告警', '高', '回路电压越限', NOW(), '未处理');
    END IF;
END;
//

CREATE TRIGGER trg_check_pv_eff BEFORE INSERT ON pv_data
FOR EACH ROW
BEGIN
    IF NEW.efficiency < 85.00 THEN
        INSERT INTO alarm (alarm_id, equip_id, type, level, content, occur_time, status)
        VALUES (UUID(), NEW.pv_id, '设备故障', '中', '逆变器效率过低', NOW(), '未处理');
    END IF;
END;
//

CREATE PROCEDURE proc_opt_pv_model()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_point_id VARCHAR(50);
    
    DECLARE cur_pv CURSOR FOR 
        SELECT point_id FROM pv_predict 
        WHERE pred_date = CURDATE() AND ABS(pred_val - real_val)/real_val > 0.15;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur_pv;
    read_loop: LOOP
        FETCH cur_pv INTO v_point_id;
        IF done THEN LEAVE read_loop; END IF;

        IF (SELECT COUNT(*) FROM pv_predict 
            WHERE point_id = v_point_id 
            AND pred_date BETWEEN DATE_SUB(CURDATE(), INTERVAL 2 DAY) AND DATE_SUB(CURDATE(), INTERVAL 1 DAY)
            AND ABS(pred_val - real_val)/real_val > 0.15) >= 2 THEN
            
            INSERT INTO alarm (alarm_id, equip_id, type, level, content, occur_time, status)
            VALUES (UUID(), v_point_id, '模型优化', '低', '连续3天预测偏差大，建议优化模型', NOW(), '未处理');
        END IF;
    END LOOP;
    CLOSE cur_pv;
END;
//

CREATE PROCEDURE proc_calc_cost(IN p_date DATE)
BEGIN
    UPDATE peak_valley 
    SET price = 0.8500
    WHERE stat_date = p_date AND energy_type = '01'; 
END;
//

CREATE TRIGGER trg_close_alarm AFTER UPDATE ON work_order
FOR EACH ROW
BEGIN
    IF NEW.check_status = '通过' THEN
        UPDATE alarm SET status = '已结案' WHERE alarm_id = NEW.alarm_id;
    END IF;
END;
//

CREATE PROCEDURE proc_check_warranty()
BEGIN
    INSERT INTO alarm (alarm_id, equip_id, type, level, content, occur_time, status)
    SELECT UUID(), equip_id, '系统提醒', '低', CONCAT(equip_name, ' 质保即将到期'), NOW(), '未处理'
    FROM equipment
    WHERE DATEDIFF(DATE_ADD(install_date, INTERVAL warranty YEAR), NOW()) BETWEEN 0 AND 30;
END;
//
