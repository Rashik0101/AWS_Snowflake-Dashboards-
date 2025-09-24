 CREATE OR REPLACE STORAGE INTEGRATION PBI_Integration
  TYPE = EXTERNAL_STAGE
  STORAGE_PROVIDER = 'S3'
  ENABLED = TRUE
  STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::605793897432:role/powerbi.role'
  STORAGE_ALLOWED_LOCATIONS = ('s3://powerbi110.project/')
  COMMENT = 'Optional Comment'


  //description Integration Object
  desc integration PBI_Integration;

//drop integration PBI_Integration

--------------------------------------------
//drop database PowerBI

CREATE database PowerBI;

create schema PBI_Data;

create table PBI_Dataset (
Year int,	Location string,	Area	int,
Rainfall	float, Temperature	float, Soil_type string,
Irrigation	string, yeilds	int,Humidity	float,
Crops	string,price	int,Season string



);

select * from PBI_Dataset;

//drop database test;

create stage PowerBI.PBI_Data.pbi_stage
url = 's3://powerbi110.project'
storage_integration = PBI_Integration

//desc stage s1

//drop stage s1;


copy into PBI_Dataset 
from @pbi_stage
file_format = (type=csv field_delimiter=',' skip_header=1 )
on_error = 'continue'

list @pbi_stage


select year,count(*) from PBI_Dataset group by year;


create table agriculture as 
select * from pbi_dataset;

select * from agriculture

update agriculture 
set rainfall = 1.1*rainfall;

update agriculture 
set area = 0.9*area;

select * from agriculture;

//year 2004-2009 - year1
//year 2010-2015 - year2
//year 2016-2019 - year3


ALTER TABLE agriculture
ADD year_group VARCHAR(50);

select * from agriculture

update agriculture
set year_group = 'y1'
where year>= 2004 and year <=2009;


update agriculture
set year_group = 'y2'
where year>=2010 and year <=2015;


update agriculture
set year_group = 'y3'
where year>=2016 and year <=2019;

select * from agriculture


ALTER TABLE agriculture
ADD rainfall_group nvarchar(50);

update agriculture 
set rainfall_group = 'High'
where rainfall >= 2800 and rainfall <=4103;


update agriculture 
set rainfall_group = 'Medium'
where rainfall >= 1200 and rainfall <=2800;


update agriculture 
set rainfall_group = 'Low'
where rainfall >= 255 and rainfall <=1200;

select * from agriculture