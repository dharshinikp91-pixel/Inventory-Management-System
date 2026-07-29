-- ==========================================================
-- Insert Data: Categories
-- ==========================================================

INSERT INTO categories (category_id, category_name, description) VALUES
('CAT001','Hand Tools','Manual tools used for industrial applications'),
('CAT002','Power Tools','Electric and battery-operated tools'),
('CAT003','Fasteners','Bolts, nuts, screws and washers'),
('CAT004','Bearings','Industrial bearings and accessories'),
('CAT005','Safety Products','Personal protective equipment'),
('CAT006','Cutting Tools','Drills, cutters and milling tools'),
('CAT007','Abrasives','Grinding and polishing products'),
('CAT008','Measuring Tools','Precision measuring instruments'),
('CAT009','Electrical Items','Industrial electrical products'),
('CAT010','Pneumatic Tools','Air-powered industrial tools'),
('CAT011','Hydraulic Fittings','Hydraulic pipes and fittings'),
('CAT012','Hardware Items','General industrial hardware'),
('CAT013','Rubber Products','Industrial rubber components'),
('CAT014','SS Pipes & Fittings','Stainless steel pipes and fittings'),
('CAT015','Welding Accessories','Welding consumables and accessories'),
('CAT016','Lubricants','Industrial oils, grease and lubricants');
select * from categories;
-- ==========================================================
-- Insert Data: Brands
-- ==========================================================

INSERT INTO brands (brand_id, brand_name, description) VALUES
('BRD001','Bosch','Power tools and industrial equipment'),
('BRD002','Makita','Professional power tools'),
('BRD003','Taparia','Hand tools manufacturer'),
('BRD004','Stanley','Industrial hand tools'),
('BRD005','DeWalt','Heavy-duty power tools'),
('BRD006','SKF','Bearings and seals'),
('BRD007','FAG','Industrial bearings'),
('BRD008','TVS','Fasteners and industrial hardware'),
('BRD009','Unbrako','High tensile fasteners'),
('BRD010','3M','Safety and industrial products'),
('BRD011','Karam','Personal protective equipment'),
('BRD012','Venus','Safety equipment'),
('BRD013','Norton','Abrasives and grinding wheels'),
('BRD014','JK Files','Industrial files and tools'),
('BRD015','Addison','Cutting tools'),
('BRD016','Dormer','Drills and cutting tools'),
('BRD017','Totem','Threading tools'),
('BRD018','YG-1','Precision cutting tools'),
('BRD019','Miranda','Industrial drills'),
('BRD020','Klingspor','Abrasive products'),
('BRD021','Siemens','Industrial electrical products'),
('BRD022','Schneider Electric','Electrical control products'),
('BRD023','ABB','Automation and electrical products'),
('BRD024','Finolex','Industrial cables and wires'),
('BRD025','Crompton','Electrical motors and lighting'),
('BRD026','Hilti','Construction and fastening systems'),
('BRD027','Groz','Lubrication and workshop tools'),
('BRD028','Loctite','Adhesives and sealants'),
('BRD029','CRC','Industrial maintenance chemicals'),
('BRD030','INGCO','Professional hand and power tools');
select * from brands;
-- ==========================================================
-- Insert Data: Unit of Measure (UOM)
-- ==========================================================

INSERT INTO uom (uom_id, uom_name, description) VALUES
('UOM001','Nos','Number of individual pieces'),
('UOM002','Box','Box containing multiple items'),
('UOM003','Kg','Kilogram'),
('UOM004','Gram','Gram'),
('UOM005','Meter','Meter length'),
('UOM006','Litre','Liquid measurement'),
('UOM007','Set','Set of multiple components'),
('UOM008','Pair','Two matching items'),
('UOM009','Roll','Rolled material'),
('UOM010','Packet','Packaged items');

select * from uom;
-- ==========================================================
-- Insert Data: Vendors
-- ==========================================================

