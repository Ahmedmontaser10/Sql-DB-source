
if not exists (select * from sys.databases where name = 'clinicDB')
begin
	create database [clinicDB]
end;

use clinicDB;


create table persons(

ID int primary key identity(1,1),
FullName nvarchar(100) not null,
DateOfBirth date null,
Gender char(1) not null 
constraint chk_gender check(Gender in ('M', 'F', 'm', 'f')),
ContactInfo int not null,
Address text null
)

create table ContactInfo(
ID int primary key identity(1,1),
PersonID int not null, foreign key(PersonID) references persons(ID),
Phone char(11) check(
						len(Phone) = 11
						AND LEFT(Phone,3) in ('010', '011', '012', '015')
					),
Email varchar(255) null unique
)

create table patients(

ID int primary key identity(1,1),
PersonID int not null, foreign key (PersonID) references persons(ID),
)

create table doctors(

ID int primary key identity(1,1),
PersonID int not null, foreign key (PersonID) references persons(ID),
specialization nvarchar(100)
)

create table AppointmentsStatues(
ID int primary key identity(1,1),
AppointmentStatuesName nvarchar(50)
)


create table appointments(
ID int primary key identity(1,1),
patientID int not null, foreign key(patientID) references patients(ID),
doctorID int not null, foreign key (doctorID) references doctors(ID),
AppointmentDateAndTime datetime not null,
AppointmentStatues int not null, foreign key(AppointmentStatues) references AppointmentsStatues(ID)
)

create table MedicalRecords(
ID int primary key identity(1,1),
patientID int not null, foreign key(patientID) references patients(ID),
doctorID int not null, foreign key (doctorID) references doctors(ID),
DescriptionOfVisit text null,
Diagnosis text null,
PrescribedMedication int not null,
notes text
)

create table Prescriptions(
ID int primary key identity(1,1),
MedicalRecordID int not null, foreign key(MedicalRecordID) references MedicalRecords(ID),
MedicationName nvarchar(100) not null,
dosage tinyint not null,
frequency tinyint not null,
StartDate date not null,
EndDate date not null,
SpecialInstruction text null
)

create table Payments(
ID int primary key identity(1,1),
patientID int not null, foreign key(patientID) references patients(ID),
AppointmentID int not null, foreign key(AppointmentID) references appointments(ID),
PaymentDate date not null,
PaymentMethod varchar(50) null,
PaymentAmount money not null,
notes text null
)