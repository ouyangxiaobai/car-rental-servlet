CREATE TABLE `t_brand` (
  `id` int(11) NOT NULL auto_increment,
  `brand` varchar(50) NOT NULL,
  `type` varchar(50) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_businessstore` (
  `storeId` int(11) NOT NULL auto_increment,
  `storeNo` varchar(40) NOT NULL,
  `storePassword` varchar(40) NOT NULL,
  `storeName` varchar(50) NOT NULL,
  `storeImage` varchar(200) default NULL,
  `storePhone` varchar(30) NOT NULL,
  `storeProvince` varchar(20) NOT NULL,
  `storeCity` varchar(20) NOT NULL,
  `storeDistrict` varchar(20) NOT NULL,
  `storeAddress` varchar(100) NOT NULL,
  `state` int(11) default '1',
  PRIMARY KEY  (`storeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_car` (
  `carId` int(11) NOT NULL auto_increment,
  `storeId` int(11) NOT NULL,
  `carNumber` varchar(10) NOT NULL,
  `carBrand` varchar(20) NOT NULL,
  `carType` varchar(20) NOT NULL,
  `carForm` varchar(20) default NULL,
  `carMoney` float NOT NULL,
  `carGear` varchar(20) NOT NULL,
  `carDisplacement` varchar(20) NOT NULL,
  `carBufyData` varchar(50) NOT NULL default '2016-11-07',
  `compartment` varchar(20) NOT NULL default '两厢',
  `seat` varchar(20) NOT NULL default '5',
  `engineNum` varchar(20) NOT NULL default '123456789',
  `carframeNum` varchar(20) NOT NULL default '987654321',
  `carImage` varchar(100) default NULL,
  `state` int(11) default '1',
  PRIMARY KEY  (`carId`),
  KEY `Relationship_1_FK` (`storeId`),
  CONSTRAINT `FK_Reference_3` FOREIGN KEY (`storeId`) REFERENCES `t_businessstore` (`storeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_daycarrental` (
  `id` int(11) NOT NULL auto_increment,
  `carId` int(11) default NULL,
  `year` int(11) default NULL,
  `month` int(11) default NULL,
  `day` int(11) default NULL,
  `rentalNum` int(11) default NULL,
  PRIMARY KEY  (`id`),
  KEY `carId` (`carId`),
  CONSTRAINT `t_daycarrental_ibfk_1` FOREIGN KEY (`carId`) REFERENCES `t_car` (`carId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_dayregister` (
  `id` int(11) NOT NULL auto_increment,
  `year` int(11) NOT NULL,
  `month` int(11) NOT NULL,
  `day` int(11) NOT NULL,
  `regCount` int(11) default NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_daystoreprofit` (
  `id` int(11) NOT NULL auto_increment,
  `storeId` int(11) default NULL,
  `year` int(11) default NULL,
  `month` int(11) default NULL,
  `day` int(11) default NULL,
  `sumMoney` float default NULL,
  PRIMARY KEY  (`id`),
  KEY `storeId` (`storeId`),
  CONSTRAINT `t_daystoreprofit_ibfk_1` FOREIGN KEY (`storeId`) REFERENCES `t_businessstore` (`storeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_frequentcontacts` (
  `frequentId` int(11) NOT NULL auto_increment,
  `memberId` int(11) NOT NULL,
  `frequentName` varchar(20) NOT NULL,
  `frequentPhone` varchar(30) NOT NULL,
  `idType` varchar(20) NOT NULL,
  `Identity` varchar(20) NOT NULL,
  `frequentProvince` varchar(20) default NULL,
  `frequentCity` varchar(20) default NULL,
  `frequentAddresss` varchar(200) default NULL,
  PRIMARY KEY  (`frequentId`),
  KEY `Relationship_3_FK` (`memberId`),
  CONSTRAINT `FK_Reference_1` FOREIGN KEY (`memberId`) REFERENCES `t_member` (`memberId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_insurance` (
  `insuranceId` int(11) NOT NULL auto_increment,
  `insuranceName` varchar(50) NOT NULL,
  `insurancePrice` float NOT NULL,
  `insuranceContent` varchar(1000) NOT NULL,
  `state` int(11) NOT NULL default '1',
  PRIMARY KEY  (`insuranceId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_member` (
  `memberId` int(11) NOT NULL auto_increment,
  `memberNo` varchar(40) NOT NULL,
  `memberPassword` varchar(40) NOT NULL,
  `memberName` varchar(20) NOT NULL,
  `memberSex` varchar(10) default NULL,
  `memberPhone` varchar(11) NOT NULL,
  `memberImage` varchar(200) default NULL,
  `registerTime` datetime default NULL,
  PRIMARY KEY  (`memberId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_message` (
  `messageId` int(11) NOT NULL auto_increment,
  `memberId` int(11) NOT NULL,
  `messageContent` varchar(1000) NOT NULL,
  `messageDate` datetime NOT NULL,
  `messageImage` varchar(100) NOT NULL default '',
  `state` tinyint(4) NOT NULL default '0',
  PRIMARY KEY  (`messageId`),
  KEY `Relationship_2_FK` (`memberId`),
  CONSTRAINT `FK_Reference_2` FOREIGN KEY (`memberId`) REFERENCES `t_member` (`memberId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_monthcarrental` (
  `id` int(11) NOT NULL auto_increment,
  `carId` int(11) default NULL,
  `year` int(11) default NULL,
  `month` int(11) default NULL,
  `rentalNum` int(11) default NULL,
  PRIMARY KEY  (`id`),
  KEY `carId` (`carId`),
  CONSTRAINT `t_monthcarrental_ibfk_1` FOREIGN KEY (`carId`) REFERENCES `t_car` (`carId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_monthregister` (
  `int` int(11) NOT NULL auto_increment,
  `year` int(11) NOT NULL,
  `month` int(11) NOT NULL,
  `regcount` int(11) default NULL,
  PRIMARY KEY  (`int`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_monthstoreprofit` (
  `id` int(11) NOT NULL auto_increment,
  `storeId` int(11) default NULL,
  `year` int(11) default NULL,
  `month` int(11) default NULL,
  `sumMoney` float default NULL,
  PRIMARY KEY  (`id`),
  KEY `storeId` (`storeId`),
  CONSTRAINT `t_monthstoreprofit_ibfk_1` FOREIGN KEY (`storeId`) REFERENCES `t_businessstore` (`storeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_order` (
  `orderId` int(11) NOT NULL auto_increment,
  `fromStoreId` int(11) NOT NULL,
  `toStoreId` int(11) NOT NULL,
  `frequentId` int(11) NOT NULL,
  `carId` int(11) NOT NULL,
  `orderTime` datetime NOT NULL,
  `collectionTime` datetime NOT NULL,
  `returnTime` datetime NOT NULL,
  `price` float NOT NULL,
  `totalMoney` float default NULL,
  `orderState` varchar(20) character set utf8 collate utf8_bin NOT NULL,
  `remark` varchar(100) character set utf8 collate utf8_bin default NULL,
  `isCancelByDaiChuCheTimeOut` int(11) default '0',
  `songCheShangMenAddress` varchar(200) default NULL,
  `shangMenQuCheAddress` varchar(200) default NULL,
  PRIMARY KEY  (`orderId`),
  KEY `FK_Reference_5` (`carId`),
  KEY `frequentId` (`frequentId`),
  KEY `fromStoreId` (`fromStoreId`),
  KEY `toStoreId` (`toStoreId`),
  CONSTRAINT `t_order_ibfk_1` FOREIGN KEY (`frequentId`) REFERENCES `t_frequentcontacts` (`frequentId`),
  CONSTRAINT `t_order_ibfk_2` FOREIGN KEY (`fromStoreId`) REFERENCES `t_businessstore` (`storeId`),
  CONSTRAINT `t_order_ibfk_3` FOREIGN KEY (`toStoreId`) REFERENCES `t_businessstore` (`storeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_orderininsurance` (
  `oId` int(11) NOT NULL auto_increment,
  `orderId` int(11) default NULL,
  `insuranceId` int(11) default NULL,
  `price` float default NULL,
  PRIMARY KEY  (`oId`),
  KEY `FK_Reference_6` (`orderId`),
  KEY `FK_Reference_7` (`insuranceId`),
  CONSTRAINT `FK_Reference_6` FOREIGN KEY (`orderId`) REFERENCES `t_order` (`orderId`),
  CONSTRAINT `FK_Reference_7` FOREIGN KEY (`insuranceId`) REFERENCES `t_insurance` (`insuranceId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `t_sysadmin` (
  `sid` int(11) NOT NULL auto_increment,
  `sno` varchar(30) NOT NULL,
  `spassword` varchar(30) NOT NULL,
  `sname` varchar(30) NOT NULL,
  `sphone` varchar(30) default NULL,
  `saddress` varchar(200) default NULL,
  PRIMARY KEY  (`sid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;