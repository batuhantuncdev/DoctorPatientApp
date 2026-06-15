-- APP_DOCTOR.Department definition

CREATE TABLE `Department` (
  `departmanId` varchar(100) NOT NULL,
  `departmentName` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- APP_DOCTOR.Doctor definition

CREATE TABLE `Doctor` (
  `id` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `userId` varchar(100) NOT NULL,
  `departmentId` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `usertype` varchar(100) NOT NULL,
  `gender` varchar(100) DEFAULT NULL,
  `expertness` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `fullname` varchar(100) NOT NULL,
  `departmentName` varchar(100) DEFAULT NULL,
  `isOnline` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- APP_DOCTOR.Message definition

CREATE TABLE `Message` (
  `id` varchar(100) NOT NULL,
  `messageSenderId` varchar(100) NOT NULL,
  `messageReceiverId` varchar(100) NOT NULL,
  `message` text,
  `messageTime` datetime NOT NULL,
  `messageNotificationEventName` varchar(100) DEFAULT NULL,
  `isDelivered` tinyint(1) DEFAULT NULL,
  `messageSenderUsername` varchar(100) NOT NULL,
  `messageReceiverUserName` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- APP_DOCTOR.Patient definition

CREATE TABLE `Patient` (
  `id` varchar(100) NOT NULL,
  `userId` varchar(100) NOT NULL,
  `username` varchar(100) NOT NULL,
  `usertype` varchar(100) NOT NULL,
  `gender` varchar(100) DEFAULT NULL,
  `fullname` varchar(100) NOT NULL,
  `isOnline` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- APP_DOCTOR.`User` definition

CREATE TABLE `User` (
  `id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `registeredtime` datetime DEFAULT NULL,
  `usertype` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `isonline` tinyint(1) NOT NULL,
  `lastlogin` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;