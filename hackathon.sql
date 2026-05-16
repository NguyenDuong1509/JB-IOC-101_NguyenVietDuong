create database KTCK;

CREATE TABLE Patients (
patient_id varchar(5) not null primary key,
patient_full_name varchar(100) not null,
patient_email varchar(100) not null,
patient_phone varchar(15) not null,
patient_cccd varchar(20) not null
);

Create table Doctors (
doctor_id varchar(5) not null primary key,
doctor_name varchar(100) not null,
specialization varchar(100) not null,
consultation_fee decimal(10,2) not null
);

Create table Appointments (
appointment_id varchar(5) not null primary key,
patient_id varchar(5) not null,
doctor_id varchar(5) not null,
appointment_date date not null,
appointment_time time not null,
diagnosis varchar(255),
Foreign key (patient_id) references Patients(patient_id),
Foreign key (doctor_id) references Doctors(doctor_id)
);

Create table Payments (
payment_id varchar(5) not null primary key,
appointment_id varchar(5) not null,
payment_method varchar(50) not null,
payment_date Date not null,
amount decimal(10,2) not null,
Foreign key (appointment_id) references Appointments(appointment_id)
);

Insert into Patients (patient_id,patient_full_name,patient_email,patient_phone,patient_cccd) Values
('P001','Nguyễn Văn An','an.nguyen@gmail.com','0912345678','001234567890'),
('P002','Trần Thị Bình','binh.tran@gmail.com','0923456789','002345678901'),
('P003','Lê Hoàng Châu','chau.le@yahoo.com','0934567890','003456789012'),
('P004','Phạm Quốc Đạt','dat.pham@gmail.com','0945678901','004567890123'),
('P005','Võ Thanh Em','em.vo@gmail.com','0956789012','005678901234'),
('P006','Hoàng Minh Đức','duc.hoang@gmail.com','0967890123','006789012345'),
('P007','Đỗ Thị Hạnh','hanh.do@gmail.com','0978901234','007890123456'),
('P008','Bùi Gia Khang','khang.bui@yahoo.com','0989012345','008901234567');

Insert into Doctors(doctor_id,doctor_name,specialization,consultation_fee) Values
('D001','BS.Nguyễn Minh','Nội tổng quát',300000),
('D002','BS.Trần Hoa','Nhi khoa',350000),
('D003','BS.Lê Anh','Tim mạch',500000),
('D004','BS.Phạm Long','Da Liễu',400000),
('D005','BS.Võ Quang','Tai mũi họng',250000),
('D006','BS.Hoàng Sơn','Xương khớp',450000),
('D007','BS.Đặng Mai','Thần kinh',550000),
('D008','BS.Bùi Khánh','Mắt',320000);

Insert into Appointments(appointment_id,patient_id,doctor_id,appointment_date,appointment_time,diagnosis) Values
('A001','P001','D001','2025-06-10','08:00:00','Cảm cúm'),
('A002','P002','D002','2025-06-11','09:00:00','Sốt cao'),
('A003','P003','D003','2025-06-12','10:00:00','Đau tim'),
('A004','P004','D004','2025-06-13','14:00:00','Dị ứng da'),
('A005','P005','D005','2025-06-14','15:00:00','Viêm họng'),
('A006','P006','D006','2025-06-15','08:30:00','Đau khớp'),
('A007','P007','D007','2025-06-16','13:00:00','Đau đầu kéo dài'),
('A008','P008','D008','2025-06-17','16:00:00','Cận thị');

Insert into Payments(payment_id,appointment_id,payment_method,payment_date,amount) Values
('PM001','A001','Cash','2025-06-01',300000),
('PM002','A002','Credit Card','2025-06-02',350000),
('PM003','A003','Bank Transfer','2025-06-03',500000),
('PM004','A004','E-Wallet','2025-06-04',400000),
('PM005','A005','Cash','2025-06-05',250000),
('PM006','A006','Credit Card','2025-06-06',450000),
('PM007','A007','Bank Transfer','2025-06-07',550000),
('PM008','A008','E-Wallet','2025-06-08',320000);

--3
Update Doctors
Set consultation_fee =consultation_fee * 0.9
Where specialization = 'Nội tổng quát';

--4
Delete from Payments
Where payment_method = 'E-Wallet' AND amount < 500000;

--5
Select patient_id as "Mã BN",patient_full_name as "Họ tên",patient_email as "Email",patient_phone as "SĐT"
From Patients
Order by patient_full_name DESC;

--6
Select doctor_id as "Mã BS",doctor_name as "Họ tên BS",specialization as "Chuyên khoa",consultation_fee as "Phí khám"
From Doctors
Order by consultation_fee ASC;

