SET FOREIGN_KEY_CHECKS=0;

DROP TABLE IF EXISTS alarm;
CREATE TABLE alarm (
  alarm_id varchar(255) NOT NULL,
  content varchar(255) DEFAULT NULL,
  equip_id varchar(255) DEFAULT NULL,
  level varchar(255) DEFAULT NULL,
  occur_time datetime DEFAULT NULL,
  status varchar(255) DEFAULT NULL,
  threshold varchar(255) DEFAULT NULL,
  type varchar(255) DEFAULT NULL,
  PRIMARY KEY (alarm_id),
  KEY idx_alarm_status (status),
  KEY idx_alarm_equip_id (equip_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS alarm_rule;
CREATE TABLE alarm_rule (
  id bigint(20) NOT NULL AUTO_INCREMENT,
  metric varchar(255) DEFAULT NULL,
  operator varchar(255) DEFAULT NULL,
  receiver varchar(255) DEFAULT NULL,
  rule_name varchar(255) DEFAULT NULL,
  threshold double DEFAULT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS calibration;
CREATE TABLE calibration (
  calib_id varchar(255) NOT NULL,
  calib_time datetime DEFAULT NULL,
  equip_id varchar(255) DEFAULT NULL,
  person bigint(20) DEFAULT NULL COMMENT '操作人ID (关联sys_user)',
  result varchar(255) DEFAULT NULL,
  PRIMARY KEY (calib_id),
  KEY fk_calibration_person (person),
  KEY idx_calib_equip_id (equip_id),
  CONSTRAINT fk_calibration_person FOREIGN KEY (person) REFERENCES sys_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS circuit;
CREATE TABLE circuit (
  circuit_id varchar(255) NOT NULL,
  rated_cur decimal(19,2) DEFAULT NULL,
  rated_vol decimal(19,2) DEFAULT NULL,
  room_id varchar(255) DEFAULT NULL,
  PRIMARY KEY (circuit_id),
  KEY idx_circuit_room_id (room_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS circuit_data;
CREATE TABLE circuit_data (
  c_data_id varchar(255) NOT NULL,
  circuit_id varchar(255) DEFAULT NULL,
  current decimal(19,2) DEFAULT NULL,
  humidity decimal(19,2) DEFAULT NULL COMMENT '环境湿度',
  data_status varchar(255) DEFAULT NULL,
  energy_fwd decimal(19,2) DEFAULT NULL,
  energy_rev decimal(19,2) DEFAULT NULL,
  power_active decimal(19,2) DEFAULT NULL,
  power_factor decimal(19,2) DEFAULT NULL,
  power_reactive decimal(19,2) DEFAULT NULL,
  rec_time datetime DEFAULT NULL,
  switch_status varchar(255) DEFAULT NULL,
  temp_cable decimal(19,2) DEFAULT NULL,
  temp_cap decimal(19,2) DEFAULT NULL,
  voltage decimal(19,2) DEFAULT NULL,
  PRIMARY KEY (c_data_id),
  KEY idx_circuit_data_id (circuit_id),
  KEY idx_circuit_data_time (rec_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS control_log;
CREATE TABLE control_log (
  log_id varchar(255) NOT NULL,
  command_val varchar(255) DEFAULT NULL,
  oper_time datetime DEFAULT NULL,
  oper_type varchar(255) DEFAULT NULL,
  operator varchar(255) DEFAULT NULL,
  status varchar(255) DEFAULT NULL,
  target_device varchar(255) DEFAULT NULL,
  PRIMARY KEY (log_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS display_conf;
CREATE TABLE display_conf (
  conf_id varchar(255) NOT NULL,
  admin_id bigint(20) DEFAULT NULL COMMENT '系统管理员ID (关联sys_user)',
  fields varchar(255) DEFAULT NULL,
  module varchar(255) DEFAULT NULL,
  permission varchar(255) DEFAULT NULL,
  refresh_rate int(11) DEFAULT NULL,
  sort_rule varchar(255) DEFAULT NULL,
  PRIMARY KEY (conf_id),
  KEY fk_display_conf_admin (admin_id),
  CONSTRAINT fk_display_conf_admin FOREIGN KEY (admin_id) REFERENCES sys_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS dist_room;
CREATE TABLE dist_room (
  room_id varchar(255) NOT NULL,
  location varchar(255) DEFAULT NULL,
  mgr_id bigint(20) DEFAULT NULL COMMENT '管理员ID (关联sys_user)',
  room_name varchar(255) DEFAULT NULL,
  run_date datetime DEFAULT NULL,
  voltage_lvl varchar(255) DEFAULT NULL,
  PRIMARY KEY (room_id),
  KEY fk_dist_room_manager (mgr_id),
  CONSTRAINT fk_dist_room_manager FOREIGN KEY (mgr_id) REFERENCES sys_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS energy_meter;
CREATE TABLE energy_meter (
  meter_id varchar(255) NOT NULL,
  calib_cycle int(11) DEFAULT NULL,
  energy_type varchar(255) DEFAULT NULL,
  install_location varchar(255) DEFAULT NULL COMMENT '能耗计量设备安装位置',
  factory varchar(255) DEFAULT NULL,
  pipe_size varchar(255) DEFAULT NULL,
  protocol varchar(255) DEFAULT NULL,
  zone_id varchar(255) DEFAULT NULL,
  ledger_id varchar(255) DEFAULT NULL COMMENT '台账编号',
  PRIMARY KEY (meter_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS equipment;
CREATE TABLE equipment (
  equip_id varchar(255) NOT NULL,
  equip_name varchar(255) DEFAULT NULL,
  equip_type varchar(255) DEFAULT NULL,
  install_date datetime DEFAULT NULL,
  model varchar(255) DEFAULT NULL,
  scrap_status varchar(255) DEFAULT NULL,
  warranty int(11) DEFAULT NULL,
  zone_id varchar(255) DEFAULT NULL,
  PRIMARY KEY (equip_id),
  KEY idx_equip_scrap_status (scrap_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS factory_zone;
CREATE TABLE factory_zone (
  zone_id varchar(255) NOT NULL,
  zone_name varchar(255) DEFAULT NULL,
  PRIMARY KEY (zone_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS grid_point;
CREATE TABLE grid_point (
  point_id varchar(255) NOT NULL,
  point_name varchar(255) DEFAULT NULL,
  PRIMARY KEY (point_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS history_trend;
CREATE TABLE history_trend (
  trend_id varchar(255) NOT NULL,
  avg_industry decimal(19,2) DEFAULT NULL,
  conf_id varchar(255) DEFAULT NULL,
  energy_type varchar(255) DEFAULT NULL,
  period varchar(255) DEFAULT NULL,
  stat_time datetime DEFAULT NULL,
  val_energy decimal(19,2) DEFAULT NULL,
  val_gen decimal(19,2) DEFAULT NULL,
  zone_id varchar(255) DEFAULT NULL,
  PRIMARY KEY (trend_id),
  KEY idx_trend_zone_id (zone_id),
  KEY idx_history_trend_time (stat_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS meter_data;
CREATE TABLE meter_data (
  m_data_id varchar(255) NOT NULL,
  meter_id varchar(255) DEFAULT NULL,
  quality varchar(255) DEFAULT NULL,
  rec_time datetime DEFAULT NULL,
  status varchar(255) DEFAULT NULL,
  unit varchar(255) DEFAULT NULL,
  value decimal(19,2) DEFAULT NULL,
  verify_status varchar(255) DEFAULT NULL,
  PRIMARY KEY (m_data_id),
  KEY idx_meter_data_meter_id (meter_id),
  KEY idx_meter_data_time (rec_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS peak_valley;
CREATE TABLE peak_valley (
  pv_stat_id varchar(255) NOT NULL,
  energy_type varchar(255) DEFAULT NULL,
  price decimal(19,2) DEFAULT NULL,
  stat_date date DEFAULT NULL,
  val_flat decimal(19,2) DEFAULT NULL,
  val_peak decimal(19,2) DEFAULT NULL,
  val_sharp decimal(19,2) DEFAULT NULL,
  val_valley decimal(19,2) DEFAULT NULL,
  zone_id varchar(255) DEFAULT NULL,
  PRIMARY KEY (pv_stat_id),
  KEY idx_peak_valley_zone (zone_id),
  KEY idx_peak_valley_date (stat_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS pv_data;
CREATE TABLE pv_data (
  p_data_id varchar(255) NOT NULL,
  current decimal(19,2) DEFAULT NULL,
  efficiency decimal(19,2) DEFAULT NULL,
  gen_daily decimal(19,2) DEFAULT NULL,
  grid_power decimal(19,2) DEFAULT NULL,
  pv_id varchar(255) DEFAULT NULL,
  rec_time datetime DEFAULT NULL,
  self_power decimal(19,2) DEFAULT NULL,
  voltage decimal(19,2) DEFAULT NULL,
  PRIMARY KEY (p_data_id),
  KEY idx_pv_data_pv_id (pv_id),
  KEY idx_pv_data_time (rec_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS pv_device;
CREATE TABLE pv_device (
  pv_id varchar(255) NOT NULL,
  calib_cycle int(11) DEFAULT NULL,
  capacity decimal(19,2) DEFAULT NULL,
  point_id varchar(255) DEFAULT NULL,
  equip_id varchar(255) DEFAULT NULL COMMENT '台账编号 (关联equipment.equip_id)',
  ledger_id varchar(255) DEFAULT NULL COMMENT '台账编号',
  protocol varchar(255) DEFAULT NULL,
  pv_type varchar(255) DEFAULT NULL,
  install_location varchar(255) DEFAULT NULL COMMENT '光伏设备安装位置',
  run_date datetime DEFAULT NULL,
  status varchar(255) DEFAULT NULL,
  PRIMARY KEY (pv_id),
  KEY fk_pv_device_equip (equip_id),
  KEY idx_pv_device_point (point_id),
  CONSTRAINT fk_pv_device_equip FOREIGN KEY (equip_id) REFERENCES equipment (equip_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS pv_predict;
CREATE TABLE pv_predict (
  pred_id varchar(255) NOT NULL,
  period varchar(255) DEFAULT NULL,
  point_id varchar(255) DEFAULT NULL,
  pred_date date DEFAULT NULL,
  pred_val decimal(19,2) DEFAULT NULL,
  version varchar(255) DEFAULT NULL,
  real_val decimal(19,2) DEFAULT NULL,
  PRIMARY KEY (pred_id),
  KEY idx_pv_predict_point (point_id),
  KEY idx_pv_pred_date (pred_date),
  KEY idx_pred_point_date (point_id,pred_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS real_summary;
CREATE TABLE real_summary (
  sum_id varchar(255) NOT NULL,
  alarm_high int(11) DEFAULT NULL,
  alarm_low int(11) DEFAULT NULL,
  alarm_mid int(11) DEFAULT NULL,
  conf_id varchar(255) DEFAULT NULL,
  pv_gen decimal(19,2) DEFAULT NULL,
  pv_self decimal(19,2) DEFAULT NULL,
  stat_time datetime DEFAULT NULL,
  total_elec decimal(19,2) DEFAULT NULL,
  total_gas decimal(19,2) DEFAULT NULL,
  total_steam decimal(19,2) DEFAULT NULL,
  total_water decimal(19,2) DEFAULT NULL,
  zone_id varchar(255) DEFAULT NULL,
  PRIMARY KEY (sum_id),
  KEY idx_sum_zone_id (zone_id),
  KEY idx_summary_stat_time (stat_time),
  KEY idx_sum_zone_time (zone_id,stat_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS sys_user;
CREATE TABLE sys_user (
  user_id bigint(20) NOT NULL AUTO_INCREMENT,
  email varchar(255) DEFAULT NULL,
  password varchar(255) DEFAULT NULL,
  phone varchar(255) DEFAULT NULL,
  real_name varchar(255) DEFAULT NULL,
  remark varchar(255) DEFAULT NULL,
  role varchar(255) DEFAULT NULL,
  status varchar(255) DEFAULT NULL,
  username varchar(255) DEFAULT NULL,
  login_fail_count int(11) DEFAULT 0 COMMENT '登录失败次数',
  lock_time datetime DEFAULT NULL COMMENT '账号锁定截止时间',
  last_login_time datetime DEFAULT NULL COMMENT '最后一次登录时间',
  last_activity_time datetime DEFAULT NULL COMMENT '最后一次活动时间 (用于超时控制)',
  PRIMARY KEY (user_id),
  KEY idx_user_security (username,status,lock_time)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS trans_data;
CREATE TABLE trans_data (
  t_data_id varchar(255) NOT NULL,
  humidity decimal(19,2) DEFAULT NULL,
  load_rate decimal(19,2) DEFAULT NULL,
  rec_time datetime DEFAULT NULL,
  status varchar(255) DEFAULT NULL,
  temp_core decimal(19,2) DEFAULT NULL,
  temp_env decimal(19,2) DEFAULT NULL,
  temp_winding decimal(19,2) DEFAULT NULL,
  trans_id varchar(255) DEFAULT NULL,
  PRIMARY KEY (t_data_id),
  KEY idx_trans_data_trans_id (trans_id),
  KEY idx_trans_data_time (rec_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS transformer;
CREATE TABLE transformer (
  trans_id varchar(255) NOT NULL,
  capacity decimal(19,2) DEFAULT NULL,
  room_id varchar(255) DEFAULT NULL,
  equip_id varchar(255) DEFAULT NULL COMMENT '台账编号 (关联equipment.equip_id)',
  status varchar(255) DEFAULT NULL,
  PRIMARY KEY (trans_id),
  KEY fk_transformer_equip (equip_id),
  KEY idx_trans_room_id (room_id),
  CONSTRAINT fk_transformer_equip FOREIGN KEY (equip_id) REFERENCES equipment (equip_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

DROP TABLE IF EXISTS work_order;
CREATE TABLE work_order (
  order_id varchar(255) NOT NULL,
  alarm_id varchar(255) DEFAULT NULL,
  attachment varchar(255) DEFAULT NULL,
  check_status varchar(255) DEFAULT NULL,
  dispatch_time datetime DEFAULT NULL,
  finish_time datetime DEFAULT NULL,
  response_time datetime DEFAULT NULL,
  result varchar(255) DEFAULT NULL,
  staff_id bigint(20) DEFAULT NULL COMMENT '处理人员ID (关联sys_user)',
  PRIMARY KEY (order_id),
  KEY fk_work_order_staff (staff_id),
  KEY idx_work_order_alarm (alarm_id),
  CONSTRAINT fk_work_order_staff FOREIGN KEY (staff_id) REFERENCES sys_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
CREATE VIEW v_transformer_monitor AS
SELECT 
    t.trans_id AS 变压器编号,
    e.equip_name AS 设备名称,
    t.capacity AS 额定容量,
    td.load_rate AS 负载率,
    td.temp_winding AS 绕组温度,
    td.temp_core AS 铁芯温度,
    td.status AS 运行状态,
    td.rec_time AS 采集时间
FROM transformer t
JOIN equipment e ON t.equip_id = e.equip_id
LEFT JOIN trans_data td ON t.trans_id = td.trans_id;
CREATE VIEW v_circuit_load_analysis AS
SELECT 
    c.circuit_id AS 回路编号,
    c.rated_vol AS 额定电压,
    cd.voltage AS 实时电压,
    cd.current AS 实时电流,
    cd.power_active AS 有功功率,
    cd.power_factor AS 功率因数,
    cd.switch_status AS 开关状态,
    cd.rec_time AS 采集时间
FROM circuit c
LEFT JOIN circuit_data cd ON c.circuit_id = cd.circuit_id;
CREATE VIEW v_room_asset_summary AS
SELECT 
    r.room_id AS 配电房编号,
    r.room_name AS 配电房名称,
    u.real_name AS 负责人,
    u.phone AS 联系方式,
    (SELECT COUNT(*) FROM transformer t WHERE t.room_id = r.room_id) AS 变压器数量,
    (SELECT COUNT(*) FROM circuit c WHERE c.room_id = r.room_id) AS 回路数量
FROM dist_room r
LEFT JOIN sys_user u ON r.mgr_id = u.user_id;
CREATE VIEW v_pv_efficiency_report AS
SELECT 
    p.pv_id AS 光伏设备编号,
    pd.gen_daily AS 当日发电量,
    pd.self_power AS 自用电量,
    pd.grid_power AS 上网电量,
    pd.efficiency AS 逆变器效率,
    pd.rec_time AS 采集时间
FROM pv_device p
LEFT JOIN pv_data pd ON p.pv_id = pd.pv_id;
CREATE VIEW v_pv_forecast_compare AS
SELECT 
    g.point_id AS 并网点编号,
    g.point_name AS 并网点名称,
    pre.pred_date AS 预测日期,
    pre.pred_val AS 预测发电量,
    pre.version AS 模型版本,
    (SELECT SUM(pd.gen_daily) FROM pv_data pd 
     JOIN pv_device pv ON pd.pv_id = pv.pv_id 
     WHERE pv.point_id = g.point_id AND DATE(pd.rec_time) = pre.pred_date) AS 实际发电量
FROM grid_point g
JOIN pv_predict pre ON g.point_id = pre.point_id;
CREATE VIEW v_pv_device_inventory AS
SELECT 
    p.pv_id AS 设备编号,
    e.equip_name AS 台账名称,
    p.pv_type AS 设备类型,
    p.capacity AS 装机容量,
    p.status AS 运行状态,
    p.install_location AS 安装位置,
    g.point_name AS 所属并网点
FROM pv_device p
JOIN equipment e ON p.equip_id = e.equip_id
LEFT JOIN grid_point g ON p.point_id = g.point_id;
CREATE VIEW v_zone_energy_cost AS
SELECT 
    z.zone_id AS 厂区编号,
    z.zone_name AS 厂区名称,
    pv.energy_type AS 能源类型,
    pv.stat_date AS 统计日期,
    (pv.val_sharp + pv.val_peak + pv.val_flat + pv.val_valley) AS 总能耗,
    ((pv.val_sharp + pv.val_peak + pv.val_flat + pv.val_valley) * pv.price) AS 能耗成本,
    pv.price AS 当前单价
FROM factory_zone z
JOIN peak_valley pv ON z.zone_id = pv.zone_id;
CREATE VIEW v_meter_reading_audit AS
SELECT 
    m.meter_id AS 设备编号,
    m.energy_type AS 能源类型,
    md.value AS 读数,
    md.unit AS 单位,
    md.quality AS 数据质量,
    md.verify_status AS 核实状态,
    md.rec_time AS 采集时间
FROM energy_meter m
JOIN meter_data md ON m.meter_id = md.meter_id;
CREATE VIEW v_energy_trend_overview AS
SELECT 
    h.trend_id AS 趋势编号,
    z.zone_name AS 厂区名称,
    h.energy_type AS 能源类型,
    h.val_energy AS 能耗值,
    h.val_gen AS 发电量,
    h.avg_industry AS 行业均值,
    h.stat_time AS 统计时间,
    h.period AS 统计周期
FROM history_trend h
JOIN factory_zone z ON h.zone_id = z.zone_id;
CREATE VIEW v_active_alarm_ops AS
SELECT 
    a.alarm_id AS 告警编号,
    a.level AS 告警等级,
    a.content AS 告警内容,
    w.order_id AS 工单编号,
    u.real_name AS 运维人员,
    w.dispatch_time AS 派单时间,
    w.check_status AS 复查状态
FROM alarm a
LEFT JOIN work_order w ON a.alarm_id = w.alarm_id
LEFT JOIN sys_user u ON w.staff_id = u.user_id
WHERE a.status != '已处理';
CREATE VIEW v_equipment_health_file AS
SELECT 
    e.equip_id AS 台账编号,
    e.equip_name AS 设备名称,
    e.install_date AS 安装时间,
    e.warranty AS 质保期,
    (SELECT MAX(calib_time) FROM calibration c WHERE c.equip_id = e.equip_id) AS 最近校准时间,
    (SELECT result FROM calibration c WHERE c.equip_id = e.equip_id ORDER BY calib_time DESC LIMIT 1) AS 最近校准结果,
    (SELECT COUNT(*) FROM alarm a WHERE a.equip_id = e.equip_id) AS 累计告警次数
FROM equipment e;
CREATE VIEW v_staff_workload_stats AS
SELECT 
    u.user_id AS 运维人员编号,
    u.real_name AS 姓名,
    COUNT(w.order_id) AS 总工单数,
    SUM(CASE WHEN w.check_status = '已完成' THEN 1 ELSE 0 END) AS 已完成工单,
    AVG(TIMESTAMPDIFF(MINUTE, w.dispatch_time, w.response_time)) AS 平均响应时间_分钟
FROM sys_user u
JOIN work_order w ON u.user_id = w.staff_id
GROUP BY u.user_id, u.real_name;
CREATE VIEW v_realtime_dashboard AS
SELECT 
    s.sum_id AS 汇总编号,
    z.zone_name AS 厂区名称,
    s.total_elec AS 总用电量,
    s.total_water AS 总用水量,
    s.total_gas AS 总气耗量,
    s.pv_gen AS 光伏总发电,
    (s.alarm_high + s.alarm_mid + s.alarm_low) AS 总告警次数,
    s.stat_time AS 统计时间
FROM real_summary s
JOIN factory_zone z ON s.zone_id = z.zone_id;

CREATE INDEX idx_trans_room_id ON transformer(room_id);          
CREATE INDEX idx_trans_data_trans_id ON trans_data(trans_id); 
CREATE INDEX idx_circuit_room_id ON circuit(room_id);           
CREATE INDEX idx_circuit_data_id ON circuit_data(circuit_id); 
CREATE INDEX idx_pv_device_point ON pv_device(point_id);         
CREATE INDEX idx_pv_data_pv_id ON pv_data(pv_id);              
CREATE INDEX idx_pv_predict_point ON pv_predict(point_id);       
CREATE INDEX idx_meter_data_meter_id ON meter_data(meter_id);    
CREATE INDEX idx_peak_valley_zone ON peak_valley(zone_id);    
CREATE INDEX idx_trend_zone_id ON history_trend(zone_id);   
CREATE INDEX idx_work_order_alarm ON work_order(alarm_id);     
CREATE INDEX idx_calib_equip_id ON calibration(equip_id);    
CREATE INDEX idx_sum_zone_id ON real_summary(zone_id);      
CREATE INDEX idx_trans_data_time ON trans_data(rec_time);
CREATE INDEX idx_circuit_data_time ON circuit_data(rec_time);
CREATE INDEX idx_pv_data_time ON pv_data(rec_time);
CREATE INDEX idx_meter_data_time ON meter_data(rec_time);
CREATE INDEX idx_pv_pred_date ON pv_predict(pred_date);
CREATE INDEX idx_peak_valley_date ON peak_valley(stat_date);
CREATE INDEX idx_history_trend_time ON history_trend(stat_time);
CREATE INDEX idx_summary_stat_time ON real_summary(stat_time);
CREATE INDEX idx_alarm_status ON alarm(status);
CREATE INDEX idx_alarm_equip_id ON alarm(equip_id);

CREATE INDEX idx_equip_scrap_status ON equipment(scrap_status);
CREATE INDEX idx_sum_zone_time ON real_summary(zone_id, stat_time);

CREATE INDEX idx_pred_point_date ON pv_predict(point_id, pred_date);