INSERT INTO vendors
(vendor_id, vendor_name, contact_person, phone, email, address, city, state, gst_number)
VALUES

('VEN001','Bosch India Pvt Ltd','Rajesh Kumar','9876500001','sales@bosch.in','Industrial Estate','Bengaluru','Karnataka','29AAACB1001A1Z1'),
('VEN002','Makita India Pvt Ltd','Arun Prakash','9876500002','sales@makita.in','SIDCO Industrial Area','Chennai','Tamil Nadu','33AAACM1002A1Z2'),
('VEN003','Taparia Tools Ltd','Vijay Sharma','9876500003','sales@taparia.com','MIDC Industrial Area','Mumbai','Maharashtra','27AAACT1003A1Z3'),
('VEN004','Stanley Black & Decker','Ramesh Babu','9876500004','sales@stanley.com','Industrial Park','Pune','Maharashtra','27AAACS1004A1Z4'),
('VEN005','DeWalt India','Suresh Kumar','9876500005','sales@dewalt.com','Ambattur','Chennai','Tamil Nadu','33AAACD1005A1Z5'),
('VEN006','SKF India Ltd','Mohan Raj','9876500006','sales@skf.com','Industrial Estate','Bengaluru','Karnataka','29AAACS1006A1Z6'),
('VEN007','FAG Bearings India','Ajay Singh','9876500007','sales@fag.com','Industrial Area','Vadodara','Gujarat','24AAACF1007A1Z7'),
('VEN008','TVS Fasteners','Karthik S','9876500008','sales@tvsfasteners.com','Padi','Chennai','Tamil Nadu','33AAACT1008A1Z8'),
('VEN009','Unbrako Fasteners','Naveen Kumar','9876500009','sales@unbrako.com','Industrial Estate','Hosur','Tamil Nadu','33AAACU1009A1Z9'),
('VEN010','3M India Ltd','Praveen Kumar','9876500010','sales@3m.com','Electronic City','Bengaluru','Karnataka','29AAACM1010A1Z0'),
('VEN011','Karam Safety','Deepak Jain','9876500011','sales@karam.in','Industrial Area','Delhi','Delhi','07AAACK1011A1Z1'),
('VEN012','Venus Safety','Manoj Gupta','9876500012','sales@venus.com','Noida','Noida','Uttar Pradesh','09AAACV1012A1Z2'),
('VEN013','Norton Abrasives','Rahul Verma','9876500013','sales@norton.com','Industrial Estate','Chennai','Tamil Nadu','33AAACN1013A1Z3'),
('VEN014','JK Files India','Dinesh Kumar','9876500014','sales@jkfiles.com','Industrial Estate','Mumbai','Maharashtra','27AAACJ1014A1Z4'),
('VEN015','Addison & Co','Ravi Chandran','9876500015','sales@addison.in','SIDCO','Chennai','Tamil Nadu','33AAACA1015A1Z5'),
('VEN016','Dormer Tools','Harish Kumar','9876500016','sales@dormer.com','Industrial Area','Pune','Maharashtra','27AAACD1016A1Z6'),
('VEN017','Totem Tools','Nitin Shah','9876500017','sales@totem.com','Industrial Estate','Ahmedabad','Gujarat','24AAACT1017A1Z7'),
('VEN018','YG-1 India','Sathish Kumar','9876500018','sales@yg1.com','Industrial Estate','Bengaluru','Karnataka','29AAACY1018A1Z8'),
('VEN019','Miranda Tools','Venkatesh','9876500019','sales@miranda.com','Industrial Area','Nashik','Maharashtra','27AAACM1019A1Z9'),
('VEN020','Klingspor India','Kishore B','9876500020','sales@klingspor.com','Industrial Estate','Chennai','Tamil Nadu','33AAACK1020A1Z0'),
('VEN021','Siemens Ltd','Anand Kumar','9876500021','sales@siemens.com','Guindy','Chennai','Tamil Nadu','33AAACS1021A1Z1'),
('VEN022','Schneider Electric India','Prakash R','9876500022','sales@se.com','Mahindra World City','Chennai','Tamil Nadu','33AAACS1022A1Z2'),
('VEN023','ABB India Ltd','Vinod Kumar','9876500023','sales@abb.com','Peenya','Bengaluru','Karnataka','29AAACA1023A1Z3'),
('VEN024','Finolex Cables','Bharath Kumar','9876500024','sales@finolex.com','Industrial Area','Pune','Maharashtra','27AAACF1024A1Z4'),
('VEN025','Crompton Greaves','Ashwin Kumar','9876500025','sales@crompton.com','Industrial Estate','Mumbai','Maharashtra','27AAACC1025A1Z5'),
('VEN026','Hilti India','Saravanan','9876500026','sales@hilti.com','OMR','Chennai','Tamil Nadu','33AAACH1026A1Z6'),
('VEN027','Groz Engineering','Balamurugan','9876500027','sales@groz.com','Industrial Estate','Faridabad','Haryana','06AAACG1027A1Z7'),
('VEN028','Loctite India','Siva Kumar','9876500028','sales@loctite.com','Industrial Area','Pune','Maharashtra','27AAACL1028A1Z8'),
('VEN029','CRC Industries','Raghu','9876500029','sales@crc.com','Industrial Area','Hyderabad','Telangana','36AAACC1029A1Z9'),
('VEN030','INGCO Tools','Ganesh Kumar','9876500030','sales@ingco.com','Industrial Estate','Coimbatore','Tamil Nadu','33AAACI1030A1Z0'),
('VEN031','Sri Balaji Industrial Supplies','Murugan','9876500031','sales@sri-balaji.com','SIDCO','Trichy','Tamil Nadu','33AAAAS1031A1Z1'),
('VEN032','Premier Tools & Hardware','Senthil','9876500032','sales@premiertools.com','Industrial Area','Salem','Tamil Nadu','33AAAAP1032A1Z2'),
('VEN033','Vijaya Engineering Suppliers','Kannan','9876500033','sales@vijayaengg.com','Industrial Estate','Madurai','Tamil Nadu','33AAAAV1033A1Z3'),
('VEN034','Universal Industrial Traders','Manikandan','9876500034','sales@universal.com','Industrial Area','Erode','Tamil Nadu','33AAAAU1034A1Z4'),
('VEN035','Southern Bearings House','Prabhu','9876500035','sales@southernbearings.com','Industrial Estate','Coimbatore','Tamil Nadu','33AAAAS1035A1Z5'),
('VEN036','Precision Tool Centre','Sundar','9876500036','sales@precisiontool.com','Industrial Area','Trichy','Tamil Nadu','33AAAAP1036A1Z6'),
('VEN037','Industrial Safety Solutions','Mahesh','9876500037','sales@safetysolutions.com','SIDCO','Chennai','Tamil Nadu','33AAAAI1037A1Z7'),
('VEN038','Modern Fasteners','Kumaravel','9876500038','sales@modernfasteners.com','Industrial Area','Hosur','Tamil Nadu','33AAAAM1038A1Z8'),
('VEN039','Quality Engineering Products','Hari','9876500039','sales@qualityengg.com','Industrial Estate','Vellore','Tamil Nadu','33AAAAQ1039A1Z9'),
('VEN040','Prime Industrial Corporation','Muthu','9876500040','sales@primeindustrial.com','Industrial Area','Tiruppur','Tamil Nadu','33AAAAP1040A1Z0'),
('VEN041','Alpha Industrial Suppliers','Ravi','9876500041','sales@alpha.com','Industrial Area','Karur','Tamil Nadu','33AAAAA1041A1Z1'),
('VEN042','Delta Engineering Solutions','Arul','9876500042','sales@deltaengg.com','Industrial Estate','Trichy','Tamil Nadu','33AAAAD1042A1Z2'),
('VEN043','National Industrial Agencies','John','9876500043','sales@national.com','Industrial Area','Chennai','Tamil Nadu','33AAAAN1043A1Z3'),
('VEN044','Techno Tools India','Sathya','9876500044','sales@technotools.com','SIDCO','Coimbatore','Tamil Nadu','33AAAAT1044A1Z4'),
('VEN045','Sai Industrial Enterprises','Ramesh','9876500045','sales@saiindustrial.com','Industrial Area','Madurai','Tamil Nadu','33AAAAS1045A1Z5'),
('VEN046','Elite Engineering Stores','Selvam','9876500046','sales@eliteengg.com','Industrial Estate','Salem','Tamil Nadu','33AAAAE1046A1Z6'),
('VEN047','Victory Hardware Mart','Baskar','9876500047','sales@victoryhardware.com','Industrial Area','Chennai','Tamil Nadu','33AAAAV1047A1Z7'),
('VEN048','Supreme Industrial Traders','Dharan','9876500048','sales@supremeindustrial.com','Industrial Estate','Trichy','Tamil Nadu','33AAAAS1048A1Z8'),
('VEN049','Classic Engineering Corporation','Suresh','9876500049','sales@classicengg.com','Industrial Area','Coimbatore','Tamil Nadu','33AAAAC1049A1Z9'),
('VEN050','Global Industrial Solutions','Vignesh','9876500050','sales@globalindustrial.com','Industrial Estate','Chennai','Tamil Nadu','33AAAAG1050A1Z0');

