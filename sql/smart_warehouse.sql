/*
 Navicat Premium Dump SQL

 Source Server         : 本地数据库
 Source Server Type    : MySQL
 Source Server Version : 80036 (8.0.36)
 Source Host           : localhost:3306
 Source Schema         : smart_warehouse

 Target Server Type    : MySQL
 Target Server Version : 80036 (8.0.36)
 File Encoding         : 65001

 Date: 18/09/2026 18:01:52
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for customer
-- ----------------------------
DROP TABLE IF EXISTS `customer`;
CREATE TABLE `customer`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `contact_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `level` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '普通',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '正常',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of customer
-- ----------------------------
INSERT INTO `customer` VALUES (1, '华东运营中心', '赵主管', '13710000001', '重点', '上海市浦东新区', '正常', '月度配送客户', '2026-04-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (2, '南京分拨中心', '钱主管', '13710000002', '普通', '南京市雨花台区', '正常', '周度补货', '2026-05-11 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (3, '杭州售后服务部', '孙主管', '13710000003', '重点', '杭州市上城区', '正常', '备件消耗较快', '2026-06-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (4, '广州项目组', '李主管', '13710000004', '普通', '广州市天河区', '正常', '项目制领用', '2026-06-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (5, '苏州研发中心', '郑主管', '13710000005', '普通', '苏州市工业园区', '正常', '研发耗材领用', '2026-07-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (6, '成都分拨中心', '蒋主管', '13710000006', '重点', '成都市龙泉驿区', '正常', '西南区域分拨', '2026-07-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (7, '重庆售后站', '唐主管', '13710000007', '普通', '重庆市渝北区', '正常', '售后备件领用', '2026-07-31 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (8, '合肥运营仓', '丁主管', '13710000008', '普通', '合肥市包河区', '正常', '区域补货', '2026-08-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (9, '武汉项目仓', '袁主管', '13710000009', '重点', '武汉市江夏区', '正常', '项目制领用', '2026-08-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `customer` VALUES (10, '厦门前置仓', '林主管', '13710000010', '普通', '厦门市集美区', '正常', '前置库存补充', '2026-08-09 14:50:02', '2026-09-18 17:21:59');

-- ----------------------------
-- Table structure for goods
-- ----------------------------
DROP TABLE IF EXISTS `goods`;
CREATE TABLE `goods`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `category_id` bigint NULL DEFAULT NULL,
  `specification` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `unit` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '件',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `stock_quantity` int NULL DEFAULT 0,
  `min_stock` int NULL DEFAULT 0,
  `max_stock` int NULL DEFAULT 0,
  `warehouse_id` bigint NULL DEFAULT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '上架',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 82 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goods
-- ----------------------------
INSERT INTO `goods` VALUES (1, '扫码枪电池', 'G-2026-001', 1, '7.4V/2200mAh', '块', '/uploads/demo/battery.svg', 42, 50, 300, 1, '上架', '低于安全库存', '2026-04-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (2, '热敏标签纸', 'G-2026-002', 2, '80mm*60mm', '卷', '/uploads/demo/label.svg', 860, 200, 2000, 1, '上架', '常用耗材', '2026-04-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (3, '五层瓦楞纸箱', 'G-2026-003', 3, '500*400*300', '个', '/uploads/demo/box.svg', 1200, 300, 5000, 2, '上架', '包装主材', '2026-04-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (4, '叉车轮胎', 'G-2026-004', 4, '28*9-15', '条', '/uploads/demo/tire.svg', 18, 20, 120, 3, '上架', '需补货', '2026-05-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (5, '防割手套', 'G-2026-005', 5, 'L码', '双', '/uploads/demo/glove.svg', 260, 100, 1000, 2, '上架', '劳保用品', '2026-05-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (6, '打印机碳带', 'G-2026-006', 2, '110mm*300m', '卷', '/uploads/demo/ribbon.svg', 76, 80, 600, 1, '上架', '接近下限', '2026-06-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (7, '缓冲气泡膜', 'G-2026-007', 3, '60cm*100m', '卷', '/uploads/demo/film.svg', 340, 120, 1200, 2, '上架', '出库频繁', '2026-06-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (8, '仓储货架横梁', 'G-2026-008', 4, '2.7m', '根', '/uploads/demo/beam.svg', 64, 30, 300, 3, '上架', '维修备件', '2026-07-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (9, 'RFID标签', 'G-2026-009', 1, 'UHF', '张', '/uploads/demo/rfid.svg', 5400, 1000, 10000, 1, '上架', '盘点使用', '2026-07-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (10, '安全警示胶带', 'G-2026-010', 5, '黄黑 48mm', '卷', '/uploads/demo/tape.svg', 95, 120, 800, 4, '上架', '隔离仓需补货', '2026-08-05 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (11, '无线扫码枪', 'G-2026-011', 1, '2.4G/USB', '把', '/uploads/demo/scanner.png', 32, 20, 180, 1, '上架', '分拣区常用设备', '2026-08-11 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (12, '标准木托盘', 'G-2026-012', 3, '1200*1000mm', '个', '/uploads/demo/pallet.png', 260, 80, 900, 2, '上架', '整托入库使用', '2026-08-13 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (13, '安全头盔', 'G-2026-013', 5, '黄色/可调节', '顶', '/uploads/demo/helmet.png', 84, 60, 500, 4, '上架', '访客与作业人员领用', '2026-08-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (14, '反光背心', 'G-2026-014', 5, '均码', '件', '/uploads/demo/vest.png', 118, 80, 600, 4, '上架', '夜间作业用品', '2026-08-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (15, '封箱胶带', 'G-2026-015', 3, '60mm*100m', '卷', '/uploads/demo/seal.png', 430, 160, 1600, 2, '上架', '包装线消耗品', '2026-08-17 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (16, '周转小车', 'G-2026-016', 4, '三层静音轮', '台', '/uploads/demo/cart.png', 22, 12, 100, 3, '上架', '库内拣货周转', '2026-08-19 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (17, '温湿度传感器', 'G-2026-017', 1, 'LoRa/电池款', '个', '/uploads/demo/sensor.png', 46, 30, 240, 1, '上架', '库区环境监测', '2026-08-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (18, '仓库网关', 'G-2026-018', 1, '4G/WiFi', '台', '/uploads/demo/router.png', 16, 10, 80, 1, '上架', '物联设备接入', '2026-08-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (19, '数据线缆', 'G-2026-019', 1, 'Type-C 1.5m', '根', '/uploads/demo/cable.png', 520, 180, 1800, 1, '上架', '设备维护备用', '2026-08-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (20, '防震垫片', 'G-2026-020', 4, '橡胶 80mm', '片', '/uploads/demo/pad.png', 760, 240, 2200, 3, '上架', '设备安装辅材', '2026-08-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (21, '输送线电机', 'G-2026-021', 4, '1.5kW', '台', '/uploads/demo/motor.png', 9, 12, 60, 3, '上架', '低于安全库存', '2026-08-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (22, '工业交换机', 'G-2026-022', 1, '8口千兆', '台', '/uploads/demo/switch.png', 24, 16, 120, 1, '上架', '网络备件', '2026-08-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (23, '防尘口罩', 'G-2026-023', 5, 'KN95', '盒', '/uploads/demo/mask.png', 150, 120, 1000, 4, '上架', '粉尘区备用', '2026-08-31 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (24, '应急照明灯', 'G-2026-024', 4, '双头 LED', '盏', '/uploads/demo/lamp.png', 36, 24, 160, 3, '上架', '安全巡检用品', '2026-09-02 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (25, '库门锁具', 'G-2026-025', 4, '电子锁', '套', '/uploads/demo/lock.png', 14, 10, 80, 3, '上架', '库门维护备件', '2026-09-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (26, '分拣料盒', 'G-2026-026', 3, '蓝色 400*300', '个', '/uploads/demo/tray.png', 640, 180, 1800, 2, '上架', '分拣台容器', '2026-09-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (27, '电子台秤', 'G-2026-027', 4, '150kg', '台', '/uploads/demo/scale.png', 12, 8, 60, 3, '上架', '称重复核设备', '2026-09-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (28, '充电底座', 'G-2026-028', 1, '扫码枪配套', '个', '/uploads/demo/charger.png', 28, 20, 160, 1, '上架', '扫码枪配件', '2026-09-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (29, '货架标签', 'G-2026-029', 2, '90*40mm', '张', '/uploads/demo/shelf-tag.png', 3200, 800, 8000, 1, '上架', '库位标识', '2026-09-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (30, '拉伸缠绕膜', 'G-2026-030', 3, '50cm*300m', '卷', '/uploads/demo/wrap.png', 210, 120, 900, 2, '上架', '整托包装耗材', '2026-09-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (31, '灭火器', 'G-2026-031', 1, '4kg干粉', '具', '/uploads/real-goods/fire-extinguisher.svg', 34, 20, 120, 1, '上架', '消防安全物资', '2026-04-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (32, '急救箱', 'G-2026-032', 1, '企业标准套装', '套', '/uploads/real-goods/first-aid-kit.svg', 18, 12, 80, 1, '上架', '现场急救用品', '2026-04-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (33, '对讲机', 'G-2026-033', 5, '数字手台', '台', '/uploads/real-goods/walkie-talkie.svg', 26, 15, 90, 3, '上架', '库区沟通设备', '2026-04-07 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (34, '手推车', 'G-2026-034', 3, '折叠式150kg', '辆', '/uploads/real-goods/hand-truck.svg', 14, 8, 60, 3, '上架', '搬运辅助工具', '2026-04-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (35, '护目镜', 'G-2026-035', 1, '防雾透明', '副', '/uploads/real-goods/safety-glasses.svg', 68, 60, 300, 1, '上架', '安全防护用品', '2026-04-13 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (36, '耳塞', 'G-2026-036', 1, '降噪型', '盒', '/uploads/real-goods/ear-plugs.svg', 92, 80, 400, 1, '上架', '噪声作业防护', '2026-04-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (37, '尼龙扎带', 'G-2026-037', 2, '4x200mm', '包', '/uploads/real-goods/cable-tie.svg', 160, 100, 600, 2, '上架', '包装固定耗材', '2026-04-19 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (38, '条码标签', 'G-2026-038', 4, '50x30mm', '卷', '/uploads/real-goods/barcode-label.svg', 128, 90, 500, 1, '上架', '标签打印耗材', '2026-04-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (39, '打印墨盒', 'G-2026-039', 4, '黑色标准容量', '个', '/uploads/real-goods/printer-ink.svg', 33, 20, 120, 1, '上架', '办公打印耗材', '2026-04-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (40, '标签打印机', 'G-2026-040', 4, '热敏桌面型', '台', '/uploads/real-goods/label-printer.svg', 8, 5, 40, 1, '上架', '标签打印设备', '2026-04-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (41, '重型货架', 'G-2026-041', 3, '2m四层', '组', '/uploads/real-goods/warehouse-shelf.svg', 22, 10, 80, 3, '上架', '库位扩容设备', '2026-05-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (42, '输送带', 'G-2026-042', 3, 'PVC耐磨型', '米', '/uploads/real-goods/conveyor-belt.svg', 45, 30, 160, 3, '上架', '输送线维修件', '2026-05-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (43, '深沟球轴承', 'G-2026-043', 3, '6205ZZ', '套', '/uploads/real-goods/bearing.svg', 58, 40, 220, 3, '上架', '设备常用备件', '2026-05-07 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (44, '减速机', 'G-2026-044', 3, 'RV40', '台', '/uploads/real-goods/gearbox.svg', 11, 8, 60, 3, '上架', '输送设备备件', '2026-05-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (45, '中间继电器', 'G-2026-045', 5, '24VDC', '个', '/uploads/real-goods/relay.svg', 76, 50, 240, 3, '上架', '电控维修备件', '2026-05-13 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (46, '开关电源', 'G-2026-046', 5, '24V 10A', '个', '/uploads/real-goods/power-supply.svg', 29, 20, 100, 3, '上架', '设备电源备件', '2026-05-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (47, '手持终端', 'G-2026-047', 5, '安卓PDA', '台', '/uploads/real-goods/barcode-terminal.svg', 17, 12, 80, 3, '上架', '移动盘点设备', '2026-05-19 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (48, '零件收纳盒', 'G-2026-048', 2, '蓝色中号', '个', '/uploads/real-goods/warehouse-bin.svg', 140, 80, 500, 2, '上架', '小件分类收纳', '2026-05-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (49, '自封袋', 'G-2026-049', 2, '20x30cm', '包', '/uploads/real-goods/ziplock-bag.svg', 230, 120, 700, 2, '上架', '小件包装耗材', '2026-05-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (50, '卷尺', 'G-2026-050', 4, '5米钢卷尺', '把', '/uploads/real-goods/measuring-tape.svg', 41, 25, 150, 1, '上架', '现场测量工具', '2026-05-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (51, '扫码枪备用电池', 'G-2026-051', 5, '2600mAh', '块', '/uploads/real-goods/lithium-battery.svg', 22, 15, 90, 3, '上架', '扫码设备备件', '2026-05-31 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (52, '叉车警示灯', 'G-2026-052', 1, '蓝光投射', '个', '/uploads/real-goods/flashlight.svg', 19, 12, 80, 1, '上架', '车辆安全配件', '2026-06-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (53, '库位磁吸标签', 'G-2026-053', 4, '100x60mm', '块', '/uploads/real-goods/warehouse-label.svg', 155, 80, 500, 1, '上架', '库位标识维护', '2026-06-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (54, '防滑地贴', 'G-2026-054', 1, '黄黑警示', '卷', '/uploads/real-goods/packing-tape.svg', 48, 30, 180, 1, '上架', '通道安全标识', '2026-06-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (55, '防静电手套', 'G-2026-055', 1, 'PU涂掌', '包', '/uploads/real-goods/nitrile-gloves.svg', 87, 60, 360, 1, '上架', '电子件操作防护', '2026-06-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (56, '重型纸箱', 'G-2026-056', 2, '五层大号', '个', '/uploads/real-goods/cardboard-box.svg', 340, 180, 900, 2, '上架', '大件出库包装', '2026-06-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (57, '托盘护角', 'G-2026-057', 2, '纸质L型', '包', '/uploads/real-goods/strapping-band.svg', 70, 45, 260, 2, '上架', '托盘打包保护', '2026-06-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (58, '防潮干燥剂', 'G-2026-058', 2, '50g袋装', '箱', '/uploads/real-goods/ziplock-bag.svg', 52, 40, 260, 2, '上架', '包装防潮材料', '2026-06-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (59, '仓库温度计', 'G-2026-059', 5, '电子显示', '个', '/uploads/real-goods/temperature-sensor.svg', 21, 15, 100, 4, '上架', '环境监测', '2026-06-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (60, '冷链记录仪', 'G-2026-060', 5, 'USB温度记录', '个', '/uploads/real-goods/temperature-sensor.svg', 16, 12, 80, 4, '上架', '冷链追溯设备', '2026-06-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (61, '工业网关', 'G-2026-061', 5, '4G采集网关', '台', '/uploads/real-goods/industrial-router.svg', 9, 8, 50, 3, '上架', '设备联网', '2026-06-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (62, '交换机', 'G-2026-062', 5, '8口千兆', '台', '/uploads/real-goods/industrial-router.svg', 18, 12, 80, 3, '上架', '网络设备', '2026-07-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (63, '电源线', 'G-2026-063', 5, '国标1.5米', '根', '/uploads/real-goods/ethernet-cable.svg', 115, 80, 400, 3, '上架', '设备线材', '2026-07-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (64, '接线端子', 'G-2026-064', 5, 'UK2.5B', '包', '/uploads/real-goods/relay.svg', 64, 40, 220, 3, '上架', '电控柜耗材', '2026-07-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (65, '周转筐', 'G-2026-065', 2, '600x400mm', '个', '/uploads/real-goods/warehouse-bin.svg', 190, 100, 600, 2, '上架', '拣货周转容器', '2026-07-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (66, '塑料托盘', 'G-2026-066', 2, '川字型', '个', '/uploads/real-goods/wooden-pallet.svg', 72, 40, 260, 2, '上架', '标准周转托盘', '2026-07-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (67, '盘点贴纸', 'G-2026-067', 4, '已盘标签', '卷', '/uploads/real-goods/barcode-label.svg', 88, 50, 260, 1, '上架', '盘点标识', '2026-07-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (68, '马克笔', 'G-2026-068', 4, '黑色油性', '盒', '/uploads/real-goods/notebook.svg', 46, 30, 180, 1, '上架', '现场标记工具', '2026-07-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (69, '仓库门禁卡', 'G-2026-069', 5, 'IC卡', '张', '/uploads/real-goods/rfid-tag.svg', 135, 80, 500, 1, '上架', '人员通行管理', '2026-07-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (70, '资产RFID标签', 'G-2026-070', 5, '柔性抗金属', '枚', '/uploads/real-goods/rfid-tag.svg', 260, 160, 900, 2, '上架', '设备资产标签', '2026-07-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (71, '防爆手电', 'G-2026-071', 1, '强光便携', '把', '/uploads/real-goods/flashlight.svg', 13, 10, 70, 1, '上架', '特殊区域照明', '2026-07-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (72, '防割手套', 'G-2026-072', 1, '5级防割', '副', '/uploads/real-goods/nitrile-gloves.svg', 73, 50, 300, 1, '上架', '搬运防护', '2026-08-02 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (73, '拉伸膜切割器', 'G-2026-073', 2, '手持式', '把', '/uploads/real-goods/stretch-film.svg', 27, 15, 100, 2, '上架', '包装辅助工具', '2026-08-05 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (74, '封箱器', 'G-2026-074', 2, '胶带切割器', '把', '/uploads/real-goods/packing-tape.svg', 31, 20, 120, 2, '上架', '包装作业工具', '2026-08-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (75, '气泡袋', 'G-2026-075', 2, '小号加厚', '包', '/uploads/real-goods/bubble-wrap.svg', 210, 120, 700, 2, '上架', '易碎品包装', '2026-08-11 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (76, '维修工具箱', 'G-2026-076', 3, '五金套装', '套', '/uploads/real-goods/first-aid-kit.svg', 12, 8, 60, 3, '上架', '维修工具', '2026-08-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (77, '链轮', 'G-2026-077', 3, '08B-20T', '个', '/uploads/real-goods/bearing.svg', 25, 15, 100, 3, '上架', '输送线备件', '2026-08-17 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (78, '传动皮带', 'G-2026-078', 3, 'A型橡胶', '条', '/uploads/real-goods/conveyor-belt.svg', 36, 20, 140, 3, '上架', '设备传动备件', '2026-08-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (79, '无线AP', 'G-2026-079', 5, '吸顶千兆', '台', '/uploads/real-goods/industrial-router.svg', 14, 10, 60, 3, '上架', '仓库无线覆盖', '2026-08-23 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (80, '数据采集器保护套', 'G-2026-080', 5, 'PDA硅胶套', '个', '/uploads/real-goods/barcode-terminal.svg', 32, 20, 120, 3, '上架', '手持终端保护', '2026-08-26 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods` VALUES (81, '电子手表', 'DZSB-202609', 5, NULL, '个', '/uploads/goods/2026/09/d3fc633dad264379a0fde4c17a1a715f.jpeg', 120, 11, 22, 1, '上架', NULL, '2026-09-18 17:12:39', '2026-09-18 17:12:39');

-- ----------------------------
-- Table structure for goods_category
-- ----------------------------
DROP TABLE IF EXISTS `goods_category`;
CREATE TABLE `goods_category`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '启用',
  `sort_no` int NULL DEFAULT 0,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of goods_category
-- ----------------------------
INSERT INTO `goods_category` VALUES (1, '电子元件', 'CAT-ELEC', '启用', 1, '常用电子配件', '2026-03-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods_category` VALUES (2, '办公耗材', 'CAT-OFFICE', '启用', 2, '办公用品与打印耗材', '2026-04-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods_category` VALUES (3, '包装材料', 'CAT-PACK', '启用', 3, '纸箱、胶带、缓冲材料', '2026-05-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods_category` VALUES (4, '设备备件', 'CAT-PARTS', '启用', 4, '仓储设备维修备件', '2026-06-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods_category` VALUES (5, '安全用品', 'CAT-SAFE', '启用', 5, '劳保与安全防护物资', '2026-06-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `goods_category` VALUES (6, '日常用品', 'RCYP', '启用', 6, '日常用品', '2026-09-18 17:20:54', '2026-09-18 17:21:14');

-- ----------------------------
-- Table structure for inbound_order
-- ----------------------------
DROP TABLE IF EXISTS `inbound_order`;
CREATE TABLE `inbound_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `supplier_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `goods_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `warehouse_id` bigint NULL DEFAULT NULL,
  `quantity` int NULL DEFAULT 0,
  `amount` decimal(12, 2) NULL DEFAULT 0.00,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '待审核',
  `operator_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 97 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of inbound_order
-- ----------------------------
INSERT INTO `inbound_order` VALUES (1, 'IN20260001', '苏州恒丰包装材料厂', '热敏标签纸', 2, 33, 297.00, '已入库', '一号仓管员', '系统初始化演示入库单', '2026-03-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (2, 'IN20260002', '广州安盾劳保用品有限公司', '五层瓦楞纸箱', 3, 46, 460.00, '已驳回', '二号仓管员', '系统初始化演示入库单', '2026-03-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (3, 'IN20260003', '杭州精密备件有限公司', '叉车轮胎', 4, 59, 649.00, '已入库', '仓库主管', '系统初始化演示入库单', '2026-03-31 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (4, 'IN20260004', '南京云仓贸易有限公司', '防割手套', 1, 72, 864.00, '待审核', '一号仓管员', '系统初始化演示入库单', '2026-04-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (5, 'IN20260005', '上海智联供应链有限公司', '打印机碳带', 2, 85, 1105.00, '已入库', '二号仓管员', '系统初始化演示入库单', '2026-04-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (6, 'IN20260006', '苏州恒丰包装材料厂', '缓冲气泡膜', 3, 98, 1372.00, '已驳回', '仓库主管', '系统初始化演示入库单', '2026-04-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (7, 'IN20260007', '广州安盾劳保用品有限公司', '仓储货架横梁', 4, 111, 1665.00, '已入库', '一号仓管员', '系统初始化演示入库单', '2026-04-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (8, 'IN20260008', '杭州精密备件有限公司', 'RFID标签', 1, 124, 1984.00, '待审核', '二号仓管员', '系统初始化演示入库单', '2026-04-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (9, 'IN20260009', '南京云仓贸易有限公司', '安全警示胶带', 2, 137, 2329.00, '已入库', '仓库主管', '系统初始化演示入库单', '2026-04-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (10, 'IN20260010', '上海智联供应链有限公司', '扫码枪电池', 3, 150, 2700.00, '已驳回', '一号仓管员', '系统初始化演示入库单', '2026-04-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (11, 'IN20260011', '苏州恒丰包装材料厂', '热敏标签纸', 4, 163, 3097.00, '已入库', '二号仓管员', '系统初始化演示入库单', '2026-04-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (12, 'IN20260012', '广州安盾劳保用品有限公司', '五层瓦楞纸箱', 1, 176, 3520.00, '待审核', '仓库主管', '系统初始化演示入库单', '2026-04-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (13, 'IN20260013', '杭州精密备件有限公司', '叉车轮胎', 2, 189, 3969.00, '已入库', '一号仓管员', '系统初始化演示入库单', '2026-04-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (14, 'IN20260014', '南京云仓贸易有限公司', '防割手套', 3, 202, 4444.00, '已驳回', '二号仓管员', '系统初始化演示入库单', '2026-05-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (15, 'IN20260015', '上海智联供应链有限公司', '打印机碳带', 4, 215, 4945.00, '已入库', '仓库主管', '系统初始化演示入库单', '2026-05-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (16, 'IN20260016', '苏州恒丰包装材料厂', '缓冲气泡膜', 1, 228, 5472.00, '待审核', '一号仓管员', '系统初始化演示入库单', '2026-05-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (17, 'IN20260017', '广州安盾劳保用品有限公司', '仓储货架横梁', 2, 241, 6025.00, '已入库', '二号仓管员', '系统初始化演示入库单', '2026-05-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (18, 'IN20260018', '杭州精密备件有限公司', 'RFID标签', 3, 254, 6604.00, '已驳回', '仓库主管', '系统初始化演示入库单', '2026-05-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (19, 'IN20260019', '南京云仓贸易有限公司', '安全警示胶带', 4, 267, 7209.00, '已入库', '一号仓管员', '系统初始化演示入库单', '2026-05-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (20, 'IN20260020', '上海智联供应链有限公司', '扫码枪电池', 1, 20, 560.00, '待审核', '二号仓管员', '系统初始化演示入库单', '2026-05-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (21, 'IN20260021', '苏州恒丰包装材料厂', '热敏标签纸', 2, 33, 957.00, '已入库', '仓库主管', '系统初始化演示入库单', '2026-05-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (22, 'IN20260022', '广州安盾劳保用品有限公司', '五层瓦楞纸箱', 3, 46, 1380.00, '已驳回', '一号仓管员', '系统初始化演示入库单', '2026-05-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (23, 'IN20260023', '杭州精密备件有限公司', '叉车轮胎', 4, 59, 1829.00, '已入库', '二号仓管员', '系统初始化演示入库单', '2026-05-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (24, 'IN20260024', '南京云仓贸易有限公司', '防割手套', 1, 72, 2304.00, '待审核', '仓库主管', '系统初始化演示入库单', '2026-06-02 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (25, 'IN20260025', '上海智联供应链有限公司', '打印机碳带', 2, 85, 2805.00, '已入库', '一号仓管员', '系统初始化演示入库单', '2026-06-05 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (26, 'IN20260026', '苏州恒丰包装材料厂', '缓冲气泡膜', 3, 98, 3332.00, '已驳回', '二号仓管员', '系统初始化演示入库单', '2026-06-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (27, 'IN20260027', '广州安盾劳保用品有限公司', '仓储货架横梁', 4, 111, 3885.00, '已入库', '仓库主管', '系统初始化演示入库单', '2026-06-11 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (28, 'IN20260028', '杭州精密备件有限公司', 'RFID标签', 1, 124, 4464.00, '待审核', '一号仓管员', '系统初始化演示入库单', '2026-06-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (29, 'IN20260029', '南京云仓贸易有限公司', '安全警示胶带', 2, 137, 5069.00, '已入库', '二号仓管员', '系统初始化演示入库单', '2026-06-17 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (30, 'IN20260030', '上海智联供应链有限公司', '扫码枪电池', 3, 150, 5700.00, '已驳回', '仓库主管', '系统初始化演示入库单', '2026-06-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (32, 'INX20260001', '常州安航安全用品厂', '标准木托盘', 2, 26, 338.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-05-23 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (33, 'INX20260002', '宁波托盘包装有限公司', '安全头盔', 3, 37, 518.00, '已驳回', '二号仓管员', '扩展演示入库单', '2026-05-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (34, 'INX20260003', '合肥智控物联科技', '反光背心', 4, 48, 720.00, '已入库', '仓库主管', '扩展演示入库单', '2026-05-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (35, 'INX20260004', '武汉仓储备件中心', '封箱胶带', 1, 59, 944.00, '待审核', '一号仓管员', '扩展演示入库单', '2026-05-29 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (36, 'INX20260005', '无锡迅捷设备有限公司', '周转小车', 2, 70, 1190.00, '已入库', '二号仓管员', '扩展演示入库单', '2026-05-31 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (37, 'INX20260006', '常州安航安全用品厂', '温湿度传感器', 3, 81, 1458.00, '已驳回', '仓库主管', '扩展演示入库单', '2026-06-02 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (38, 'INX20260007', '宁波托盘包装有限公司', '仓库网关', 4, 92, 1748.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-06-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (39, 'INX20260008', '合肥智控物联科技', '数据线缆', 1, 103, 2060.00, '待审核', '二号仓管员', '扩展演示入库单', '2026-06-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (40, 'INX20260009', '武汉仓储备件中心', '防震垫片', 2, 114, 2394.00, '已入库', '仓库主管', '扩展演示入库单', '2026-06-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (41, 'INX20260010', '无锡迅捷设备有限公司', '输送线电机', 3, 125, 2750.00, '已驳回', '一号仓管员', '扩展演示入库单', '2026-06-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (42, 'INX20260011', '常州安航安全用品厂', '工业交换机', 4, 136, 3128.00, '已入库', '二号仓管员', '扩展演示入库单', '2026-06-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (43, 'INX20260012', '宁波托盘包装有限公司', '防尘口罩', 1, 147, 3528.00, '待审核', '仓库主管', '扩展演示入库单', '2026-06-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (44, 'INX20260013', '合肥智控物联科技', '应急照明灯', 2, 158, 3950.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-06-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (45, 'INX20260014', '武汉仓储备件中心', '库门锁具', 3, 169, 4394.00, '已驳回', '二号仓管员', '扩展演示入库单', '2026-06-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (46, 'INX20260015', '无锡迅捷设备有限公司', '分拣料盒', 4, 180, 4860.00, '已入库', '仓库主管', '扩展演示入库单', '2026-06-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (47, 'INX20260016', '常州安航安全用品厂', '电子台秤', 1, 191, 5348.00, '待审核', '一号仓管员', '扩展演示入库单', '2026-06-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (48, 'INX20260017', '宁波托盘包装有限公司', '充电底座', 2, 202, 5858.00, '已入库', '二号仓管员', '扩展演示入库单', '2026-06-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (49, 'INX20260018', '合肥智控物联科技', '货架标签', 3, 213, 6390.00, '已驳回', '仓库主管', '扩展演示入库单', '2026-06-26 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (50, 'INX20260019', '武汉仓储备件中心', '拉伸缠绕膜', 4, 224, 6944.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-06-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (51, 'INX20260020', '无锡迅捷设备有限公司', '无线扫码枪', 1, 15, 480.00, '待审核', '二号仓管员', '扩展演示入库单', '2026-06-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (52, 'INX20260021', '常州安航安全用品厂', '标准木托盘', 2, 26, 858.00, '已入库', '仓库主管', '扩展演示入库单', '2026-07-02 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (53, 'INX20260022', '宁波托盘包装有限公司', '安全头盔', 3, 37, 1258.00, '已驳回', '一号仓管员', '扩展演示入库单', '2026-07-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (54, 'INX20260023', '合肥智控物联科技', '反光背心', 4, 48, 1680.00, '已入库', '二号仓管员', '扩展演示入库单', '2026-07-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (55, 'INX20260024', '武汉仓储备件中心', '封箱胶带', 1, 59, 2124.00, '待审核', '仓库主管', '扩展演示入库单', '2026-07-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (56, 'INX20260025', '无锡迅捷设备有限公司', '周转小车', 2, 70, 2590.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-07-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (57, 'INX20260026', '常州安航安全用品厂', '温湿度传感器', 3, 81, 3078.00, '已驳回', '二号仓管员', '扩展演示入库单', '2026-07-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (58, 'INX20260027', '宁波托盘包装有限公司', '仓库网关', 4, 92, 3588.00, '已入库', '仓库主管', '扩展演示入库单', '2026-07-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (59, 'INX20260028', '合肥智控物联科技', '数据线缆', 1, 103, 4120.00, '待审核', '一号仓管员', '扩展演示入库单', '2026-07-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (60, 'INX20260029', '武汉仓储备件中心', '防震垫片', 2, 114, 4674.00, '已入库', '二号仓管员', '扩展演示入库单', '2026-07-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (61, 'INX20260030', '无锡迅捷设备有限公司', '输送线电机', 3, 125, 5250.00, '已驳回', '仓库主管', '扩展演示入库单', '2026-07-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (62, 'INX20260031', '常州安航安全用品厂', '工业交换机', 4, 136, 5848.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-07-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (63, 'INX20260032', '宁波托盘包装有限公司', '防尘口罩', 1, 147, 6468.00, '待审核', '二号仓管员', '扩展演示入库单', '2026-07-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (64, 'INX20260033', '合肥智控物联科技', '应急照明灯', 2, 158, 7110.00, '已入库', '仓库主管', '扩展演示入库单', '2026-07-26 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (65, 'INX20260034', '武汉仓储备件中心', '库门锁具', 3, 169, 7774.00, '已驳回', '一号仓管员', '扩展演示入库单', '2026-07-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (66, 'INX20260035', '无锡迅捷设备有限公司', '分拣料盒', 4, 180, 8460.00, '已入库', '二号仓管员', '扩展演示入库单', '2026-07-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (67, 'INX20260036', '常州安航安全用品厂', '电子台秤', 1, 191, 9168.00, '待审核', '仓库主管', '扩展演示入库单', '2026-08-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (68, 'INX20260037', '宁波托盘包装有限公司', '充电底座', 2, 202, 9898.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-08-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (69, 'INX20260038', '合肥智控物联科技', '货架标签', 3, 213, 10650.00, '已驳回', '二号仓管员', '扩展演示入库单', '2026-08-05 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (70, 'INX20260039', '武汉仓储备件中心', '拉伸缠绕膜', 4, 224, 11424.00, '已入库', '仓库主管', '扩展演示入库单', '2026-08-07 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `inbound_order` VALUES (71, 'INX20260040', '无锡迅捷设备有限公司', '无线扫码枪', 1, 15, 780.00, '已入库', '一号仓管员', '扩展演示入库单', '2026-08-09 14:50:02', '2026-09-18 17:22:13');
INSERT INTO `inbound_order` VALUES (96, 'INX20260041', '江苏南通xxx公司', '电子手表', 1, 20, 4513.00, '已入库', '1', '2', '2026-09-18 17:13:34', '2026-09-18 17:13:55');

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '已发布',
  `publisher` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (1, '月度盘点安排', '请各仓库在本周五前完成重点货品盘点。', '已发布', '系统管理员', '2026-09-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `notice` VALUES (2, '低库存处理提醒', '库存预警等级为高的数据需要优先处理并登记结果。', '已发布', '系统管理员', '2026-09-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `notice` VALUES (3, '入库单审核规范', '入库单需核对供应商、数量、金额和仓库信息。', '草稿', '系统管理员', '2026-09-14 14:50:02', '2026-09-18 14:50:02');

-- ----------------------------
-- Table structure for operation_log
-- ----------------------------
DROP TABLE IF EXISTS `operation_log`;
CREATE TABLE `operation_log`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `operator_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `module` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `action` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of operation_log
-- ----------------------------
INSERT INTO `operation_log` VALUES (1, '系统管理员', '用户', '登录', '管理员登录系统', '2026-09-16 14:50:02');
INSERT INTO `operation_log` VALUES (2, '仓库主管', '入库单', '审核', '审核入库单 IN2026008', '2026-09-17 14:50:02');
INSERT INTO `operation_log` VALUES (3, '一号仓管员', '库存预警', '处理', '处理热敏标签纸预警', '2026-09-18 02:50:02');
INSERT INTO `operation_log` VALUES (4, '二号仓管员', '盘点', '新增', '新增叉车轮胎盘点记录', '2026-09-18 11:50:02');
INSERT INTO `operation_log` VALUES (5, '仓库主管', '库存盘点', '编辑', '仓库主管编辑库存盘点数据', '2026-09-18 14:55:01');
INSERT INTO `operation_log` VALUES (6, '仓库主管', '入库单', '新增', '仓库主管新增入库单数据', '2026-09-18 14:55:21');
INSERT INTO `operation_log` VALUES (7, '仓库主管', '入库单', '删除', '仓库主管删除入库单数据', '2026-09-18 14:55:31');
INSERT INTO `operation_log` VALUES (8, '仓库主管', '库存盘点', '编辑', '仓库主管编辑库存盘点数据', '2026-09-18 15:14:59');
INSERT INTO `operation_log` VALUES (9, '系统管理员', '货品', '新增', '系统管理员新增货品数据', '2026-09-18 17:12:39');
INSERT INTO `operation_log` VALUES (10, '系统管理员', '入库单', '新增', '系统管理员新增入库单数据', '2026-09-18 17:13:34');
INSERT INTO `operation_log` VALUES (11, '系统管理员', '入库单', '编辑', '系统管理员编辑入库单数据', '2026-09-18 17:13:55');
INSERT INTO `operation_log` VALUES (12, '系统管理员', '仓库', '新增', '系统管理员新增仓库数据', '2026-09-18 17:20:24');
INSERT INTO `operation_log` VALUES (13, '系统管理员', '仓库', '编辑', '系统管理员编辑仓库数据', '2026-09-18 17:20:34');
INSERT INTO `operation_log` VALUES (14, '系统管理员', '货品分类', '新增', '系统管理员新增货品分类数据', '2026-09-18 17:20:54');
INSERT INTO `operation_log` VALUES (15, '系统管理员', '货品分类', '编辑', '系统管理员编辑货品分类数据', '2026-09-18 17:21:14');
INSERT INTO `operation_log` VALUES (16, '系统管理员', '供应商', '编辑', '系统管理员编辑供应商数据', '2026-09-18 17:21:50');
INSERT INTO `operation_log` VALUES (17, '系统管理员', '客户', '编辑', '系统管理员编辑客户数据', '2026-09-18 17:21:59');
INSERT INTO `operation_log` VALUES (18, '系统管理员', '入库单', '编辑', '系统管理员编辑入库单数据', '2026-09-18 17:22:13');
INSERT INTO `operation_log` VALUES (19, '系统管理员', '库存预警', '编辑', '系统管理员编辑库存预警数据', '2026-09-18 17:22:26');
INSERT INTO `operation_log` VALUES (20, '系统管理员', '用户', '新增', '系统管理员新增用户数据', '2026-09-18 17:23:00');

-- ----------------------------
-- Table structure for outbound_order
-- ----------------------------
DROP TABLE IF EXISTS `outbound_order`;
CREATE TABLE `outbound_order`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `customer_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `goods_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `warehouse_id` bigint NULL DEFAULT NULL,
  `quantity` int NULL DEFAULT 0,
  `amount` decimal(12, 2) NULL DEFAULT 0.00,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '待出库',
  `operator_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 95 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of outbound_order
-- ----------------------------
INSERT INTO `outbound_order` VALUES (1, 'OUT20260001', '南京分拨中心', '热敏标签纸', 2, 19, 209.00, '已出库', '一号仓管员', '系统初始化演示出库单', '2026-04-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (2, 'OUT20260002', '杭州售后服务部', '五层瓦楞纸箱', 3, 28, 336.00, '已取消', '二号仓管员', '系统初始化演示出库单', '2026-04-07 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (3, 'OUT20260003', '广州项目组', '叉车轮胎', 4, 37, 481.00, '已出库', '仓库主管', '系统初始化演示出库单', '2026-04-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (4, 'OUT20260004', '苏州研发中心', '防割手套', 1, 46, 644.00, '待出库', '一号仓管员', '系统初始化演示出库单', '2026-04-13 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (5, 'OUT20260005', '华东运营中心', '打印机碳带', 2, 55, 825.00, '已出库', '二号仓管员', '系统初始化演示出库单', '2026-04-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (6, 'OUT20260006', '南京分拨中心', '缓冲气泡膜', 3, 64, 1024.00, '已取消', '仓库主管', '系统初始化演示出库单', '2026-04-19 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (7, 'OUT20260007', '杭州售后服务部', '仓储货架横梁', 4, 73, 1241.00, '已出库', '一号仓管员', '系统初始化演示出库单', '2026-04-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (8, 'OUT20260008', '广州项目组', 'RFID标签', 1, 82, 1476.00, '待出库', '二号仓管员', '系统初始化演示出库单', '2026-04-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (9, 'OUT20260009', '苏州研发中心', '安全警示胶带', 2, 91, 1729.00, '已出库', '仓库主管', '系统初始化演示出库单', '2026-04-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (10, 'OUT20260010', '华东运营中心', '扫码枪电池', 3, 100, 2000.00, '已取消', '一号仓管员', '系统初始化演示出库单', '2026-05-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (11, 'OUT20260011', '南京分拨中心', '热敏标签纸', 4, 109, 2289.00, '已出库', '二号仓管员', '系统初始化演示出库单', '2026-05-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (12, 'OUT20260012', '杭州售后服务部', '五层瓦楞纸箱', 1, 118, 2596.00, '待出库', '仓库主管', '系统初始化演示出库单', '2026-05-07 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (13, 'OUT20260013', '广州项目组', '叉车轮胎', 2, 127, 2921.00, '已出库', '一号仓管员', '系统初始化演示出库单', '2026-05-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (14, 'OUT20260014', '苏州研发中心', '防割手套', 3, 136, 3264.00, '已取消', '二号仓管员', '系统初始化演示出库单', '2026-05-13 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (15, 'OUT20260015', '华东运营中心', '打印机碳带', 4, 145, 3625.00, '已出库', '仓库主管', '系统初始化演示出库单', '2026-05-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (16, 'OUT20260016', '南京分拨中心', '缓冲气泡膜', 1, 154, 4004.00, '待出库', '一号仓管员', '系统初始化演示出库单', '2026-05-19 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (17, 'OUT20260017', '杭州售后服务部', '仓储货架横梁', 2, 163, 4401.00, '已出库', '二号仓管员', '系统初始化演示出库单', '2026-05-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (18, 'OUT20260018', '广州项目组', 'RFID标签', 3, 172, 4816.00, '已取消', '仓库主管', '系统初始化演示出库单', '2026-05-25 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (19, 'OUT20260019', '苏州研发中心', '安全警示胶带', 4, 181, 5249.00, '已出库', '一号仓管员', '系统初始化演示出库单', '2026-05-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (20, 'OUT20260020', '华东运营中心', '扫码枪电池', 1, 10, 300.00, '待出库', '二号仓管员', '系统初始化演示出库单', '2026-05-31 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (21, 'OUT20260021', '南京分拨中心', '热敏标签纸', 2, 19, 589.00, '已出库', '仓库主管', '系统初始化演示出库单', '2026-06-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (22, 'OUT20260022', '杭州售后服务部', '五层瓦楞纸箱', 3, 28, 896.00, '已取消', '一号仓管员', '系统初始化演示出库单', '2026-06-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (23, 'OUT20260023', '广州项目组', '叉车轮胎', 4, 37, 1221.00, '已出库', '二号仓管员', '系统初始化演示出库单', '2026-06-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (24, 'OUT20260024', '苏州研发中心', '防割手套', 1, 46, 1564.00, '待出库', '仓库主管', '系统初始化演示出库单', '2026-06-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (25, 'OUT20260025', '华东运营中心', '打印机碳带', 2, 55, 1925.00, '已出库', '一号仓管员', '系统初始化演示出库单', '2026-06-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (26, 'OUT20260026', '南京分拨中心', '缓冲气泡膜', 3, 64, 2304.00, '已取消', '二号仓管员', '系统初始化演示出库单', '2026-06-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (27, 'OUT20260027', '杭州售后服务部', '仓储货架横梁', 4, 73, 2701.00, '已出库', '仓库主管', '系统初始化演示出库单', '2026-06-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (28, 'OUT20260028', '广州项目组', 'RFID标签', 1, 82, 3116.00, '待出库', '一号仓管员', '系统初始化演示出库单', '2026-06-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (29, 'OUT20260029', '苏州研发中心', '安全警示胶带', 2, 91, 3549.00, '已出库', '二号仓管员', '系统初始化演示出库单', '2026-06-27 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (30, 'OUT20260030', '华东运营中心', '扫码枪电池', 3, 100, 4000.00, '已取消', '仓库主管', '系统初始化演示出库单', '2026-06-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (32, 'OUTX20260001', '重庆售后站', '标准木托盘', 2, 15, 240.00, '已出库', '一号仓管员', '扩展演示出库单', '2026-06-02 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (33, 'OUTX20260002', '合肥运营仓', '安全头盔', 3, 22, 374.00, '已取消', '二号仓管员', '扩展演示出库单', '2026-06-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (34, 'OUTX20260003', '武汉项目仓', '反光背心', 4, 29, 522.00, '已出库', '仓库主管', '扩展演示出库单', '2026-06-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (35, 'OUTX20260004', '厦门前置仓', '封箱胶带', 1, 36, 684.00, '待出库', '一号仓管员', '扩展演示出库单', '2026-06-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (36, 'OUTX20260005', '成都分拨中心', '周转小车', 2, 43, 860.00, '已出库', '二号仓管员', '扩展演示出库单', '2026-06-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (37, 'OUTX20260006', '重庆售后站', '温湿度传感器', 3, 50, 1050.00, '已取消', '仓库主管', '扩展演示出库单', '2026-06-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (38, 'OUTX20260007', '合肥运营仓', '仓库网关', 4, 57, 1254.00, '已出库', '一号仓管员', '扩展演示出库单', '2026-06-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (39, 'OUTX20260008', '武汉项目仓', '数据线缆', 1, 64, 1472.00, '待出库', '二号仓管员', '扩展演示出库单', '2026-06-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (40, 'OUTX20260009', '厦门前置仓', '防震垫片', 2, 71, 1704.00, '已出库', '仓库主管', '扩展演示出库单', '2026-06-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (41, 'OUTX20260010', '成都分拨中心', '输送线电机', 3, 78, 1950.00, '已取消', '一号仓管员', '扩展演示出库单', '2026-06-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (42, 'OUTX20260011', '重庆售后站', '工业交换机', 4, 85, 2210.00, '已出库', '二号仓管员', '扩展演示出库单', '2026-06-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (43, 'OUTX20260012', '合肥运营仓', '防尘口罩', 1, 92, 2484.00, '待出库', '仓库主管', '扩展演示出库单', '2026-06-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (44, 'OUTX20260013', '武汉项目仓', '应急照明灯', 2, 99, 2772.00, '已出库', '一号仓管员', '扩展演示出库单', '2026-06-26 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (45, 'OUTX20260014', '厦门前置仓', '库门锁具', 3, 106, 3074.00, '已取消', '二号仓管员', '扩展演示出库单', '2026-06-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (46, 'OUTX20260015', '成都分拨中心', '分拣料盒', 4, 113, 3390.00, '已出库', '仓库主管', '扩展演示出库单', '2026-06-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (47, 'OUTX20260016', '重庆售后站', '电子台秤', 1, 120, 3720.00, '待出库', '一号仓管员', '扩展演示出库单', '2026-07-02 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (48, 'OUTX20260017', '合肥运营仓', '充电底座', 2, 127, 4064.00, '已出库', '二号仓管员', '扩展演示出库单', '2026-07-04 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (49, 'OUTX20260018', '武汉项目仓', '货架标签', 3, 134, 4422.00, '已取消', '仓库主管', '扩展演示出库单', '2026-07-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (50, 'OUTX20260019', '厦门前置仓', '拉伸缠绕膜', 4, 141, 4794.00, '已出库', '一号仓管员', '扩展演示出库单', '2026-07-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (51, 'OUTX20260020', '成都分拨中心', '无线扫码枪', 1, 148, 5180.00, '待出库', '二号仓管员', '扩展演示出库单', '2026-07-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (52, 'OUTX20260021', '重庆售后站', '标准木托盘', 2, 155, 5580.00, '已出库', '仓库主管', '扩展演示出库单', '2026-07-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (53, 'OUTX20260022', '合肥运营仓', '安全头盔', 3, 162, 5994.00, '已取消', '一号仓管员', '扩展演示出库单', '2026-07-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (54, 'OUTX20260023', '武汉项目仓', '反光背心', 4, 9, 342.00, '已出库', '二号仓管员', '扩展演示出库单', '2026-07-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (55, 'OUTX20260024', '厦门前置仓', '封箱胶带', 1, 16, 624.00, '待出库', '仓库主管', '扩展演示出库单', '2026-07-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (56, 'OUTX20260025', '成都分拨中心', '周转小车', 2, 23, 920.00, '已出库', '一号仓管员', '扩展演示出库单', '2026-07-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (57, 'OUTX20260026', '重庆售后站', '温湿度传感器', 3, 30, 1230.00, '已取消', '二号仓管员', '扩展演示出库单', '2026-07-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (58, 'OUTX20260027', '合肥运营仓', '仓库网关', 4, 37, 1554.00, '已出库', '仓库主管', '扩展演示出库单', '2026-07-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (59, 'OUTX20260028', '武汉项目仓', '数据线缆', 1, 44, 1892.00, '待出库', '一号仓管员', '扩展演示出库单', '2026-07-26 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (60, 'OUTX20260029', '厦门前置仓', '防震垫片', 2, 51, 2244.00, '已出库', '二号仓管员', '扩展演示出库单', '2026-07-28 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (61, 'OUTX20260030', '成都分拨中心', '输送线电机', 3, 58, 2610.00, '已取消', '仓库主管', '扩展演示出库单', '2026-07-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (62, 'OUTX20260031', '重庆售后站', '工业交换机', 4, 65, 2990.00, '已出库', '一号仓管员', '扩展演示出库单', '2026-08-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (63, 'OUTX20260032', '合肥运营仓', '防尘口罩', 1, 72, 3384.00, '待出库', '二号仓管员', '扩展演示出库单', '2026-08-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (64, 'OUTX20260033', '武汉项目仓', '应急照明灯', 2, 79, 3792.00, '已出库', '仓库主管', '扩展演示出库单', '2026-08-05 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (65, 'OUTX20260034', '厦门前置仓', '库门锁具', 3, 86, 4214.00, '已取消', '一号仓管员', '扩展演示出库单', '2026-08-07 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (66, 'OUTX20260035', '成都分拨中心', '分拣料盒', 4, 93, 4650.00, '已出库', '二号仓管员', '扩展演示出库单', '2026-08-09 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (67, 'OUTX20260036', '重庆售后站', '电子台秤', 1, 100, 5100.00, '待出库', '仓库主管', '扩展演示出库单', '2026-08-11 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (68, 'OUTX20260037', '合肥运营仓', '充电底座', 2, 107, 5564.00, '已出库', '一号仓管员', '扩展演示出库单', '2026-08-13 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (69, 'OUTX20260038', '武汉项目仓', '货架标签', 3, 114, 6042.00, '已取消', '二号仓管员', '扩展演示出库单', '2026-08-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (70, 'OUTX20260039', '厦门前置仓', '拉伸缠绕膜', 4, 121, 6534.00, '已出库', '仓库主管', '扩展演示出库单', '2026-08-17 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `outbound_order` VALUES (71, 'OUTX20260040', '成都分拨中心', '无线扫码枪', 1, 128, 7040.00, '待出库', '一号仓管员', '扩展演示出库单', '2026-08-19 14:50:02', '2026-09-18 14:50:02');

-- ----------------------------
-- Table structure for stock_alert
-- ----------------------------
DROP TABLE IF EXISTS `stock_alert`;
CREATE TABLE `stock_alert`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `goods_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `alert_type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `current_stock` int NULL DEFAULT 0,
  `min_stock` int NULL DEFAULT 0,
  `level` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '中',
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '待处理',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stock_alert
-- ----------------------------
INSERT INTO `stock_alert` VALUES (1, '扫码枪电池', '低库存', 42, 50, '高', '待处理', '建议本周补货 120 块', '2026-09-08 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (2, '叉车轮胎', '低库存', 18, 20, '高', '待处理', '设备维修备件不足', '2026-09-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (3, '打印机碳带', '接近下限', 76, 80, '中', '待处理', '建议跟随标签纸一起采购', '2026-09-13 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (4, '安全警示胶带', '低库存', 95, 120, '中', '待处理', '隔离仓消耗增加', '2026-09-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (5, 'RFID标签', '库存充足', 5400, 1000, '低', '已处理', '无需补货', '2026-09-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (6, '输送线电机', '低库存', 9, 12, '高', '待处理', '建议立即补货 20 台', '2026-09-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (7, '叉车轮胎', '低库存', 18, 20, '高', '待处理', '维修季消耗较快', '2026-09-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (8, '扫码枪电池', '低库存', 42, 50, '高', '待处理', '一线设备备用不足', '2026-09-17 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_alert` VALUES (9, '打印机碳带', '接近下限', 76, 80, '中', '已处理', '建议随标签纸合并采购', '2026-09-17 14:50:02', '2026-09-18 17:22:26');
INSERT INTO `stock_alert` VALUES (10, '拉伸缠绕膜', '接近下限', 210, 120, '低', '已处理', '暂不需要补货', '2026-09-15 14:50:02', '2026-09-18 14:50:02');

-- ----------------------------
-- Table structure for stock_check
-- ----------------------------
DROP TABLE IF EXISTS `stock_check`;
CREATE TABLE `stock_check`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `check_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `goods_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `warehouse_id` bigint NULL DEFAULT NULL,
  `book_quantity` int NULL DEFAULT 0,
  `real_quantity` int NULL DEFAULT 0,
  `difference_quantity` int NULL DEFAULT 0,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '待处理',
  `operator_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stock_check
-- ----------------------------
INSERT INTO `stock_check` VALUES (1, 'CHK2026001', '扫码枪电池', 1, 46, 42, -4, '待处理', '仓库主管', '低库存需复核', '2026-08-17 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_check` VALUES (2, 'CHK2026002', '热敏标签纸', 1, 860, 858, -2, '已完成', '一号仓管员', '误差正常', '2026-08-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_check` VALUES (3, 'CHK2026003', '叉车轮胎', 3, 20, 18, -2, '待处理', '二号仓管员', '需确认领用记录', '2026-08-29 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_check` VALUES (4, 'CHK2026004', 'RFID标签', 1, 5400, 5410, 10, '已完成', '仓库主管', '盘盈入账', '2026-09-06 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_check` VALUES (5, 'CHK2026005', '安全警示胶带', 4, 100, 95, -5, '待处理', '一号仓管员', '隔离仓领用未登记', '2026-09-12 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_check` VALUES (6, 'CHK2026006', '输送线电机', 3, 10, 9, -1, '待处理', '二号仓管员', '维修领用待补登记', '2026-09-15 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_check` VALUES (7, 'CHK2026007', '标准木托盘', 2, 260, 260, 0, '已完成', '一号仓管员', '账实一致', '2026-09-16 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `stock_check` VALUES (8, 'CHK2026008', '货架标签', 1, 3200, 3188, 0, '已完成', '仓库主管', '分拣区消耗差异', '2026-09-17 14:50:02', '2026-09-18 15:14:59');

-- ----------------------------
-- Table structure for supplier
-- ----------------------------
DROP TABLE IF EXISTS `supplier`;
CREATE TABLE `supplier`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `contact_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `level` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT 'A级',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '合作中',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of supplier
-- ----------------------------
INSERT INTO `supplier` VALUES (1, '上海智联供应链有限公司', '张经理', '13910000001', 'A级', '上海市闵行区', '合作中', '交付稳定', '2026-04-11 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (2, '苏州恒丰包装材料厂', '李主管', '13910000002', 'A级', '苏州市吴中区', '合作中', '包装材料主供', '2026-05-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (3, '广州安盾劳保用品有限公司', '陈经理', '13910000003', 'B级', '广州市白云区', '合作中', '安全用品供应', '2026-05-23 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (4, '杭州精密备件有限公司', '周工', '13910000004', 'B级', '杭州市滨江区', '合作中', '备件交期需跟踪', '2026-06-24 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (5, '南京云仓贸易有限公司', '王经理', '13910000005', 'C级', '南京市江宁区', '暂停', '价格需复核', '2026-07-14 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (6, '无锡迅捷设备有限公司', '刘经理', '13910000006', 'A级', '无锡市新吴区', '合作中', '扫码设备与配件', '2026-07-30 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (7, '常州安航安全用品厂', '何主管', '13910000007', 'B级', '常州市武进区', '合作中', '安全用品补充供应商', '2026-08-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (8, '宁波托盘包装有限公司', '许经理', '13910000008', 'A级', '宁波市北仑区', '合作中', '托盘与包装材料', '2026-08-03 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (9, '合肥智控物联科技', '马工', '13910000009', 'B级', '合肥市高新区', '合作中', '传感器与网关', '2026-08-07 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `supplier` VALUES (10, '武汉仓储备件中心', '郭经理', '13910000010', 'B级', '武汉市东西湖区', '合作中', '输送线与库门备件', '2026-08-10 14:50:02', '2026-09-18 17:21:50');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `code`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, 'ADMIN', '管理员', '拥有系统全部管理权限', '2026-09-18 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `sys_role` VALUES (2, 'KEEPER', '仓管员', '负责库存、入库、出库和盘点业务', '2026-09-18 14:50:02', '2026-09-18 14:50:02');

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `password` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `real_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `role_id` bigint NOT NULL,
  `phone` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '启用',
  `last_login_time` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '123456', '系统管理员', 1, '13800000001', NULL, '启用', '2026-09-18 17:19:10', '2026-03-22 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `sys_user` VALUES (2, 'keeper', '123456', '仓库主管', 2, '13800000002', NULL, '启用', '2026-09-18 17:23:15', '2026-05-21 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `sys_user` VALUES (3, 'wms01', '123456', '一号仓管员', 2, '13800000003', NULL, '启用', NULL, '2026-06-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `sys_user` VALUES (4, 'wms02', '123456', '二号仓管员', 2, '13800000004', NULL, '启用', NULL, '2026-07-20 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `sys_user` VALUES (5, 'CG001', '123456', '张晓丽', 2, '18912345678', NULL, '启用', NULL, '2026-09-18 17:23:00', '2026-09-18 17:23:00');

-- ----------------------------
-- Table structure for warehouse
-- ----------------------------
DROP TABLE IF EXISTS `warehouse`;
CREATE TABLE `warehouse`  (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `manager` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `capacity` decimal(12, 2) NULL DEFAULT 0.00,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '启用',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of warehouse
-- ----------------------------
INSERT INTO `warehouse` VALUES (1, '华东一号仓', 'WH-HD-01', '上海市浦东新区', '仓库主管', 12000.00, '启用', '常温综合仓', '2026-04-01 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `warehouse` VALUES (2, '华南周转仓', 'WH-HN-02', '广州市黄埔区', '一号仓管员', 8000.00, '启用', '快进快出周转仓', '2026-04-26 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `warehouse` VALUES (3, '备件中心仓', 'WH-BJ-03', '苏州市工业园区', '二号仓管员', 6500.00, '启用', '备品备件专用仓', '2026-06-10 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `warehouse` VALUES (4, '临期隔离仓', 'WH-LQ-04', '杭州市钱塘区', '仓库主管', 2400.00, '维护中', '异常品隔离区域', '2026-07-05 14:50:02', '2026-09-18 14:50:02');
INSERT INTO `warehouse` VALUES (5, '华北二号仓', 'HB2', '河北省石家庄', '张晓华', 12222.00, '维护中', '11', '2026-09-18 17:20:24', '2026-09-18 17:20:34');

SET FOREIGN_KEY_CHECKS = 1;
