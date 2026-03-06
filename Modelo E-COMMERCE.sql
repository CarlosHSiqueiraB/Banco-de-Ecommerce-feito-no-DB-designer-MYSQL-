CREATE TABLE IF NOT EXISTS `Customer` (
	`idCustomer` int AUTO_INCREMENT NOT NULL,
	`Name` varchar(40) NOT NULL,
	`Identification` varchar(40) NOT NULL,
	`Address` varchar(40) NOT NULL,
	PRIMARY KEY (`idCustomer`)
);

CREATE TABLE IF NOT EXISTS `Request` (
	`idRequest` int AUTO_INCREMENT NOT NULL,
	`Description` varchar(60) NOT NULL,
	`RequestStatus` varchar(45) NOT NULL,
	`idCustomer` int NOT NULL,
	`frete` float NOT NULL,
	PRIMARY KEY (`idRequest`)
);

CREATE TABLE IF NOT EXISTS `Supplier` (
	`idSupplier` int AUTO_INCREMENT NOT NULL,
	`CorporateReason` varchar(45) NOT NULL,
	`CNPJ` varchar(45) NOT NULL,
	PRIMARY KEY (`idSupplier`)
);

CREATE TABLE IF NOT EXISTS `Product` (
	`idProduct` int AUTO_INCREMENT NOT NULL,
	`Category` varchar(45) NOT NULL,
	`Description` varchar(45) NOT NULL,
	`Value` varchar(45) NOT NULL,
	`price` float NOT NULL,
	PRIMARY KEY (`idProduct`)
);

CREATE TABLE IF NOT EXISTS `Stock` (
	`idStock` int AUTO_INCREMENT NOT NULL,
	`Local` varchar(45) NOT NULL,
	PRIMARY KEY (`idStock`)
);

CREATE TABLE IF NOT EXISTS `ThirdParty` (
	`idThirdParty` int AUTO_INCREMENT NOT NULL,
	`CorporateReason` varchar(45) NOT NULL,
	`Address` varchar(40) NOT NULL,
	PRIMARY KEY (`idThirdParty`)
);

CREATE TABLE IF NOT EXISTS `ProductAvailability` (
	`idSupplier` int NOT NULL,
	`idProduct` int NOT NULL
);

CREATE TABLE IF NOT EXISTS `ProductHasStock` (
	`idProduct` int NOT NULL,
	`idStock` int NOT NULL,
	`Amount` int NOT NULL
);

CREATE TABLE IF NOT EXISTS `ProductRequestRelationship` (
	`idProduct` int NOT NULL,
	`idRequest` int NOT NULL
);

CREATE TABLE IF NOT EXISTS `ThirdPartyHasProduct` (
	`idThirdParty` int NOT NULL,
	`idProduct` int NOT NULL,
	`Stock` int NOT NULL
);


CREATE TABLE IF NOT EXISTS `CustomerPF` (
	`idCustomer` int NOT NULL,
	`CPF` varchar(14) NOT NULL,
	`BirthDate` date,
	PRIMARY KEY (`idCustomer`)
);

CREATE TABLE IF NOT EXISTS `CustomerPJ` (
	`idCustomer` int NOT NULL,
	`CNPJ` varchar(18) NOT NULL,
	`CorporateReason` varchar(45),
	PRIMARY KEY (`idCustomer`)
);


CREATE TABLE IF NOT EXISTS `Payment` (
	`idPayment` int AUTO_INCREMENT NOT NULL,
	`idCustomer` int NOT NULL,
	`PaymentType` varchar(30) NOT NULL,
	PRIMARY KEY (`idPayment`)
);

CREATE TABLE IF NOT EXISTS `Delivery` (
	`idDelivery` int AUTO_INCREMENT NOT NULL,
	`idRequest` int NOT NULL,
	`Status` varchar(40) NOT NULL,
	`TrackingCode` varchar(60),
	PRIMARY KEY (`idDelivery`)
);


ALTER TABLE `Request`
ADD CONSTRAINT `Request_fk3`
FOREIGN KEY (`idCustomer`)
REFERENCES `Customer`(`idCustomer`);

ALTER TABLE `ProductAvailability`
ADD CONSTRAINT `ProductAvailability_fk0`
FOREIGN KEY (`idSupplier`)
REFERENCES `Supplier`(`idSupplier`);

ALTER TABLE `ProductAvailability`
ADD CONSTRAINT `ProductAvailability_fk1`
FOREIGN KEY (`idProduct`)
REFERENCES `Product`(`idProduct`);

ALTER TABLE `ProductHasStock`
ADD CONSTRAINT `ProductHasStock_fk0`
FOREIGN KEY (`idProduct`)
REFERENCES `Product`(`idProduct`);

ALTER TABLE `ProductHasStock`
ADD CONSTRAINT `ProductHasStock_fk1`
FOREIGN KEY (`idStock`)
REFERENCES `Stock`(`idStock`);

ALTER TABLE `ProductRequestRelationship`
ADD CONSTRAINT `ProductRequestRelationship_fk0`
FOREIGN KEY (`idProduct`)
REFERENCES `Product`(`idProduct`);

ALTER TABLE `ProductRequestRelationship`
ADD CONSTRAINT `ProductRequestRelationship_fk1`
FOREIGN KEY (`idRequest`)
REFERENCES `Request`(`idRequest`);

ALTER TABLE `ThirdPartyHasProduct`
ADD CONSTRAINT `ThirdPartyHasProduct_fk0`
FOREIGN KEY (`idThirdParty`)
REFERENCES `ThirdParty`(`idThirdParty`);

ALTER TABLE `ThirdPartyHasProduct`
ADD CONSTRAINT `ThirdPartyHasProduct_fk1`
FOREIGN KEY (`idProduct`)
REFERENCES `Product`(`idProduct`);


ALTER TABLE `CustomerPF`
ADD CONSTRAINT `CustomerPF_fk0`
FOREIGN KEY (`idCustomer`)
REFERENCES `Customer`(`idCustomer`);

ALTER TABLE `CustomerPJ`
ADD CONSTRAINT `CustomerPJ_fk0`
FOREIGN KEY (`idCustomer`)
REFERENCES `Customer`(`idCustomer`);

ALTER TABLE `Payment`
ADD CONSTRAINT `Payment_fk0`
FOREIGN KEY (`idCustomer`)
REFERENCES `Customer`(`idCustomer`);

ALTER TABLE `Delivery`
ADD CONSTRAINT `Delivery_fk0`
FOREIGN KEY (`idRequest`)
REFERENCES `Request`(`idRequest`);