--7
Select p.patient_full_name as "Họ tên BN",
	   d.doctor_name as "Họ tên BS",
	   a.appointment_date as "Ngày khám",
	   a.appointment_time as "Giờ khám"
From Appointments a
Join Patients p on a.patient_id = p.patient_id
Join Doctors d on a.doctor_id = d.doctor_id;

--8
Select p.patient_id as "Mã BN",
p.patient_full_name as "Họ tên BN",
pay.payment_method as "Phương thức thanh toán",
pay.amount as "Số tiền"
From Payments pay
Join Appointments a on pay.appointment_id = a.appointment_id
Join Patients p on a.patient_id = p.patient_id
Order by pay.amount ASC;

--9
Select patient_id,patient_full_name,patient_email,patient_phone,patient_cccd
from Patients
Order by patient_full_name DESC
Limit 3 offset 1;

--10
Select  p.patient_id,
	p.patient_full_name,
	Count(a.appointment_id) as "Số lịch khám"
	   
From Patients p
Join Appointments a on a.patient_id = p.patient_id
Group by p.patient_id,p.patient_full_name
Having Count(a.appointment_id) >= 2;

--11
Select  d.doctor_id,
	d.doctor_name,
	Count(Distinct a.patient_id) as "Số bệnh nhân"
	   
From Doctors d
Join Appointments a on a.doctor_id = d.doctor_id
Group by d.doctor_id,d.doctor_name
Having Count(Distinct a.patient_id) >3;

--12
Select  p.patient_id AS "Mã BN",
	p.patient_full_name AS "Họ tên BN",
	a.doctor_id as "Mã BS", 
	Sum(pay.amount) as "Tổng tiền"
	   
From Patients p
Join Appointments a on a.patient_id = p.patient_id
Join Payments pay on a.appointment_id = pay.appointment_id
Group by p.patient_id,p.patient_full_name,a.doctor_id
Having Sum(pay.amount) > 700000;

--13
Select patient_id,
patient_full_name,
patient_email,
patient_phone
From Patients
Where patient_full_name like '%Hoàng%' or
patient_email like '%@gmail.com'
Order by patient_full_name ASC;

--14
Select doctor_id,
doctor_name,
specialization,
consultation_fee
From Doctors 
Order by consultation_fee DESC
Limit 3 offset 3;

--15
Create View vw_UpcomingAppointments as
select p.patient_full_name AS "Họ tên BN",
d.doctor_name as "Họ tên BS",
a.appointment_date as "Ngày khám",
a.appointment_time as "Giờ khám",
a.diagnosis as "Chuẩn đoán"
from Appointments a
Join Patients p on a.patient_id = p.patient_id
Join Doctors d on a.doctor_id = d.doctor_id
Where a.appointment_date > '2025-06-01';

select * from vw_UpcomingAppointments

--16
Create View vw_HighPaymentPatients as
select p.patient_id AS "Mã BN",
p.patient_full_name AS "Họ tên BN",
pay.payment_id AS "Mã thanh toán",
pay.amount AS "Số tiền thanh toán"

from Patients p
Join Appointments a on a.patient_id = p.patient_id
Join Payments pay on a.appointment_id = pay.appointment_id
Where pay.amount > '350000';


select * from vw_HighPaymentPatients

--17
Create function fn_check_appointment_date()
returns trigger
as $$
Begin 
if NEW.appointment_date < current_date then 
Raise exception 'Ngày không hợp lệ';
end if;
return new;
end;
$$language plpgsql;

Create trigger tg_check_appointment_date
Before Insert on Appointments
For each row
Execute function fn_check_appointment_date();

--18
Create function fn_auto_payment()
returns trigger
as $$
declare
v_fee Decimal(10,2);
v_next_num int;
v_payment_id varchar(5);
Begin 
Select consultation_fee into v_fee
from Doctors
where doctor_id = new.doctor_id;

return new;
end;
$$language plpgsql;

--19
create procedure sp_add_patient (
p_patient_id varchar(5),
p_patient_full_name varchar(100),
p_patient_email varchar(100),
p_patient_phone varchar(15),
p_patient_cccd varchar(20)
)
Language plpgsql
as $$
begin 
Insert into Patients (
patient_id,patient_full_name,patient_email,patient_phone,patient_cccd)
values (p_patient_id,p_patient_full_name,p_patient_email,p_patient_phone,p_patient_cccd);
end;
$$;

--20
create procedure sp_cancel_appointment(
p_appointment_id varchar(5)
)
Language plpgsql
as $$
Begin 
Delete from Payments
Where appointment_id =p_appointment_id;

Delete from Appointments
Where appointment_id =p_appointment_id;
end;
$$;