select count(*) from vendors;
select * from vendors;

-- ==========================================================
-- Insert Data: Customers (Batch 1)
-- ==========================================================

INSERT INTO customers
(customer_id, customer_name, contact_person, phone, email, address, city, state, gst_number)
VALUES

('CUS001','BHEL Trichy','Ramesh Kumar','9123400001','purchase@bhel.in','Kailasapuram','Trichy','Tamil Nadu','33AAACB2001A1Z1'),
('CUS002','Ashok Leyland Ltd','Suresh Babu','9123400002','purchase@ashokleyland.com','Industrial Estate','Hosur','Tamil Nadu','33AAACA2002A1Z2'),
('CUS003','TVS Motor Company','Prakash','9123400003','purchase@tvsmotor.com','Industrial Area','Hosur','Tamil Nadu','33AAACT2003A1Z3'),
('CUS004','Hyundai Motor India','Karthik','9123400004','purchase@hyundai.com','Sriperumbudur','Chennai','Tamil Nadu','33AAACH2004A1Z4'),
('CUS005','Caterpillar India','Arun','9123400005','purchase@cat.com','Thiruvallur','Chennai','Tamil Nadu','33AAACC2005A1Z5'),
('CUS006','Saint-Gobain India','Vinod','9123400006','purchase@saint-gobain.com','Sriperumbudur','Chennai','Tamil Nadu','33AAACS2006A1Z6'),
('CUS007','Apollo Tyres','Hari','9123400007','purchase@apollotyres.com','Industrial Area','Chennai','Tamil Nadu','33AAACA2007A1Z7'),
('CUS008','MRF Ltd','Venkatesh','9123400008','purchase@mrf.com','Tiruvottiyur','Chennai','Tamil Nadu','33AAACM2008A1Z8'),
('CUS009','Lucas TVS','Ganesh','9123400009','purchase@lucastvs.co.in','Padi','Chennai','Tamil Nadu','33AAACL2009A1Z9'),
('CUS010','Rane Group','Saravanan','9123400010','purchase@ranegroup.com','Velachery','Chennai','Tamil Nadu','33AAACR2010A1Z0'),

