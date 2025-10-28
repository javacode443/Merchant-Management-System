-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: cl1931692
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `cl1931692`
--

/*!40000 DROP DATABASE IF EXISTS `cl1931692`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cl1931692` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `cl1931692`;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'swiper1','file/swiperPicture1.jpg'),(2,'swiper2','file/swiperPicture2.jpg'),(3,'swiper3','file/1706882520100.png');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `menu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `menujson` longtext COMMENT '菜单',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='菜单';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (1,'2024-02-02 13:43:37','[{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"删除\",\"修改\"],\"menu\":\"年审提醒\",\"menuJump\":\"列表\",\"tableName\":\"nianshentixing\"},{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"查看\",\"修改\",\"删除\",\"审批\"],\"menu\":\"许可证申请\",\"menuJump\":\"列表\",\"tableName\":\"xukezhengshenqing\"},{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"删除\",\"提醒\",\"修改\"],\"menu\":\"许可证审批\",\"menuJump\":\"列表\",\"tableName\":\"xukezhengshenpi\"}],\"fontClass\":\"icon-common2\",\"menu\":\"许可证申请管理\",\"unicode\":\"&#xeda4;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-link\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"注册表\",\"menuJump\":\"列表\",\"tableName\":\"zhucebiao\"}],\"fontClass\":\"icon-common34\",\"menu\":\"注册表管理\",\"unicode\":\"&#xee85;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-pic\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"轮播图\",\"menuJump\":\"列表\",\"tableName\":\"config\"}],\"fontClass\":\"icon-common8\",\"menu\":\"轮播图管理\",\"unicode\":\"&#xedb6;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-newshot\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"年检通道\",\"menuJump\":\"列表\",\"tableName\":\"nianjiantongdao\"}],\"fontClass\":\"icon-common26\",\"menu\":\"年检通道管理\",\"unicode\":\"&#xee2b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\"}],\"fontClass\":\"icon-common45\",\"menu\":\"公告信息管理\",\"unicode\":\"&#xef3b;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-rank\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\"],\"menu\":\"网站介绍\",\"menuJump\":\"列表\",\"tableName\":\"systemintro\"}],\"fontClass\":\"icon-common21\",\"menu\":\"网站介绍管理\",\"unicode\":\"&#xee03;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审核\"],\"menu\":\"商家\",\"menuJump\":\"列表\",\"tableName\":\"shangjia\"}],\"fontClass\":\"icon-user8\",\"menu\":\"商家管理\",\"unicode\":\"&#xef9e;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\"],\"menu\":\"网站介绍\",\"menuJump\":\"列表\",\"tableName\":\"systemintro\"}],\"menu\":\"网站介绍管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common9\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xedc9;\"}],\"fontClass\":\"icon-common9\",\"menu\":\"公告信息管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common22\",\"menu\":\"注册表\",\"menuJump\":\"列表\",\"tableName\":\"zhucebiao\",\"unicode\":\"&#xee04;\"}],\"fontClass\":\"icon-common22\",\"menu\":\"注册表管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common24\",\"menu\":\"年检通道\",\"menuJump\":\"列表\",\"tableName\":\"nianjiantongdao\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"年检通道管理\",\"unicode\":\"&#xee07;\"}],\"hasBackLogin\":\"是\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"否\",\"hasFrontRegister\":\"否\",\"roleName\":\"管理员\",\"tableName\":\"users\"},{\"backMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-medal\",\"buttons\":[\"查看\"],\"menu\":\"我的收藏\",\"menuJump\":\"1\",\"tableName\":\"storeup\"}],\"fontClass\":\"icon-common17\",\"menu\":\"我的收藏管理\",\"unicode\":\"&#xedfe;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-discover\",\"buttons\":[\"新增\",\"查看\",\"修改\",\"删除\",\"审批\"],\"menu\":\"许可证申请\",\"menuJump\":\"列表\",\"tableName\":\"xukezhengshenqing\"},{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\",\"删除\",\"提醒\"],\"menu\":\"许可证审批\",\"menuJump\":\"列表\",\"tableName\":\"xukezhengshenpi\"},{\"appFrontIcon\":\"cuIcon-attentionfavor\",\"buttons\":[\"查看\",\"删除\"],\"menu\":\"年审提醒\",\"menuJump\":\"列表\",\"tableName\":\"nianshentixing\"}],\"fontClass\":\"icon-common2\",\"menu\":\"许可证申请管理\",\"unicode\":\"&#xeda4;\"}],\"frontMenu\":[{\"child\":[{\"appFrontIcon\":\"cuIcon-taxi\",\"buttons\":[\"查看\"],\"menu\":\"网站介绍\",\"menuJump\":\"列表\",\"tableName\":\"systemintro\"}],\"menu\":\"网站介绍管理\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-addressbook\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common9\",\"menu\":\"公告信息\",\"menuJump\":\"列表\",\"tableName\":\"news\",\"unicode\":\"&#xedc9;\"}],\"fontClass\":\"icon-common9\",\"menu\":\"公告信息管理\",\"unicode\":\"&#xedc9;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-goodsnew\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common22\",\"menu\":\"注册表\",\"menuJump\":\"列表\",\"tableName\":\"zhucebiao\",\"unicode\":\"&#xee04;\"}],\"fontClass\":\"icon-common22\",\"menu\":\"注册表管理\",\"unicode\":\"&#xee04;\"},{\"child\":[{\"appFrontIcon\":\"cuIcon-list\",\"buttons\":[\"查看\"],\"fontClass\":\"icon-common24\",\"menu\":\"年检通道\",\"menuJump\":\"列表\",\"tableName\":\"nianjiantongdao\",\"unicode\":\"&#xee07;\"}],\"fontClass\":\"icon-common24\",\"menu\":\"年检通道管理\",\"unicode\":\"&#xee07;\"}],\"hasBackLogin\":\"否\",\"hasBackRegister\":\"否\",\"hasFrontLogin\":\"是\",\"hasFrontRegister\":\"是\",\"roleName\":\"商家\",\"tableName\":\"shangjia\"}]');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `introduction` longtext COMMENT '简介',
  `picture` longtext NOT NULL COMMENT '图片',
  `content` longtext NOT NULL COMMENT '内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882579851 DEFAULT CHARSET=utf8 COMMENT='公告信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news`
--

LOCK TABLES `news` WRITE;
/*!40000 ALTER TABLE `news` DISABLE KEYS */;
INSERT INTO `news` VALUES (31,'2024-02-02 13:43:37','青花瓷','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起','file/newsPicture1.jpg','素胚勾勒出青花笔锋浓转淡，瓶身描绘的牡丹一如你初妆，冉冉檀香透过窗心事我了然，宣上走笔至此搁一半，釉色渲染仕女图韵味被私藏，而你嫣然的一笑如含苞待放，你的美缕飘散，去到我去不了的地方，天青色等烟雨 而我在等你，炊烟袅袅升起， 隔江千万里，在瓶底书前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起， 晕开了局，如传世的青花瓷自顾自美丽，你眼带笑意，色白花青的锦鲤跃然于碗底，临摹宋体落款时却惦记着你，你隐藏在窑烧里千年的秘密，极细腻犹如绣花针落地，帘外芭蕉惹骤雨门环惹铜绿，而我路过那江南小镇惹了你，在泼墨山水画里，你从墨色深处被隐去，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天色等烟雨 ，而我在等你，月色被打捞起， 晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意，天青色等烟雨 ，而我在等你，炊烟袅袅升起 ，隔江千万里，在瓶底书汉隶仿前朝的飘逸，就当我为遇见你伏笔，天青色等烟雨， 而我在等你，月色被打捞起 ，晕开了结局，如传世的青花瓷自顾自美丽，你眼带笑意。'),(32,'2024-02-02 13:43:37','理想三旬','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在','file/newsPicture2.jpg','雨后有车驶来，驶过暮色苍白，旧铁皮往南开，恋人已不在，收听浓烟下的，诗歌电台，不动情的咳嗽，至少看起来，归途也还可爱，琴弦少了姿态，再不见那夜里，听歌的小孩，时光匆匆独白，将颠沛磨成卡带，已枯倦的情怀，踏碎成年代，就老去吧，孤独别醒来，你渴望的离开，只是无处停摆，就歌唱吧，眼睛眯起来，而热泪的崩坏，只是没抵达的存在，青春又醉倒在，籍籍无名的怀，靠嬉笑来虚度，聚散得慷慨，辗转却去不到，对的站台，如果漂泊是成长，必经的路牌，你迷醒岁月中，那贫瘠的未来，像遗憾季节里，未结果的爱，弄脏了每一页诗，吻最疼痛的告白，而风声吹到这，已不需要释怀，就老去吧，孤独别醒来，渴望的离开只是无处停摆就歌唱吧，眼睛眯起来而热泪的崩坏，只是没抵达的存在，就甜蜜地忍耐，繁星润湿窗台，光影跳动着像在，困倦里说爱，再无谓的感慨，以为明白，梦倒塌的地方，今已爬满青苔。'),(33,'2024-02-02 13:43:37','七里香','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠','file/newsPicture3.jpg','窗外的麻雀在电线杆上多嘴，你说这一句很有夏天的感觉，手中的铅笔在纸上来来回回，我用几行字形容你是我的谁，秋刀鱼的滋味猫跟你都想了解，初恋的香味就这样被我们寻回，那温暖的阳光像刚摘的鲜艳草莓，你说你舍不得吃掉这一种感觉，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，雨下整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，你是我唯一想要的了解，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，那饱满的稻穗幸福了这个季节，而你的脸颊像田里熟透的番茄，你突然对我说七里香的名字很美，我此刻却只想亲吻你倔强的嘴，雨下整夜我的爱溢出就像雨水，院子落叶跟我的思念厚厚一叠，几句是非也无法将我的热情冷却，你出现在我诗的每一页，整夜我的爱溢出就像雨水，窗台蝴蝶像诗里纷飞的美丽章节，我接着写，把永远爱你写进诗的结尾，是我唯一想要的了解。'),(34,'2024-02-02 13:43:37','江南','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸','file/newsPicture4.jpg','风到这里就是粘，粘住过客的思念，雨到了这里缠成线，缠着我们流连人世间，你在身边就是缘，缘分写在三生石上面，爱有万分之一甜，宁愿我就葬在这一点，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，圈圈圆圆圈圈，天天年年天天的我，深深看你的脸，生气的温柔，埋怨的温柔的脸，不懂爱恨情愁煎熬的我们，都以为相爱就像风云的善变，相信爱一天 抵过永远，在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂，相信爱一天抵过永远。在这一刹那冻结了时间，不懂怎么表现温柔的我们，还以为殉情只是古老的传言，离愁能有多痛 痛有多浓，当梦被埋在江南烟雨中，心碎了才懂。'),(35,'2024-02-02 13:43:37','那些你很冒险的梦','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落','file/newsPicture5.jpg','当两颗心开始震动，当你瞳孔学会闪躲，当爱慢慢被遮住只剩下黑，距离像影子被拉拖，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心多执着就加倍心痛，那些你很冒险的梦， 我陪你去疯，折纸飞机碰到雨天终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，当爱的故事剩听说，我找不到你单纯的面孔，当生命每分每秒都为你转动，心有多执着就加倍心痛，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，我不想放手 你松开的左手，你爱的放纵 我白不回天空，我输了 累了，但你再也 不回头，那些你很冒险的梦 我陪你去疯，折纸飞机 碰到雨天 终究会坠落，太残忍的话我直说 因为爱很重，你却不想懂 只往反方向走，你真的不懂 我的爱已降落。'),(36,'2024-02-02 13:43:37','孤勇者','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望','file/newsPicture6.jpg','都，是勇敢的，你额头的伤口 你的 不同 你犯的错，都 不必隐藏，你破旧的玩偶 你的 面具 你的自我，他们说 要带着光 驯服每一头怪兽，他们说 要缝好你的伤，没有人爱小丑 为何孤独 不可 光荣，人只有不完美 值得歌颂，谁说污泥满身的不算英雄，爱你孤身走暗巷，爱你不跪的模样，爱你对峙过绝望，不肯哭一场，爱你破烂的衣裳，却敢堵命运的枪，爱你和我那么像，缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，他们说 要戒了你的狂，就像擦掉了污垢，他们说 要顺台阶而上，而代价是低头，那就让我 不可 乘风，你一样骄傲着 那种孤勇，谁说对弈平凡的不算英雄，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你破烂的衣裳 却敢堵命运的枪，爱你和我那么像 缺口都一样，去吗 配吗 这褴褛的披风，战吗 战啊 以最卑微的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄，你的斑驳 与众不同 与众不同，你的沉默 震耳欲聋 震耳欲聋，You Are The Hero，爱你孤身走暗巷 爱你不跪的模样，爱你对峙过绝望 不肯哭一场，爱你来自于蛮荒 一生不借谁的光，你将造你的城邦 在废墟之上，去吗 去啊 以最卑微的梦，战吗 战啊 以最孤高的梦，致那黑夜中的呜咽与怒吼，谁说站在光里的才算英雄。'),(1706882579850,'2024-02-02 14:02:58','放假通知','简述','file/1706882571692.jpg','<p>详情</p>');
/*!40000 ALTER TABLE `news` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nianjiantongdao`
--

DROP TABLE IF EXISTS `nianjiantongdao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nianjiantongdao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `didian` varchar(200) DEFAULT NULL COMMENT '地点',
  `fengmian` longtext COMMENT '封面',
  `shangbanshijian` varchar(200) DEFAULT NULL COMMENT '上班时间',
  `zixundianhua` varchar(200) DEFAULT NULL COMMENT '咨询电话',
  `keyuerenshu` int(11) DEFAULT NULL COMMENT '可约人数',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882548951 DEFAULT CHARSET=utf8 COMMENT='年检通道';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nianjiantongdao`
--

LOCK TABLES `nianjiantongdao` WRITE;
/*!40000 ALTER TABLE `nianjiantongdao` DISABLE KEYS */;
INSERT INTO `nianjiantongdao` VALUES (91,'2024-02-02 13:43:37','地点1','file/nianjiantongdaoFengmian1.jpg,file/nianjiantongdaoFengmian2.jpg,file/nianjiantongdaoFengmian3.jpg','上班时间1','19819881111',1,1),(92,'2024-02-02 13:43:37','地点2','file/nianjiantongdaoFengmian2.jpg,file/nianjiantongdaoFengmian3.jpg,file/nianjiantongdaoFengmian4.jpg','上班时间2','19819881112',2,2),(93,'2024-02-02 13:43:37','地点3','file/nianjiantongdaoFengmian3.jpg,file/nianjiantongdaoFengmian4.jpg,file/nianjiantongdaoFengmian5.jpg','上班时间3','19819881113',3,3),(94,'2024-02-02 13:43:37','地点4','file/nianjiantongdaoFengmian4.jpg,file/nianjiantongdaoFengmian5.jpg,file/nianjiantongdaoFengmian6.jpg','上班时间4','19819881114',4,4),(95,'2024-02-02 13:43:37','地点5','file/nianjiantongdaoFengmian5.jpg,file/nianjiantongdaoFengmian6.jpg,file/nianjiantongdaoFengmian7.jpg','上班时间5','19819881115',5,5),(96,'2024-02-02 13:43:37','地点6','file/nianjiantongdaoFengmian6.jpg,file/nianjiantongdaoFengmian7.jpg,file/nianjiantongdaoFengmian8.jpg','上班时间6','19819881116',6,6),(1706882548950,'2024-02-02 14:02:28','北京大道','file/1706882536477.png','8.10-12.0','13512312312',5,1);
/*!40000 ALTER TABLE `nianjiantongdao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nianshentixing`
--

DROP TABLE IF EXISTS `nianshentixing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nianshentixing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xukezhengbianhao` varchar(200) NOT NULL COMMENT '许可证编号',
  `gongsimingcheng` varchar(200) DEFAULT NULL COMMENT '公司名称',
  `fadingdaibiaoren` varchar(200) DEFAULT NULL COMMENT '法定代表人',
  `gongsidizhi` varchar(200) DEFAULT NULL COMMENT '公司地址',
  `zhucezijin` varchar(200) DEFAULT NULL COMMENT '注册资金',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  `jingyingfanwei` longtext COMMENT '经营范围',
  `shoucifazhengri` varchar(200) DEFAULT NULL COMMENT '首次发证日',
  `youxiaoqi` varchar(200) DEFAULT NULL COMMENT '有效期',
  `tixingriqi` datetime DEFAULT NULL COMMENT '提醒日期',
  `tixingneirong` varchar(200) DEFAULT NULL COMMENT '提醒内容',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882468056 DEFAULT CHARSET=utf8 COMMENT='年审提醒';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nianshentixing`
--

LOCK TABLES `nianshentixing` WRITE;
/*!40000 ALTER TABLE `nianshentixing` DISABLE KEYS */;
INSERT INTO `nianshentixing` VALUES (81,'2024-02-02 13:43:37','许可证编号1','公司名称1','法定代表人1','公司地址1','注册资金1','类型1','经营范围1','首次发证日1','有效期1','2024-02-02 21:43:37','提醒内容1'),(82,'2024-02-02 13:43:37','许可证编号2','公司名称2','法定代表人2','公司地址2','注册资金2','类型2','经营范围2','首次发证日2','有效期2','2024-02-02 21:43:37','提醒内容2'),(83,'2024-02-02 13:43:37','许可证编号3','公司名称3','法定代表人3','公司地址3','注册资金3','类型3','经营范围3','首次发证日3','有效期3','2024-02-02 21:43:37','提醒内容3'),(84,'2024-02-02 13:43:37','许可证编号4','公司名称4','法定代表人4','公司地址4','注册资金4','类型4','经营范围4','首次发证日4','有效期4','2024-02-02 21:43:37','提醒内容4'),(85,'2024-02-02 13:43:37','许可证编号5','公司名称5','法定代表人5','公司地址5','注册资金5','类型5','经营范围5','首次发证日5','有效期5','2024-02-02 21:43:37','提醒内容5'),(86,'2024-02-02 13:43:37','许可证编号6','公司名称6','法定代表人6','公司地址6','注册资金6','类型6','经营范围6','首次发证日6','有效期6','2024-02-02 21:43:37','提醒内容6'),(1706882468055,'2024-02-02 14:01:07','1706882438949','1','小王','广州大道2号','200万','个体户','经营范围','2024-02-02 00:00:00','2年','2024-02-03 00:00:00','年检');
/*!40000 ALTER TABLE `nianshentixing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shangjia`
--

DROP TABLE IF EXISTS `shangjia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shangjia` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gongsimingcheng` varchar(200) NOT NULL COMMENT '公司名称',
  `fadingdaibiaoren` varchar(200) NOT NULL COMMENT '法定代表人',
  `mima` varchar(200) NOT NULL COMMENT '密码',
  `fengmian` longtext NOT NULL COMMENT '封面',
  `lianxidianhua` varchar(200) DEFAULT NULL COMMENT '联系电话',
  `gongsidizhi` varchar(200) DEFAULT NULL COMMENT '公司地址',
  PRIMARY KEY (`id`),
  UNIQUE KEY `gongsimingcheng` (`gongsimingcheng`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882370575 DEFAULT CHARSET=utf8 COMMENT='商家';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shangjia`
--

LOCK TABLES `shangjia` WRITE;
/*!40000 ALTER TABLE `shangjia` DISABLE KEYS */;
INSERT INTO `shangjia` VALUES (41,'2024-02-02 13:43:37','公司名称1','法定代表人1','123456','file/shangjiaFengmian1.jpg','19819881111','公司地址1'),(42,'2024-02-02 13:43:37','公司名称2','法定代表人2','123456','file/shangjiaFengmian2.jpg','19819881112','公司地址2'),(43,'2024-02-02 13:43:37','公司名称3','法定代表人3','123456','file/shangjiaFengmian3.jpg','19819881113','公司地址3'),(44,'2024-02-02 13:43:37','公司名称4','法定代表人4','123456','file/shangjiaFengmian4.jpg','19819881114','公司地址4'),(45,'2024-02-02 13:43:37','公司名称5','法定代表人5','123456','file/shangjiaFengmian5.jpg','19819881115','公司地址5'),(46,'2024-02-02 13:43:37','公司名称6','法定代表人6','123456','file/shangjiaFengmian6.jpg','19819881116','公司地址6'),(1706882370574,'2024-02-02 13:59:30','1','小王','1','file/1706882361754.jpg','13612312312','广州大道2号');
/*!40000 ALTER TABLE `shangjia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `storeup`
--

DROP TABLE IF EXISTS `storeup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `storeup` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `refid` bigint(20) DEFAULT NULL COMMENT 'refid',
  `tablename` varchar(200) DEFAULT NULL COMMENT '表名',
  `name` varchar(200) NOT NULL COMMENT '名称',
  `picture` longtext NOT NULL COMMENT '图片',
  `type` varchar(200) DEFAULT NULL COMMENT '类型(1:收藏,21:赞,22:踩,31:竞拍参与,41:关注)',
  `inteltype` varchar(200) DEFAULT NULL COMMENT '推荐类型',
  `remark` varchar(200) DEFAULT NULL COMMENT '备注',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882688271 DEFAULT CHARSET=utf8 COMMENT='我的收藏';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `storeup`
--

LOCK TABLES `storeup` WRITE;
/*!40000 ALTER TABLE `storeup` DISABLE KEYS */;
INSERT INTO `storeup` VALUES (1706882680728,'2024-02-02 14:04:40',1706882548950,'nianjiantongdao','北京大道','file/1706882536477.png','1',NULL,NULL,1706882370574),(1706882688270,'2024-02-02 14:04:47',1706882504442,'zhucebiao','许可证注册','file/1706882486252.png','1',NULL,NULL,1706882370574);
/*!40000 ALTER TABLE `storeup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `systemintro`
--

DROP TABLE IF EXISTS `systemintro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `systemintro` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `title` varchar(200) NOT NULL COMMENT '标题',
  `subtitle` varchar(200) DEFAULT NULL COMMENT '副标题',
  `content` longtext NOT NULL COMMENT '内容',
  `picture1` longtext COMMENT '图片1',
  `picture2` longtext COMMENT '图片2',
  `picture3` longtext COMMENT '图片3',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882616749 DEFAULT CHARSET=utf8 COMMENT='网站介绍';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `systemintro`
--

LOCK TABLES `systemintro` WRITE;
/*!40000 ALTER TABLE `systemintro` DISABLE KEYS */;
INSERT INTO `systemintro` VALUES (1,'2024-02-02 13:43:37','网站介绍','WEBSITE INTRODUCTION','我带着比身体重的行李，游入尼罗河底， 经过几道闪电， 看到一堆光圈， 不确定是不是这里，我看到几个人站在一起， 他们拿着剪刀摘走我的行李， 擦拭我的脑袋， 没有机会返回去，直到我听见一个声音， 我确定是你，可你怎记得我，我带来了另界的消息， 可我怎么告知你，注定失忆着相遇，我记得这里是片树林， 后面有个山坡 ，山坡上的枣树每当秋天到来， 我们把枣装满口袋我记得除了朋友我还 ，做过你的叔父 ，你总喜欢跟在我的屁股后面， 只是为了那几个铜钱，我记得我们曾是恋人， 后来战争爆发 ，你上战场后就再也没有回来 ，直到收不到你的信，我们总这样重复分离 ，却要重新开，始 相互送别对方， 说着来世再见， 再次失忆着相聚，呜 呜 呜 呜…快来抱抱 ，快来抱抱我，呜 呜 呜 呜…快来抱抱 快来抱抱我在路上我遇到了一位故去多年的人 她是如此年轻 扎着过肩马尾露出和你一样的笑她和我讲了很多关于你成长的故事 在星空另一端 思念从未停，如同墓碑上的名，不要哭我最亲爱的人 我最好的玩伴 时空是个圆圈 直行或是转弯 我们最终都会相见在城池的某个拐角处， 在夕阳西下时 在万家灯火的某一扇窗纱里，人们失忆着相聚，呜 快来抱抱 ，快来抱抱我，呜 快来抱抱，快来抱抱我，我终于找到你，呜 快来抱抱，快来抱抱我，我终于找到你。','file/systemintroPicture1.jpg','file/systemintroPicture2.jpg','file/systemintroPicture3.jpg'),(1706882616748,'2024-02-02 14:03:36','关于工商注册','注册','<p>内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容内容</p>','file/1706882600209.jpg','file/1706882602864.jpg','');
/*!40000 ALTER TABLE `systemintro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token`
--

DROP TABLE IF EXISTS `token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `userid` bigint(20) NOT NULL COMMENT '用户id',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `tablename` varchar(100) DEFAULT NULL COMMENT '表名',
  `role` varchar(100) DEFAULT NULL COMMENT '角色',
  `token` varchar(200) NOT NULL COMMENT '密码',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  `expiratedtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '过期时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='token表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token`
--

LOCK TABLES `token` WRITE;
/*!40000 ALTER TABLE `token` DISABLE KEYS */;
INSERT INTO `token` VALUES (1,41,'公司名称1','shangjia','商家','f1mcn6ym8bfkowqnz6xwuw1sxcy3mb8k','2024-02-02 13:58:06','2024-02-02 14:58:07'),(2,1706882370574,'1','shangjia','商家','49t36ph2877e1msm4uwky5avc39m6osm','2024-02-02 13:59:35','2024-02-02 15:04:39'),(3,1,'admin','users','管理员','nbu7nl52pn3y5tar79apgzxvt061vvbn','2024-02-02 14:00:31','2024-02-02 15:00:31');
/*!40000 ALTER TABLE `token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `username` varchar(200) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `role` varchar(200) DEFAULT NULL COMMENT '角色',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2024-02-02 13:43:37','admin','admin','管理员');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xukezhengshenpi`
--

DROP TABLE IF EXISTS `xukezhengshenpi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xukezhengshenpi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `xukezhengbianhao` varchar(200) NOT NULL COMMENT '许可证编号',
  `tupian` longtext COMMENT '图片',
  `gongsimingcheng` varchar(200) DEFAULT NULL COMMENT '公司名称',
  `fadingdaibiaoren` varchar(200) DEFAULT NULL COMMENT '法定代表人',
  `gongsidizhi` varchar(200) DEFAULT NULL COMMENT '公司地址',
  `chengliriqi` date DEFAULT NULL COMMENT '成立日期',
  `zhucezijin` varchar(200) DEFAULT NULL COMMENT '注册资金',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  `jingyingfanwei` longtext COMMENT '经营范围',
  `shoucifazhengri` datetime DEFAULT NULL COMMENT '首次发证日',
  `youxiaoqi` varchar(200) DEFAULT NULL COMMENT '有效期',
  PRIMARY KEY (`id`),
  UNIQUE KEY `xukezhengbianhao` (`xukezhengbianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882452337 DEFAULT CHARSET=utf8 COMMENT='许可证审批';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xukezhengshenpi`
--

LOCK TABLES `xukezhengshenpi` WRITE;
/*!40000 ALTER TABLE `xukezhengshenpi` DISABLE KEYS */;
INSERT INTO `xukezhengshenpi` VALUES (71,'2024-02-02 13:43:37','1111111111','file/xukezhengshenpiTupian1.jpg,file/xukezhengshenpiTupian2.jpg,file/xukezhengshenpiTupian3.jpg','公司名称1','法定代表人1','公司地址1','2024-02-02','注册资金1','类型1','经营范围1','2024-02-02 21:43:37','有效期1'),(72,'2024-02-02 13:43:37','2222222222','file/xukezhengshenpiTupian2.jpg,file/xukezhengshenpiTupian3.jpg,file/xukezhengshenpiTupian4.jpg','公司名称2','法定代表人2','公司地址2','2024-02-02','注册资金2','类型2','经营范围2','2024-02-02 21:43:37','有效期2'),(73,'2024-02-02 13:43:37','3333333333','file/xukezhengshenpiTupian3.jpg,file/xukezhengshenpiTupian4.jpg,file/xukezhengshenpiTupian5.jpg','公司名称3','法定代表人3','公司地址3','2024-02-02','注册资金3','类型3','经营范围3','2024-02-02 21:43:37','有效期3'),(74,'2024-02-02 13:43:37','4444444444','file/xukezhengshenpiTupian4.jpg,file/xukezhengshenpiTupian5.jpg,file/xukezhengshenpiTupian6.jpg','公司名称4','法定代表人4','公司地址4','2024-02-02','注册资金4','类型4','经营范围4','2024-02-02 21:43:37','有效期4'),(75,'2024-02-02 13:43:37','5555555555','file/xukezhengshenpiTupian5.jpg,file/xukezhengshenpiTupian6.jpg,file/xukezhengshenpiTupian7.jpg','公司名称5','法定代表人5','公司地址5','2024-02-02','注册资金5','类型5','经营范围5','2024-02-02 21:43:37','有效期5'),(76,'2024-02-02 13:43:37','6666666666','file/xukezhengshenpiTupian6.jpg,file/xukezhengshenpiTupian7.jpg,file/xukezhengshenpiTupian8.jpg','公司名称6','法定代表人6','公司地址6','2024-02-02','注册资金6','类型6','经营范围6','2024-02-02 21:43:37','有效期6'),(1706882452336,'2024-02-02 14:00:52','1706882438949','file/1706882444485.png','1','小王','广州大道2号','2024-02-02','200万','个体户','经营范围','2024-02-02 00:00:00','2年');
/*!40000 ALTER TABLE `xukezhengshenpi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `xukezhengshenqing`
--

DROP TABLE IF EXISTS `xukezhengshenqing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `xukezhengshenqing` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `gongsimingcheng` varchar(200) DEFAULT NULL COMMENT '公司名称',
  `fadingdaibiaoren` varchar(200) DEFAULT NULL COMMENT '法定代表人',
  `gongsidizhi` varchar(200) DEFAULT NULL COMMENT '公司地址',
  `zhucezijin` varchar(200) DEFAULT NULL COMMENT '注册资金',
  `leixing` varchar(200) DEFAULT NULL COMMENT '类型',
  `jingyingfanwei` longtext COMMENT '经营范围',
  `xiangguanfujian` longtext COMMENT '相关附件',
  `chengliriqi` date DEFAULT NULL COMMENT '成立日期',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882408858 DEFAULT CHARSET=utf8 COMMENT='许可证申请';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `xukezhengshenqing`
--

LOCK TABLES `xukezhengshenqing` WRITE;
/*!40000 ALTER TABLE `xukezhengshenqing` DISABLE KEYS */;
INSERT INTO `xukezhengshenqing` VALUES (61,'2024-02-02 13:43:37','公司名称1','法定代表人1','公司地址1','注册资金1','类型1','经营范围1','','2024-02-02'),(62,'2024-02-02 13:43:37','公司名称2','法定代表人2','公司地址2','注册资金2','类型2','经营范围2','','2024-02-02'),(63,'2024-02-02 13:43:37','公司名称3','法定代表人3','公司地址3','注册资金3','类型3','经营范围3','','2024-02-02'),(64,'2024-02-02 13:43:37','公司名称4','法定代表人4','公司地址4','注册资金4','类型4','经营范围4','','2024-02-02'),(65,'2024-02-02 13:43:37','公司名称5','法定代表人5','公司地址5','注册资金5','类型5','经营范围5','','2024-02-02'),(66,'2024-02-02 13:43:37','公司名称6','法定代表人6','公司地址6','注册资金6','类型6','经营范围6','','2024-02-02'),(1706882408857,'2024-02-02 14:00:08','1','小王','广州大道2号','200万','个体户','经营范围','file/1706882398844.doc','2024-02-02');
/*!40000 ALTER TABLE `xukezhengshenqing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zhucebiao`
--

DROP TABLE IF EXISTS `zhucebiao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zhucebiao` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhucebiaomingcheng` varchar(200) DEFAULT NULL COMMENT '注册表名称',
  `fengmian` longtext COMMENT '封面',
  `zhucexuzhi` longtext COMMENT '注册须知',
  `zhuceliucheng` longtext COMMENT '注册流程',
  `fujian` longtext COMMENT '附件',
  `fabushijian` datetime DEFAULT NULL COMMENT '发布时间',
  `storeupnum` int(11) DEFAULT NULL COMMENT '收藏数量',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1706882504443 DEFAULT CHARSET=utf8 COMMENT='注册表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zhucebiao`
--

LOCK TABLES `zhucebiao` WRITE;
/*!40000 ALTER TABLE `zhucebiao` DISABLE KEYS */;
INSERT INTO `zhucebiao` VALUES (51,'2024-02-02 13:43:37','注册表名称1','file/zhucebiaoFengmian1.jpg,file/zhucebiaoFengmian2.jpg,file/zhucebiaoFengmian3.jpg','注册须知1','注册流程1','','2024-02-02 21:43:37',1),(52,'2024-02-02 13:43:37','注册表名称2','file/zhucebiaoFengmian2.jpg,file/zhucebiaoFengmian3.jpg,file/zhucebiaoFengmian4.jpg','注册须知2','注册流程2','','2024-02-02 21:43:37',2),(53,'2024-02-02 13:43:37','注册表名称3','file/zhucebiaoFengmian3.jpg,file/zhucebiaoFengmian4.jpg,file/zhucebiaoFengmian5.jpg','注册须知3','注册流程3','','2024-02-02 21:43:37',3),(54,'2024-02-02 13:43:37','注册表名称4','file/zhucebiaoFengmian4.jpg,file/zhucebiaoFengmian5.jpg,file/zhucebiaoFengmian6.jpg','注册须知4','注册流程4','','2024-02-02 21:43:37',4),(55,'2024-02-02 13:43:37','注册表名称5','file/zhucebiaoFengmian5.jpg,file/zhucebiaoFengmian6.jpg,file/zhucebiaoFengmian7.jpg','注册须知5','注册流程5','','2024-02-02 21:43:37',5),(56,'2024-02-02 13:43:37','注册表名称6','file/zhucebiaoFengmian6.jpg,file/zhucebiaoFengmian7.jpg,file/zhucebiaoFengmian8.jpg','注册须知6','注册流程6','','2024-02-02 21:43:37',6),(1706882504442,'2024-02-02 14:01:43','许可证注册','file/1706882486252.png','细须知','注册流程','file/1706882492118.doc','2024-02-02 22:01:15',1);
/*!40000 ALTER TABLE `zhucebiao` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-02-07 14:03:31
