create database aerotaxi;
go
use aerotaxi;
go

CREATE LOGIN aerotaxi_login WITH PASSWORD = 'Password123';
CREATE USER aerotaxi_user FOR LOGIN aerotaxi_login;
GRANT INSERT, UPDATE, DELETE, SELECT
    ON DATABASE::aerotaxi TO aerotaxi_user;
GO

create table airports
    (
    id int primary key identity,
    latitude float not null,
    longtitude float not null,
    landing_pads int not null,
    charger int not null
    );
