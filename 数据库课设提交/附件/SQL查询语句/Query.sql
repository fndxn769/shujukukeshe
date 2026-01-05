SELECT c.circuit_id, cd.voltage, c.rated_vol 
FROM circuit c 
JOIN circuit_data cd ON c.circuit_id = cd.circuit_id 
WHERE cd.voltage > c.rated_vol * 1.05;
SELECT cd.circuit_id, cd.voltage 
FROM circuit_data cd 
WHERE cd.voltage > (SELECT rated_vol * 1.05 FROM circuit c WHERE c.circuit_id = cd.circuit_id);
SELECT room_id, COUNT(trans_id) 
FROM transformer 
WHERE status = '运行' 
GROUP BY room_id;
SELECT 配电房编号,变压器数量
FROM v_room_asset_summary;
SELECT circuit_id, power_active, rec_time 
FROM circuit_data 
WHERE rec_time >= DATE_SUB(NOW(), INTERVAL 1 DAY) AND circuit_id IN (SELECT circuit_id FROM circuit WHERE room_id = 'R001');
SELECT cd.circuit_id, cd.power_active, cd.rec_time 
FROM circuit_data cd 
WHERE cd.rec_time >= '2026-01-01 00:00:00' AND EXISTS (SELECT 1 FROM circuit c WHERE c.circuit_id = cd.circuit_id AND c.room_id = 'R001');
SELECT pv_id, efficiency 
FROM pv_data 
WHERE efficiency < 85.00;
SELECT光伏设备编号,逆变器效率 
FROM v_pv_efficiency_report 
WHERE 逆变器效率< 85.00;
SELECT SUM(pd.self_power) 
FROM pv_data pd 
JOIN pv_device p ON pd.pv_id = p.pv_id 
WHERE p.point_id = 'GP001';
SELECT SUM(self_power) 
FROM pv_data 
WHERE pv_id IN (SELECT pv_id FROM pv_device WHERE point_id = 'GP001');
SELECT pred_date, ABS(pred_val - real_val)/real_val AS diff 
FROM pv_predict 
WHERE ABS(pred_val - real_val)/real_val > 0.15;
SELECT point_id, pred_date 
FROM pv_predict 
WHERE version = 'V1.0' AND ABS(pred_val - real_val)/real_val > 0.15;
SELECT zone_id, (val_valley/total_elec) as ratio 
FROM peak_valley 
GROUP BY zone_id HAVING ratio < 0.3;
SELECT zone_id FROM (SELECT zone_id, val_valley, (val_sharp+val_peak+val_flat+val_valley) as total FROM peak_valley) t 
WHERE t.val_valley / t.total < 0.3;
SELECT zone_id, SUM(val_sharp*price + val_peak*price + val_flat*price + val_valley*price)
 FROM peak_valley 
WHERE stat_date LIKE '2025-12%' 
GROUP BY zone_id;
SELECT厂区名称,SUM(能耗成本) 
FROM v_zone_energy_cost 
GROUP BY 厂区名称;
SELECT m.meter_id, d.value 
FROM energy_meter m 
JOIN meter_data d ON m.meter_id = d.meter_id 
WHERE d.quality = '差';
SELECT设备编号,读数 
FROM v_meter_reading_audit 
WHERE 数据质量 = '差';
SELECT u.real_name, AVG(TIMESTAMPDIFF(MINUTE, w.dispatch_time, w.finish_time)) 
FROM sys_user u 
JOIN work_order w ON u.user_id = w.staff_id 
JOIN alarm a ON w.alarm_id = a.alarm_id 
WHERE a.level = '高' GROUP BY u.real_name;
SELECT姓名,平均响应时间_分钟
FROM v_staff_workload_stats;
SELECT*
FROM alarm 
WHERE status != 'PROCESSED' AND type = '设备故障';
SELECT告警编号,告警内容
FROM v_active_alarm_ops 
WHERE 告警内容 LIKE '%故障%';
SELECT equip_name, model 
FROM Equipment 
WHERE DATEDIFF(DATE_ADD(install_date, INTERVAL warranty YEAR), NOW()) <= 30;
SELECT equip_id 
FROM equipment 
WHERE DATEDIFF(DATE_ADD(install_date, INTERVAL warranty YEAR), NOW()) BETWEEN 0 AND 30;
SELECT SUM(total_elec), SUM(total_water), SUM(total_gas) 
FROM real_summary 
WHERE stat_time >= CURDATE();
SELECT SUM(总用电量), SUM(总用水量), SUM(总气耗量) 
FROM v_realtime_dashboard;
SELECT level, COUNT(*) 
FROM alarm
WHERE occur_time >= DATE_SUB(NOW(), INTERVAL 24 HOUR) 
GROUP BY level;
SELECT SUM(alarm_high), SUM(alarm_mid), SUM(alarm_low) 
FROM real_summary 
WHERE stat_time >= DATE_SUB(NOW(), INTERVAL 24 HOUR);
SELECT (cur.val_gen - pre.val_gen) / pre.val_gen 
FROM history_trend cur, history_trend pre 
WHERE cur.stat_time = '2026-01-01' AND pre.stat_time = '2025-12-01' AND cur.period = 'MONTH';
SELECT能耗值, stat_time 
FROM v_energy_trend_overview 
WHERE 能源类型 = '光伏' 
ORDER BY stat_time DESC LIMIT 2;