('CUS011','Wheels India Ltd','Balamurugan','9123400011','purchase@wheelsindia.com','Padi','Chennai','Tamil Nadu','33AAACW2011A1Z1'),
('CUS012','Sundaram Fasteners','Manoj','9123400012','purchase@sundram.com','Ambattur','Chennai','Tamil Nadu','33AAACS2012A1Z2'),
('CUS013','India Pistons Ltd','Ravi','9123400013','purchase@indiapistons.com','Padi','Chennai','Tamil Nadu','33AAACI2013A1Z3'),
('CUS014','Fenner India','Senthil','9123400014','purchase@fenner.com','Madurai Road','Madurai','Tamil Nadu','33AAACF2014A1Z4'),
('CUS015','TAFE Ltd','Muthukumar','9123400015','purchase@tafe.com','Sembiam','Chennai','Tamil Nadu','33AAACT2015A1Z5'),
('CUS016','Larsen & Toubro','Praveen','9123400016','purchase@larsentoubro.com','Mount Road','Chennai','Tamil Nadu','33AAACL2016A1Z6'),
('CUS017','JSW Steel','Naveen','9123400017','purchase@jsw.in','Industrial Estate','Salem','Tamil Nadu','33AAACJ2017A1Z7'),
('CUS018','Tata Steel Processing','Ajith','9123400018','purchase@tatasteel.com','Industrial Area','Chennai','Tamil Nadu','33AAACT2018A1Z8'),
('CUS019','Roca Bathroom Products','Sathish','9123400019','purchase@roca.in','Ranipet','Vellore','Tamil Nadu','33AAACR2019A1Z9'),
('CUS020','ZF Commercial Vehicle','Kishore','9123400020','purchase@zf.com','Industrial Area','Chennai','Tamil Nadu','33AAACZ2020A1Z0'),

