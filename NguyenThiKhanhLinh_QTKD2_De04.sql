CREATE DATABASE HospitalManagement;
 USE HospitalManagement;
 
 CREATE TABLE Patients(
	Patient_id VARCHAR(10) PRIMARY KEY,
	Patient_FullName VARCHAR(100) NOT NULL,
	Patient_DOB DATE,
	Patient_Gender ENUM('Nam', 'Nu') default('Nam'),
	Patient_PhoneNumber VARCHAR(15) unique
    );
    
create table Doctors(
	Doct_id VARCHAR(10) primary key,
	Doct_FullName VARCHAR(100) not null,
	Doct_Specialization VARCHAR(50),
	Doct_YearsOfExperience INT
);

create table MedicalRecords(
	Patient_id VARCHAR(10), 
	Doct_id VARCHAR(10), 
	Medical_ExamDate DATE,
	Medical_Diagnosis VARCHAR(255),
	Medical_Fee DECIMAL(10, 2),
	primary key (Patient_id,Doct_id) ,
	foreign key (Patient_id) references patients(Patient_id),
	foreign key (Doct_id) references Doctors(Doct_id)
);

/* thêm dữ liệu vào bảng */
 
insert into patients 
values ('BN01', 'Nguyen Van An', '1990-01-01', 'Nam', '0901111111'),
	('BN02', 'Tran Thi Binh', '1995-05-05', 'Nu', '0902222222'),
	('BN03', 'Le Van Cuong', '1985-08-20', 'Nam', '0903333333'),
    ('BN04', 'Pham Thi Dung', '2000-12-10', 'Nu', '0904444444'),
	('BN05', 'Hoang Van Em', '1998-02-28', 'Nam', '0905555555');

insert into Doctors
values ('BS01', 'Dr. House', 'Noi Khoa', 10),
	('BS02', 'Dr. Strange', 'Ngoai Khoa', 15),
	('BS03', 'Dr. Watson', 'Nhi Khoa', 5);
    
insert into MedicalRecords
values ('BN01', 'BS01', '2023-05-01', 'Viem Hong', 500.00),
	('BN01', 'BS02', '2023-05-05', 'Gay Xuong', 1500.00),
	('BN02', 'BS01', '2023-06-10', 'Cam Cum', 300.00),
	('BN02', 'BS03', '2023-06-12', 'Sot Xuat Huyet', 800.00),
	('BN03', 'BS02', '2023-07-01', 'Dau Ruot Thua', 2000.00),
	('BN04', 'BS01', '2023-07-05', 'Dau Dau', 400.00),
	('BN05', 'BS01', '2023-07-10', 'Roi loan tieu hoa', 450.00);
    
/* bai 3*/
/*Cập nhật số năm kinh nghiệm (YearsOfExperience) của bác sĩ 'BS01' thành 12 năm.*/
update Doctors
set Doct_YearsOfExperience = 12
where Doct_id = 'BS01';

/*Sửa chẩn đoán (Diagnosis) của bệnh nhân 'BN01' khám với bác sĩ 'BS02' thành 'Gay Xuong Tay'.*/
update MedicalRecords
set Medical_Diagnosis = 'Gay Xuong Tay'
where Doct_id = 'BS02' and Patient_id = 'BN01';
 
 /*Xóa hồ sơ khám bệnh của bệnh nhân 'BN05' khám với bác sĩ 'BS01'.*/
delete from MedicalRecords
where Doct_id = 'BS01' and Patient_id = 'BN05';

/*bai 4*/
/*Lấy ra danh sách bệnh nhân (PatientId, FullName, DOB) có giới tính là 'Nam'.*/

select patient_id, Patient_FullName, Patient_DOB
from patients
where Patient_Gender like 'Nam';

/*Lấy ra danh sách các bác sĩ (DoctorId, FullName, Specialization) thuộc chuyên khoa 'Noi Khoa'.*/

select Doct_Id, Doct_FullName, Doct_Specialization
from doctors
where Doct_Specialization = 'Noi Khoa';

/*Lấy ra danh sách các lượt khám bệnh (PatientId, DoctorId, Fee) có chi phí khám lớn hơn 1000.*/

select Patient_id,Doct_id,Medical_Fee
from MedicalRecords
where Medical_Fee>1000;

/*Tìm các bệnh nhân có FullName chứa chữ "Thi".*/
select *
from patients 
where Patient_FullName like '%Thi%';

/*Lấy ra danh sách các lượt khám bệnh, sắp xếp theo chi phí (Fee) giảm dần.*/

select *
from MedicalRecords
order by Medical_Fee desc;

/*Lấy ra thông tin của bác sĩ có ít kinh nghiệm nhất.*/

select min(Doct_YearsOfExperience) as lessYearsOfExperience
from doctors;

/*bài 5 */
/*Đếm số lượng bệnh nhân theo từng năm sinh. Hiển thị: DOB, SoLuong.*/

select Patient_DOB,count(Patient_DOB) as quantity
from patients
group by Patient_DOB;

/*Tính tổng doanh thu mà từng bác sĩ đã mang lại (Dựa trên bảng MedicalRecords, nhóm theo DoctorId).*/

select doct_id,sum(Medical_Fee) as total
from MedicalRecords
group by Doct_id;

/* Liệt kê những bác sĩ (DoctorId) đã khám cho ít nhất 2 bệnh nhân.*/

select doct_id,count(*) as numbers
from MedicalRecords
group by doct_id
having numbers>=2;



