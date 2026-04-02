/*
 Navicat Premium Data Transfer

 Source Server         : mysql8
 Source Server Type    : MySQL
 Source Server Version : 80012
 Source Host           : localhost:3306
 Source Schema         : db_study_system

 Target Server Type    : MySQL
 Target Server Version : 80012
 File Encoding         : 65001

 Date: 18/07/2025 17:28:18
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for banner
-- ----------------------------
DROP TABLE IF EXISTS `banner`;
CREATE TABLE `banner`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '轮播图编号',
  `img` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `url` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '链接地址',
  `index_radio` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否首页',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '轮播图' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of banner
-- ----------------------------
INSERT INTO `banner` VALUES (5, 'http://localhost:9090/api/file/download/06e603dfe8f74497b4c46ee43c5c65af.png', 'banner-4', '是');
INSERT INTO `banner` VALUES (6, 'http://localhost:9090/api/file/download/5b1f9ac32f9e488d9c59b77a97e9c6dd.png', 'banner-3', '是');
INSERT INTO `banner` VALUES (7, 'http://localhost:9090/api/file/download/a13e216172364b1084c8cca61fb0140e.png', 'banner-2', '否');
INSERT INTO `banner` VALUES (8, 'http://localhost:9090/api/file/download/58ba9c85d34748a58ecf41e8d006dcb6.png', 'banner-1', '是');

-- ----------------------------
-- Table structure for category
-- ----------------------------
DROP TABLE IF EXISTS `category`;
CREATE TABLE `category`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分类名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 13 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '视频分类' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of category
-- ----------------------------
INSERT INTO `category` VALUES (10, '计算机编程');
INSERT INTO `category` VALUES (12, '数学');
INSERT INTO `category` VALUES (11, '英语');

-- ----------------------------
-- Table structure for collect
-- ----------------------------
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户',
  `vedio_id` int(11) NULL DEFAULT NULL COMMENT '视频',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `unique_key`(`user_id`, `vedio_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '视频收藏' ROW_FORMAT = FIXED;

-- ----------------------------
-- Records of collect
-- ----------------------------
INSERT INTO `collect` VALUES (9, 1, 13, '2025-06-17 22:04:11', '2025-06-17 22:04:11');
INSERT INTO `collect` VALUES (10, 22, 12, '2025-06-17 22:05:57', '2025-06-17 22:05:57');

-- ----------------------------
-- Table structure for comments
-- ----------------------------
DROP TABLE IF EXISTS `comments`;
CREATE TABLE `comments`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '评论编号',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '评论内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '添加时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户',
  `vedio_id` int(11) NULL DEFAULT NULL COMMENT '视频编号',
  `pid` int(11) NULL DEFAULT NULL COMMENT '父评论ID',
  `puser_id` int(11) NULL DEFAULT NULL COMMENT '父级用户ID',
  `score` int(11) NULL DEFAULT NULL COMMENT '评论星级',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '视频评论' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comments
-- ----------------------------
INSERT INTO `comments` VALUES (3, '很好', '2025-06-17 23:38:25', '2025-06-17 23:38:25', 1, 13, NULL, NULL, 5);
INSERT INTO `comments` VALUES (4, '想学', '2025-06-17 23:38:54', '2025-06-17 23:38:54', 1, 9, NULL, NULL, 5);
INSERT INTO `comments` VALUES (5, '学好数学', '2025-06-17 23:39:29', '2025-06-17 23:39:29', 1, 12, NULL, NULL, 5);

-- ----------------------------
-- Table structure for dict
-- ----------------------------
DROP TABLE IF EXISTS `dict`;
CREATE TABLE `dict`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '编码',
  `value` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '内容',
  `type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '类型',
  `deleted` int(11) NULL DEFAULT 0 COMMENT '删除',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `c_d`(`code` ASC, `deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '数据字典' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of dict
-- ----------------------------
INSERT INTO `dict` VALUES (2, 'message', 'message', 'icon', 0);
INSERT INTO `dict` VALUES (3, 'menu', 'menu', 'icon', 0);
INSERT INTO `dict` VALUES (4, 'grid', 'grid', 'icon', 0);
INSERT INTO `dict` VALUES (5, 'house', 'house', 'icon', 0);
INSERT INTO `dict` VALUES (6, 'user', 'user', 'icon', 0);
INSERT INTO `dict` VALUES (7, 'file', 'files', 'icon', 0);
INSERT INTO `dict` VALUES (8, 'money', 'money', 'icon', 0);
INSERT INTO `dict` VALUES (9, 'school', 'school', 'icon', 0);
INSERT INTO `dict` VALUES (10, 'notebook', 'notebook', 'icon', 0);
INSERT INTO `dict` VALUES (11, 'coin', 'coin', 'icon', 0);
INSERT INTO `dict` VALUES (12, 'set-up', 'set-up', 'icon', 0);
INSERT INTO `dict` VALUES (13, 'postcard', 'postcard', 'icon', 0);
INSERT INTO `dict` VALUES (14, 'food', 'food', 'icon', 0);
INSERT INTO `dict` VALUES (15, 'position', 'position', 'icon', 0);
INSERT INTO `dict` VALUES (16, 'chat-line-round', 'chat-line-round', 'icon', 0);
INSERT INTO `dict` VALUES (17, 'chat-dot-round', 'chat-dot-round', 'icon', 0);
INSERT INTO `dict` VALUES (18, 'setting', 'setting', 'icon', 0);
INSERT INTO `dict` VALUES (19, 'comment', 'comment', 'icon', 0);

-- ----------------------------
-- Table structure for feedback
-- ----------------------------
DROP TABLE IF EXISTS `feedback`;
CREATE TABLE `feedback`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '反馈标题',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '反馈内容',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '反馈用户',
  `create_time` datetime NULL DEFAULT NULL COMMENT '反馈时间',
  `reply` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '平台回复',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户反馈' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of feedback
-- ----------------------------
INSERT INTO `feedback` VALUES (1, '测试反馈标题', '<p>测试反馈内容</p>', 22, '2025-01-23 10:51:16', '我们会继续改进的！');
INSERT INTO `feedback` VALUES (2, '更新太慢了', '<p>更新太慢了</p>', 22, '2025-01-23 10:51:16', NULL);
INSERT INTO `feedback` VALUES (3, '视频质量有待提高', '<p>视频质量有待提高</p>', 24, '2025-01-23 11:26:04', '谢谢你的建议！');

-- ----------------------------
-- Table structure for follow
-- ----------------------------
DROP TABLE IF EXISTS `follow`;
CREATE TABLE `follow`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '关注用户',
  `follow_id` int(11) NULL DEFAULT NULL COMMENT '被关注用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户关注' ROW_FORMAT = FIXED;

-- ----------------------------
-- Records of follow
-- ----------------------------
INSERT INTO `follow` VALUES (12, 22, 23);
INSERT INTO `follow` VALUES (13, 23, 22);
INSERT INTO `follow` VALUES (15, 24, 22);
INSERT INTO `follow` VALUES (16, 22, 1);

-- ----------------------------
-- Table structure for member
-- ----------------------------
DROP TABLE IF EXISTS `member`;
CREATE TABLE `member`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `username` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '姓名',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '所属用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of member
-- ----------------------------
INSERT INTO `member` VALUES (1, 'zhangsan', '张三', 22);
INSERT INTO `member` VALUES (2, 'lisi', '李四', 23);
INSERT INTO `member` VALUES (3, 'wangwu', 'wangwu', 24);

-- ----------------------------
-- Table structure for notice
-- ----------------------------
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '内容',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '创建人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '系统公告' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of notice
-- ----------------------------
INSERT INTO `notice` VALUES (8, '发布', '<p>欢迎使用！！！</p>', '2025-01-23 10:49:15', 1);
INSERT INTO `notice` VALUES (9, '在线学习 | 积累知识', '<p>打造专业学习网站</p>', '2025-06-18 21:57:32', 1);

-- ----------------------------
-- Table structure for sys_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_permission`;
CREATE TABLE `sys_permission`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '路径',
  `orders` int(11) NULL DEFAULT 1 COMMENT '顺序',
  `icon` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'grid' COMMENT '图标',
  `page` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '页面路径',
  `auth` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '权限',
  `pid` int(11) NULL DEFAULT NULL COMMENT '父级编号',
  `deleted` int(11) NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `type` int(11) NULL DEFAULT NULL COMMENT '类型',
  `hide` tinyint(1) NULL DEFAULT 0 COMMENT '是否隐藏',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `a_d_index`(`auth` ASC, `deleted` ASC) USING BTREE,
  UNIQUE INDEX `p_p_d_index`(`path` ASC, `page` ASC, `deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 601 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '权限菜单' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_permission
-- ----------------------------
INSERT INTO `sys_permission` VALUES (1, '系统管理', '', 2, 'menu', NULL, NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 1, 0);
INSERT INTO `sys_permission` VALUES (3, '用户管理', 'user', 1, 'user', 'User', 'user.list', 1, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (4, '用户新增', '', 1, NULL, '', 'user.add', 3, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (8, '用户编辑', '', 1, NULL, NULL, 'user.edit', 3, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (9, '用户删除', NULL, 1, NULL, NULL, 'user.delete', 3, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (10, '角色管理', 'role', 1, 'grid', 'Role', 'role.list', 1, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (11, '权限管理', 'permission', 1, 'position', 'Permission', 'permission.list', 1, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (12, '首页', 'home', 1, 'house', 'Home', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (13, '数据字典管理', 'dict', 1, 'grid', 'Dict', 'dict.list', 1, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (14, '批量删除', NULL, 1, '', NULL, 'user.deleteBatch', 3, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (15, '用户导入', NULL, 1, NULL, NULL, 'user.import', 3, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (16, '用户导出', NULL, 1, NULL, NULL, 'user.export', 3, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (21, '角色新增', NULL, 1, NULL, '', 'role.add', 10, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (22, '角色编辑', NULL, 1, NULL, NULL, 'role.edit', 10, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (23, '角色删除', NULL, 1, NULL, NULL, 'role.delete', 10, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (25, '批量删除', NULL, 1, NULL, NULL, 'role.deleteBatch', 10, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (26, '角色导入', NULL, 1, NULL, NULL, 'role.import', 10, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (27, '角色导出', NULL, 1, NULL, NULL, 'role.export', 10, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (30, '权限新增', NULL, 1, NULL, '', 'permission.add', 11, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (31, '权限编辑', NULL, 1, NULL, NULL, 'permission.edit', 11, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (32, '权限删除', NULL, 1, NULL, NULL, 'permission.delete', 11, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (34, '权限导入', NULL, 1, NULL, NULL, 'permission.import', 11, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (35, '权限导出', NULL, 1, NULL, NULL, 'permission.export', 11, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (37, '数据字典新增', NULL, 1, NULL, '', 'dict.add', 13, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (38, '数据字典编辑', NULL, 1, NULL, NULL, 'dict.edit', 13, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (39, '数据字典删除', NULL, 1, NULL, NULL, 'dict.delete', 13, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (40, '批量删除', NULL, 1, NULL, NULL, 'dict.deleteBatch', 13, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (41, '数据字典导入', NULL, 1, NULL, NULL, 'dict.import', 13, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (42, '数据字典导出', NULL, 1, NULL, NULL, 'dict.export', 13, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (186, '数据图表', 'dashboard', 1, 'grid', 'Dashboard', NULL, NULL, 186, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (505, '公告管理', 'notice', 1, 'comment', 'Notice', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (506, '公告查询', NULL, 1, 'grid', NULL, 'notice.list', 505, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (507, '公告新增', NULL, 1, 'grid', NULL, 'notice.add', 505, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (508, '公告导入', NULL, 1, 'grid', NULL, 'notice.import', 505, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (509, '公告导出', NULL, 1, 'grid', NULL, 'notice.export', 505, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (510, '批量删除', NULL, 1, 'grid', NULL, 'notice.deleteBatch', 505, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (511, '公告编辑', NULL, 1, 'grid', NULL, 'notice.edit', 505, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (512, '公告删除', NULL, 1, 'grid', NULL, 'notice.delete', 505, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (521, '用户管理', 'member', 1, 'grid', 'Member', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (522, '用户查询', NULL, 1, 'grid', NULL, 'member.list', 521, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (523, '用户新增', NULL, 1, 'grid', NULL, 'member.add', 521, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (524, '用户导入', NULL, 1, 'grid', NULL, 'member.import', 521, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (525, '用户导出', NULL, 1, 'grid', NULL, 'member.export', 521, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (526, '批量删除', NULL, 1, 'grid', NULL, 'member.deleteBatch', 521, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (527, '用户编辑', NULL, 1, 'grid', NULL, 'member.edit', 521, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (528, '用户删除', NULL, 1, 'grid', NULL, 'member.delete', 521, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (529, '视频分类管理', 'category', 1, 'grid', 'Category', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (530, '视频分类查询', NULL, 1, 'grid', NULL, 'category.list', 529, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (531, '视频分类新增', NULL, 1, 'grid', NULL, 'category.add', 529, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (532, '视频分类导入', NULL, 1, 'grid', NULL, 'category.import', 529, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (533, '视频分类导出', NULL, 1, 'grid', NULL, 'category.export', 529, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (534, '批量删除', NULL, 1, 'grid', NULL, 'category.deleteBatch', 529, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (535, '视频分类编辑', NULL, 1, 'grid', NULL, 'category.edit', 529, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (536, '视频分类删除', NULL, 1, 'grid', NULL, 'category.delete', 529, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (537, '视频管理', 'vedio', 1, 'grid', 'Vedio', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (538, '视频查询', NULL, 1, 'grid', NULL, 'vedio.list', 537, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (539, '视频新增', NULL, 1, 'grid', NULL, 'vedio.add', 537, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (540, '视频导入', NULL, 1, 'grid', NULL, 'vedio.import', 537, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (541, '视频导出', NULL, 1, 'grid', NULL, 'vedio.export', 537, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (542, '批量删除', NULL, 1, 'grid', NULL, 'vedio.deleteBatch', 537, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (543, '视频编辑', NULL, 1, 'grid', NULL, 'vedio.edit', 537, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (544, '视频删除', NULL, 1, 'grid', NULL, 'vedio.delete', 537, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (545, '用户反馈管理', 'feedback', 1, 'grid', 'Feedback', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (546, '用户反馈查询', NULL, 1, 'grid', NULL, 'feedback.list', 545, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (547, '用户反馈新增', NULL, 1, 'grid', NULL, 'feedback.add', 545, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (548, '用户反馈导入', NULL, 1, 'grid', NULL, 'feedback.import', 545, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (549, '用户反馈导出', NULL, 1, 'grid', NULL, 'feedback.export', 545, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (550, '批量删除', NULL, 1, 'grid', NULL, 'feedback.deleteBatch', 545, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (551, '用户反馈编辑', NULL, 1, 'grid', NULL, 'feedback.edit', 545, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (552, '用户反馈删除', NULL, 1, 'grid', NULL, 'feedback.delete', 545, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (553, '视频评论管理', 'comments', 1, 'grid', 'Comments', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (554, '视频评论查询', NULL, 1, 'grid', NULL, 'comments.list', 553, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (555, '视频评论新增', NULL, 1, 'grid', NULL, 'comments.add', 553, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (556, '视频评论导入', NULL, 1, 'grid', NULL, 'comments.import', 553, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (557, '视频评论导出', NULL, 1, 'grid', NULL, 'comments.export', 553, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (558, '批量删除', NULL, 1, 'grid', NULL, 'comments.deleteBatch', 553, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (559, '视频评论编辑', NULL, 1, 'grid', NULL, 'comments.edit', 553, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (560, '视频评论删除', NULL, 1, 'grid', NULL, 'comments.delete', 553, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (561, '视频收藏管理', 'collect', 1, 'grid', 'Collect', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (562, '视频收藏查询', NULL, 1, 'grid', NULL, 'collect.list', 561, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (563, '视频收藏新增', NULL, 1, 'grid', NULL, 'collect.add', 561, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (564, '视频收藏导入', NULL, 1, 'grid', NULL, 'collect.import', 561, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (565, '视频收藏导出', NULL, 1, 'grid', NULL, 'collect.export', 561, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (566, '批量删除', NULL, 1, 'grid', NULL, 'collect.deleteBatch', 561, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (567, '视频收藏编辑', NULL, 1, 'grid', NULL, 'collect.edit', 561, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (568, '视频收藏删除', NULL, 1, 'grid', NULL, 'collect.delete', 561, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (569, '标签管理', 'tags', 1, 'grid', 'Tags', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (570, '标签查询', NULL, 1, 'grid', NULL, 'tags.list', 569, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (571, '标签新增', NULL, 1, 'grid', NULL, 'tags.add', 569, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (572, '标签导入', NULL, 1, 'grid', NULL, 'tags.import', 569, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (573, '标签导出', NULL, 1, 'grid', NULL, 'tags.export', 569, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (574, '批量删除', NULL, 1, 'grid', NULL, 'tags.deleteBatch', 569, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (575, '标签编辑', NULL, 1, 'grid', NULL, 'tags.edit', 569, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (576, '标签删除', NULL, 1, 'grid', NULL, 'tags.delete', 569, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (577, '视频标签关联管理', 'vediotags', 1, 'grid', 'Vediotags', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (578, '视频标签关联查询', NULL, 1, 'grid', NULL, 'vediotags.list', 577, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (579, '视频标签关联新增', NULL, 1, 'grid', NULL, 'vediotags.add', 577, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (580, '视频标签关联导入', NULL, 1, 'grid', NULL, 'vediotags.import', 577, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (581, '视频标签关联导出', NULL, 1, 'grid', NULL, 'vediotags.export', 577, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (582, '批量删除', NULL, 1, 'grid', NULL, 'vediotags.deleteBatch', 577, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (583, '视频标签关联编辑', NULL, 1, 'grid', NULL, 'vediotags.edit', 577, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (584, '视频标签关联删除', NULL, 1, 'grid', NULL, 'vediotags.delete', 577, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (585, '用户关注管理', 'follow', 1, 'grid', 'Follow', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (586, '用户关注查询', NULL, 1, 'grid', NULL, 'follow.list', 585, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (587, '用户关注新增', NULL, 1, 'grid', NULL, 'follow.add', 585, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (588, '用户关注导入', NULL, 1, 'grid', NULL, 'follow.import', 585, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (589, '用户关注导出', NULL, 1, 'grid', NULL, 'follow.export', 585, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (590, '批量删除', NULL, 1, 'grid', NULL, 'follow.deleteBatch', 585, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (591, '用户关注编辑', NULL, 1, 'grid', NULL, 'follow.edit', 585, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (592, '用户关注删除', NULL, 1, 'grid', NULL, 'follow.delete', 585, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (593, '轮播图管理', 'banner', 1, 'grid', 'Banner', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);
INSERT INTO `sys_permission` VALUES (594, '轮播图查询', NULL, 1, 'grid', NULL, 'banner.list', 593, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (595, '轮播图新增', NULL, 1, 'grid', NULL, 'banner.add', 593, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (596, '轮播图导入', NULL, 1, 'grid', NULL, 'banner.import', 593, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (597, '轮播图导出', NULL, 1, 'grid', NULL, 'banner.export', 593, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (598, '批量删除', NULL, 1, 'grid', NULL, 'banner.deleteBatch', 593, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (599, '轮播图编辑', NULL, 1, 'grid', NULL, 'banner.edit', 593, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (600, '轮播图删除', NULL, 1, 'grid', NULL, 'banner.delete', 593, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 3, 0);
INSERT INTO `sys_permission` VALUES (601, '数据统计', 'statistics', 1, 'grid', 'Statistics', NULL, NULL, 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15', 2, 0);

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '名称',
  `flag` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '唯一标识',
  `deleted` int(11) NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `flag_deleted_idnex`(`flag` ASC, `deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '管理员', 'ADMIN', 0, '2025-01-23 10:49:15', '2023-01-16 19:49:55');
INSERT INTO `sys_role` VALUES (4, '用户', 'member', 0, '2025-01-23 10:49:15', '2025-01-23 10:49:15');

-- ----------------------------
-- Table structure for sys_role_permission
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_permission`;
CREATE TABLE `sys_role_permission`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `role_id` int(11) NOT NULL COMMENT '角色',
  `permission_id` int(11) NOT NULL COMMENT '权限',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `role_id`(`role_id` ASC, `permission_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5883 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '角色权限' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_role_permission
-- ----------------------------
INSERT INTO `sys_role_permission` VALUES (5856, 1, 1);
INSERT INTO `sys_role_permission` VALUES (5857, 1, 3);
INSERT INTO `sys_role_permission` VALUES (5858, 1, 4);
INSERT INTO `sys_role_permission` VALUES (5859, 1, 8);
INSERT INTO `sys_role_permission` VALUES (5860, 1, 9);
INSERT INTO `sys_role_permission` VALUES (5864, 1, 10);
INSERT INTO `sys_role_permission` VALUES (5871, 1, 11);
INSERT INTO `sys_role_permission` VALUES (5782, 1, 12);
INSERT INTO `sys_role_permission` VALUES (5877, 1, 13);
INSERT INTO `sys_role_permission` VALUES (5861, 1, 14);
INSERT INTO `sys_role_permission` VALUES (5862, 1, 15);
INSERT INTO `sys_role_permission` VALUES (5863, 1, 16);
INSERT INTO `sys_role_permission` VALUES (5865, 1, 21);
INSERT INTO `sys_role_permission` VALUES (5866, 1, 22);
INSERT INTO `sys_role_permission` VALUES (5867, 1, 23);
INSERT INTO `sys_role_permission` VALUES (5868, 1, 25);
INSERT INTO `sys_role_permission` VALUES (5869, 1, 26);
INSERT INTO `sys_role_permission` VALUES (5870, 1, 27);
INSERT INTO `sys_role_permission` VALUES (5872, 1, 30);
INSERT INTO `sys_role_permission` VALUES (5873, 1, 31);
INSERT INTO `sys_role_permission` VALUES (5874, 1, 32);
INSERT INTO `sys_role_permission` VALUES (5875, 1, 34);
INSERT INTO `sys_role_permission` VALUES (5876, 1, 35);
INSERT INTO `sys_role_permission` VALUES (5878, 1, 37);
INSERT INTO `sys_role_permission` VALUES (5879, 1, 38);
INSERT INTO `sys_role_permission` VALUES (5880, 1, 39);
INSERT INTO `sys_role_permission` VALUES (5881, 1, 40);
INSERT INTO `sys_role_permission` VALUES (5882, 1, 41);
INSERT INTO `sys_role_permission` VALUES (5883, 1, 42);
INSERT INTO `sys_role_permission` VALUES (5783, 1, 505);
INSERT INTO `sys_role_permission` VALUES (5784, 1, 506);
INSERT INTO `sys_role_permission` VALUES (5785, 1, 507);
INSERT INTO `sys_role_permission` VALUES (5786, 1, 508);
INSERT INTO `sys_role_permission` VALUES (5787, 1, 509);
INSERT INTO `sys_role_permission` VALUES (5788, 1, 510);
INSERT INTO `sys_role_permission` VALUES (5789, 1, 511);
INSERT INTO `sys_role_permission` VALUES (5790, 1, 512);
INSERT INTO `sys_role_permission` VALUES (5791, 1, 521);
INSERT INTO `sys_role_permission` VALUES (5792, 1, 522);
INSERT INTO `sys_role_permission` VALUES (5793, 1, 523);
INSERT INTO `sys_role_permission` VALUES (5794, 1, 524);
INSERT INTO `sys_role_permission` VALUES (5795, 1, 525);
INSERT INTO `sys_role_permission` VALUES (5796, 1, 526);
INSERT INTO `sys_role_permission` VALUES (5797, 1, 527);
INSERT INTO `sys_role_permission` VALUES (5798, 1, 528);
INSERT INTO `sys_role_permission` VALUES (5799, 1, 529);
INSERT INTO `sys_role_permission` VALUES (5800, 1, 530);
INSERT INTO `sys_role_permission` VALUES (5801, 1, 531);
INSERT INTO `sys_role_permission` VALUES (5802, 1, 532);
INSERT INTO `sys_role_permission` VALUES (5803, 1, 533);
INSERT INTO `sys_role_permission` VALUES (5804, 1, 534);
INSERT INTO `sys_role_permission` VALUES (5805, 1, 535);
INSERT INTO `sys_role_permission` VALUES (5806, 1, 536);
INSERT INTO `sys_role_permission` VALUES (5807, 1, 537);
INSERT INTO `sys_role_permission` VALUES (5808, 1, 538);
INSERT INTO `sys_role_permission` VALUES (5809, 1, 539);
INSERT INTO `sys_role_permission` VALUES (5810, 1, 540);
INSERT INTO `sys_role_permission` VALUES (5811, 1, 541);
INSERT INTO `sys_role_permission` VALUES (5812, 1, 542);
INSERT INTO `sys_role_permission` VALUES (5813, 1, 543);
INSERT INTO `sys_role_permission` VALUES (5814, 1, 544);
INSERT INTO `sys_role_permission` VALUES (5815, 1, 545);
INSERT INTO `sys_role_permission` VALUES (5816, 1, 546);
INSERT INTO `sys_role_permission` VALUES (5817, 1, 547);
INSERT INTO `sys_role_permission` VALUES (5818, 1, 548);
INSERT INTO `sys_role_permission` VALUES (5819, 1, 549);
INSERT INTO `sys_role_permission` VALUES (5820, 1, 550);
INSERT INTO `sys_role_permission` VALUES (5821, 1, 551);
INSERT INTO `sys_role_permission` VALUES (5822, 1, 552);
INSERT INTO `sys_role_permission` VALUES (5823, 1, 553);
INSERT INTO `sys_role_permission` VALUES (5824, 1, 554);
INSERT INTO `sys_role_permission` VALUES (5825, 1, 555);
INSERT INTO `sys_role_permission` VALUES (5826, 1, 556);
INSERT INTO `sys_role_permission` VALUES (5827, 1, 557);
INSERT INTO `sys_role_permission` VALUES (5828, 1, 558);
INSERT INTO `sys_role_permission` VALUES (5829, 1, 559);
INSERT INTO `sys_role_permission` VALUES (5830, 1, 560);
INSERT INTO `sys_role_permission` VALUES (5831, 1, 561);
INSERT INTO `sys_role_permission` VALUES (5832, 1, 562);
INSERT INTO `sys_role_permission` VALUES (5833, 1, 563);
INSERT INTO `sys_role_permission` VALUES (5834, 1, 564);
INSERT INTO `sys_role_permission` VALUES (5835, 1, 565);
INSERT INTO `sys_role_permission` VALUES (5836, 1, 566);
INSERT INTO `sys_role_permission` VALUES (5837, 1, 567);
INSERT INTO `sys_role_permission` VALUES (5838, 1, 568);
INSERT INTO `sys_role_permission` VALUES (5839, 1, 569);
INSERT INTO `sys_role_permission` VALUES (5840, 1, 570);
INSERT INTO `sys_role_permission` VALUES (5841, 1, 571);
INSERT INTO `sys_role_permission` VALUES (5842, 1, 572);
INSERT INTO `sys_role_permission` VALUES (5843, 1, 573);
INSERT INTO `sys_role_permission` VALUES (5844, 1, 574);
INSERT INTO `sys_role_permission` VALUES (5845, 1, 575);
INSERT INTO `sys_role_permission` VALUES (5846, 1, 576);
INSERT INTO `sys_role_permission` VALUES (5847, 1, 593);
INSERT INTO `sys_role_permission` VALUES (5848, 1, 594);
INSERT INTO `sys_role_permission` VALUES (5849, 1, 595);
INSERT INTO `sys_role_permission` VALUES (5850, 1, 596);
INSERT INTO `sys_role_permission` VALUES (5851, 1, 597);
INSERT INTO `sys_role_permission` VALUES (5852, 1, 598);
INSERT INTO `sys_role_permission` VALUES (5853, 1, 599);
INSERT INTO `sys_role_permission` VALUES (5854, 1, 600);
INSERT INTO `sys_role_permission` VALUES (5855, 1, 601);
INSERT INTO `sys_role_permission` VALUES (4644, 3, 12);
INSERT INTO `sys_role_permission` VALUES (4645, 3, 490);
INSERT INTO `sys_role_permission` VALUES (4646, 3, 491);
INSERT INTO `sys_role_permission` VALUES (4647, 3, 494);
INSERT INTO `sys_role_permission` VALUES (4648, 3, 495);
INSERT INTO `sys_role_permission` VALUES (4649, 3, 496);
INSERT INTO `sys_role_permission` VALUES (5663, 4, 12);
INSERT INTO `sys_role_permission` VALUES (5661, 4, 537);
INSERT INTO `sys_role_permission` VALUES (5664, 4, 538);
INSERT INTO `sys_role_permission` VALUES (5665, 4, 539);
INSERT INTO `sys_role_permission` VALUES (5666, 4, 543);
INSERT INTO `sys_role_permission` VALUES (5667, 4, 544);
INSERT INTO `sys_role_permission` VALUES (5662, 4, 545);
INSERT INTO `sys_role_permission` VALUES (5668, 4, 546);
INSERT INTO `sys_role_permission` VALUES (5669, 4, 547);
INSERT INTO `sys_role_permission` VALUES (5670, 4, 551);
INSERT INTO `sys_role_permission` VALUES (5671, 4, 552);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户名',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '昵称',
  `email` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '邮箱',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '地址',
  `uid` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '用户唯一id',
  `deleted` int(11) NOT NULL DEFAULT 0 COMMENT '逻辑删除',
  `create_time` datetime NULL DEFAULT NULL COMMENT '添加时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '修改时间',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '头像',
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '角色',
  `score` int(11) NULL DEFAULT 0 COMMENT '积分',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uid_index`(`uid` ASC) USING BTREE,
  UNIQUE INDEX `username_index`(`username` ASC, `deleted` ASC) USING BTREE,
  UNIQUE INDEX `email_index`(`email` ASC, `deleted` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '用户' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'admin', '$2a$10$sz5GIsQI162NS90.iuF6KuqUq6VeUb4uXztDDMDlry44Hazid/lhm', '菜牙', 'admin@qq.com', '广州南沙区', '4918ea50c06a458f94878abe741b4f51', 0, '2025-01-23 10:49:15', '2022-12-09 20:08:17', 'http://localhost:9090/api/file/download/502c34f80e1e41f09e4ed72cd48e6f9a.jpg', 'ADMIN', 0);
INSERT INTO `sys_user` VALUES (22, 'zhangsan', '$2a$10$1d4bkNaN59rm9XNUWtoovO2emcfGurjyXGW7l9zL5azmCshhDbAde', '张三', 'zhangsan@qq.com', NULL, '940d5c35a82f449bb928edbf18863b0c', 0, '2025-01-23 10:49:15', '2024-04-01 07:44:18', 'http://localhost:9090/api/file/download/1a87947278784f11a79f4f6083076855.jpg', 'member', 0);
INSERT INTO `sys_user` VALUES (23, 'lisi', '$2a$10$2ssHhpaPoSfc7TUzj6Ckl.DIiuJAY2HKm0kNHIhg9vl/VrrwK1.9C', '李四', 'lisi@qq.com', NULL, 'a401231ecb144c9786ceed46a42dad68', 0, '2025-01-23 10:49:15', '2024-04-01 08:10:15', 'http://localhost:9090/api/file/download/df9b39bc689346c3863863b08518b838.jpg', 'member', 0);
INSERT INTO `sys_user` VALUES (24, 'wangwu', '$2a$10$NUYbfig4rFZHc4csyezgHeLA6ZxGtZnw1VRD8lUrCI6AmSYFkj0RW', 'wangwu', 'wangwu@qq.com', '1', 'adc332331f764ac3be41fecb654f1b2d', 0, '2025-01-23 11:18:32', '2025-01-23 11:18:32', 'http://localhost:9090/api/file/download/d928b32119044e6b80345f6ccf062fcc.jpg', 'member', 0);

-- ----------------------------
-- Table structure for tags
-- ----------------------------
DROP TABLE IF EXISTS `tags`;
CREATE TABLE `tags`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标签名称',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '标签' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of tags
-- ----------------------------
INSERT INTO `tags` VALUES (8, '推荐');
INSERT INTO `tags` VALUES (9, '热门');
INSERT INTO `tags` VALUES (10, '好评');
INSERT INTO `tags` VALUES (11, '优良');

-- ----------------------------
-- Table structure for vedio
-- ----------------------------
DROP TABLE IF EXISTS `vedio`;
CREATE TABLE `vedio`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `category_id` int(11) NULL DEFAULT NULL COMMENT '视频分类',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '视频名称',
  `img` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '视频封面',
  `content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '视频简介',
  `vedio` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '视频文件',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '上传用户',
  `create_time` datetime NULL DEFAULT NULL COMMENT '上传时间',
  `state_radio` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '审核中' COMMENT '状态,审核中|审核通过|审核失败',
  `reason` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '失败原因',
  `views` int(11) NULL DEFAULT NULL COMMENT '访问量',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 14 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '视频' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of vedio
-- ----------------------------
INSERT INTO `vedio` VALUES (12, 12, '高等数学入门', 'http://localhost:9090/api/file/download/69d5865d591c47edbe4962cde95427dc.jpg', '<p>值得一学</p>', 'http://localhost:9090/api/file/download/8126079bb67849f7909d1df64a4369b5.mp4', 1, '2025-06-17 22:01:55', '审核通过', NULL, 5);
INSERT INTO `vedio` VALUES (13, 11, '英语入门', 'http://localhost:9090/api/file/download/a25ef0b3a2e74d238b67e4bc3e5f10f9.jpg', '<p>学习英语</p>', 'http://localhost:9090/api/file/download/8710c07b5cb64f01a6bd31d830a7661b.mp4', 1, '2025-06-17 22:02:21', '审核通过', NULL, 15);
INSERT INTO `vedio` VALUES (9, 10, 'Java', 'http://localhost:9090/api/file/download/37f46319b081419c92d785a5bd230828.jpg', '', 'http://localhost:9090/api/file/download/f56f787656ea4277b27e92bc9f1bddd1.mp4', 1, '2025-06-17 21:52:27', '审核通过', NULL, 3);
INSERT INTO `vedio` VALUES (10, 10, 'Mysql入门', 'http://localhost:9090/api/file/download/534e9bb5477f4650a3265886cf46dfb2.jpg', '<p>学习Mysql必备</p>', 'http://localhost:9090/api/file/download/62699b86fc0045ecb8fe5d105b52dece.mp4', 1, '2025-06-17 22:00:38', '审核通过', NULL, NULL);
INSERT INTO `vedio` VALUES (11, 10, 'Vue3入门', 'http://localhost:9090/api/file/download/d070e6b1cff14c388f94b80ccba0fcd6.jpg', '<p>学习前端必备</p>', 'http://localhost:9090/api/file/download/7cf7fee9218f49239ccaf735432f267c.mp4', 1, '2025-06-17 22:01:14', '审核通过', NULL, NULL);

-- ----------------------------
-- Table structure for vediotags
-- ----------------------------
DROP TABLE IF EXISTS `vediotags`;
CREATE TABLE `vediotags`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `vedio_id` int(11) NULL DEFAULT NULL COMMENT '视频',
  `tags_id` int(11) NULL DEFAULT NULL COMMENT '标签',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 45 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '视频标签关联' ROW_FORMAT = FIXED;

-- ----------------------------
-- Records of vediotags
-- ----------------------------
INSERT INTO `vediotags` VALUES (39, 4, 6);
INSERT INTO `vediotags` VALUES (38, 4, 3);
INSERT INTO `vediotags` VALUES (33, 3, 1);
INSERT INTO `vediotags` VALUES (32, 3, 2);
INSERT INTO `vediotags` VALUES (31, 3, 5);
INSERT INTO `vediotags` VALUES (24, 2, 7);
INSERT INTO `vediotags` VALUES (26, 1, 6);
INSERT INTO `vediotags` VALUES (25, 1, 5);
INSERT INTO `vediotags` VALUES (44, 6, 3);

-- ----------------------------
-- Table structure for video_progress
-- ----------------------------
DROP TABLE IF EXISTS `video_progress`;
CREATE TABLE `video_progress`  (
  `record_id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `video_id` bigint(20) NOT NULL,
  `progress` int(11) NOT NULL,
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`record_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '学习时长记录表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of video_progress
-- ----------------------------
INSERT INTO `video_progress` VALUES (8, 1, 9, 16, '2025-06-17 21:54:46');
INSERT INTO `video_progress` VALUES (9, 1, 13, 47, '2025-06-17 22:04:09');
INSERT INTO `video_progress` VALUES (10, 22, 12, 33, '2025-06-17 22:05:09');
INSERT INTO `video_progress` VALUES (11, 22, 12, 33, '2025-06-17 22:05:09');
INSERT INTO `video_progress` VALUES (12, 1, 12, 4, '2025-06-17 23:39:04');

SET FOREIGN_KEY_CHECKS = 1;