('CUS021','Brakes India','Mahesh','9123400021','purchase@brakesindia.com','Padi','Chennai','Tamil Nadu','33AAACB2021A1Z1'),
('CUS022','TI Cycles','Kumar','9123400022','purchase@ticycles.com','Ambattur','Chennai','Tamil Nadu','33AAACT2022A1Z2'),
('CUS023','Bharat Forge','Deepak','9123400023','purchase@bharatforge.com','Industrial Area','Pune','Maharashtra','27AAACB2023A1Z3'),
('CUS024','Greaves Cotton','Dinesh','9123400024','purchase@greavescotton.com','Industrial Estate','Ranipet','Tamil Nadu','33AAACG2024A1Z4'),
('CUS025','Elgi Equipments','Mohan','9123400025','purchase@elgi.com','Singanallur','Coimbatore','Tamil Nadu','33AAACE2025A1Z5');

-- ==========================================================
-- Insert Data: Customers (Batch 2)
-- ==========================================================

INSERT INTO customers
(customer_id, customer_name, contact_person, phone, email, address, city, state, gst_number)
VALUES

('CUS026','LMW Ltd','Srinivasan','9123400026','purchase@lmwglobal.com','Perianaickenpalayam','Coimbatore','Tamil Nadu','33AAACL2026A1Z6'),
('CUS027','Roots Industries','Manivannan','9123400027','purchase@roots.co.in','SIDCO Industrial Estate','Coimbatore','Tamil Nadu','33AAACR2027A1Z7'),
('CUS028','Lakshmi Machine Works','Balaji','9123400028','purchase@lmw.co.in','MTP Road','Coimbatore','Tamil Nadu','33AAACL2028A1Z8'),
('CUS029','Shanthi Gears','Vijay Kumar','9123400029','purchase@shanthigears.com','Singanallur','Coimbatore','Tamil Nadu','33AAACS2029A1Z9'),
('CUS030','Texmo Industries','Prakash','9123400030','purchase@texmo.com','Peelamedu','Coimbatore','Tamil Nadu','33AAACT2030A1Z0'),

('CUS031','Trichy Engineering Works','Murugan','9123400031','purchase@trichyengg.com','Thuvakudi','Trichy','Tamil Nadu','33AAAAT2031A1Z1'),
('CUS032','Delta Engineering Industries','Karthikeyan','9123400032','purchase@deltaengg.com','SIDCO','Trichy','Tamil Nadu','33AAAAD2032A1Z2'),
('CUS033','Southern Fabricators','Senthil Kumar','9123400033','purchase@southernfab.com','Industrial Estate','Trichy','Tamil Nadu','33AAAAS2033A1Z3'),
('CUS034','Victory Engineering','Prabhu','9123400034','purchase@victoryengg.com','Industrial Area','Madurai','Tamil Nadu','33AAAAV2034A1Z4'),
('CUS035','Prime Tech Industries','Gopinath','9123400035','purchase@primetech.com','Industrial Estate','Salem','Tamil Nadu','33AAAAP2035A1Z5'),

('CUS036','Universal Engineering Solutions','Suresh','9123400036','purchase@ues.com','SIDCO','Coimbatore','Tamil Nadu','33AAAAU2036A1Z6'),
('CUS037','Sri Vignesh Industries','Arunkumar','9123400037','purchase@svindustries.com','Industrial Area','Erode','Tamil Nadu','33AAAAS2037A1Z7'),
('CUS038','Modern Engineering Corporation','Mohanraj','9123400038','purchase@modernengg.com','Industrial Estate','Karur','Tamil Nadu','33AAAAM2038A1Z8'),
('CUS039','Classic Industrial Products','Ravichandran','9123400039','purchase@classicindustrial.com','Industrial Area','Tiruppur','Tamil Nadu','33AAAAC2039A1Z9'),
('CUS040','Elite Manufacturing Pvt Ltd','Sathish','9123400040','purchase@elitemfg.com','SIDCO','Hosur','Tamil Nadu','33AAAAE2040A1Z0'),

('CUS041','National Engineering Enterprises','Bharath','9123400041','purchase@nationalengg.com','Industrial Estate','Vellore','Tamil Nadu','33AAAAN2041A1Z1'),
('CUS042','Supreme Industrial Systems','Kannan','9123400042','purchase@supremeindustrial.com','Industrial Area','Chennai','Tamil Nadu','33AAAAS2042A1Z2'),
('CUS043','Alpha Precision Components','Dinesh','9123400043','purchase@alphaprecision.com','Industrial Estate','Coimbatore','Tamil Nadu','33AAAAA2043A1Z3'),
('CUS044','Global Engineering Solutions','Harikrishnan','9123400044','purchase@globalengg.com','SIDCO','Madurai','Tamil Nadu','33AAAAG2044A1Z4'),
('CUS045','Techno Industrial Services','Vimal','9123400045','purchase@technoindustrial.com','Industrial Area','Chennai','Tamil Nadu','33AAAAT2045A1Z5'),

('CUS046','Precision Auto Components','Sarath','9123400046','purchase@precisionauto.com','Industrial Estate','Hosur','Tamil Nadu','33AAAAP2046A1Z6'),
('CUS047','Southern Machine Tools','Selvakumar','9123400047','purchase@smtools.com','SIDCO','Coimbatore','Tamil Nadu','33AAAAS2047A1Z7'),
('CUS048','Industrial Equipment Corporation','Raja','9123400048','purchase@iecorp.com','Industrial Area','Trichy','Tamil Nadu','33AAAAI2048A1Z8'),
('CUS049','Future Tech Engineering','Venkatesan','9123400049','purchase@futuretech.com','Industrial Estate','Chennai','Tamil Nadu','33AAAAF2049A1Z9'),
('CUS050','Royal Engineering Industries','Kishore','9123400050','purchase@royalengg.com','Industrial Area','Salem','Tamil Nadu','33AAAAR2050A1Z0');

select * from purchase_order_items;
describe items;
SELECT
    purchase_order_id,
    total_amount
FROM purchase_orders
LIMIT 10;
SELECT
    purchase_order_id,
    SUM(total_price) AS calculated_total
FROM purchase_order_items
GROUP BY purchase_order_id
LIMIT 10;
SELECT DATABASE();