create database sql_hackathon;
use sql_hackathon;

create table Patients(
	patient_id varchar(10) primary key,
    full_name varchar(100) not null,
    dob date not null,
    gender enum('Male','Female','Other'),
    phone varchar(15) not null unique,
    address varchar(200) not null
);

create table Doctors(
	doctor_id varchar(10) primary key,
    full_name varchar(100) not null,
    specialization varchar(50) not null,
    years_of_experience int check (years_of_experience >= 0),
    consultation_fee decimal(10,2) not null check (consultation_fee >= 0)
);

create table Appointments(
	appointment_id int auto_increment primary key,
    patient_id varchar(10),
    doctor_id varchar(10),
    appointment_date timestamp not null,
    status enum('Scheduled','Completed','Cancelled'),
    
    foreign key (patient_id) references Patients(patient_id),
    foreign key (doctor_id) references Doctors(doctor_id)
);

create table Payment(
	payment_id int auto_increment primary key,
    appointment_id int unique,
    payment_method varchar(50) not null,
    payment_date timestamp default (current_timestamp()),
    amount decimal(10,2) not null check (amount >= 0),
    
    foreign key (appointment_id) references Appointments(appointment_id)
);

insert into Patients(patient_id, full_name, dob, gender, phone, address) values
('P001', 'Nguyen Van An', '1995-03-15', 'Male', '0912345678', 'Hanoi, Vietnam'),
('P002', 'Tran Thi Binh', '1998-07-22', 'Female', '0923456789', 'Ho Chi Minh, Vietnam'),
('P003', 'Le Minh Chau', '2000-12-05', 'Other', '0934567890', 'Da Nang, Vietnam'),
('P004', 'Pham Hoang Duc', '1987-09-10', 'Male', '0945678901', 'Can Tho, Vietnam'),
('P005', 'Vu Thi Hoa', '1992-01-28', 'Female', '0956789012', 'Hai Phong, Vietnam');

insert into Doctors(doctor_id, full_name, specialization, years_of_experience, consultation_fee) values
('D001', 'Nguyen Van Minh', 'Nội', 10, 500.00),
('D002', 'Tran Thi Lan', 'Ngoại', 15, 700.00),
('D003', 'Le Hoang Nam', 'Nhi', 8, 400.00),
('D004', 'Pham Quang Huy', 'Tim mạch', 20, 900.00),
('D005', 'Vu Thi Mai', 'Da liễu', 5, 350.00),
('D006', 'Nguyen Thanh Tung', 'Thần kinh', 12, 800.00),
('D007', 'Do Minh Khoa', 'Chấn thương', 7, 450.00),
('D008', 'Bui Ngoc Anh', 'Sản khoa', 18, 850.00);

insert into Appointments(patient_id, doctor_id, appointment_date, status) values
('P001', 'D001', '2025-03-01 08:00:00', 'Completed'),
('P002', 'D002', '2025-03-01 09:30:00', 'Completed'),
('P003', 'D003', '2025-03-02 10:00:00', 'Scheduled'),
('P004', 'D004', '2025-03-02 14:00:00', 'Completed'),
('P005', 'D005', '2025-03-03 15:30:00', 'Cancelled');

-- Sửa dữ liệu từ đề bài vì trong Appointments không tồn tại id 7,9 (foreign key)
insert into Payment(appointment_id, payment_method, payment_date, amount) values
(1, 'Cash', '2025-03-01 08:45:00', 500.00),
(2, 'Credit Card', '2025-03-01 10:00:00', 700.00),
(3, 'Bank Transfer', '2025-03-02 15:00:00', 900.00),
(4, 'Credit Card', '2025-03-04 11:00:00', 700.00),
(5, 'Cash', '2025-03-05 14:00:00', 850.00);


-- 3. Cập nhật thông tin bệnh nhân. Viết câu lệnh thay đổi số điện thoại của bệnh nhân có
-- patient_id = 'P003' thành "0999888777".
update Patients set phone = '0999888777' 
where patient_id = 'P003';

-- 4. Thay đổi trạng thái bác sĩ. Bác sĩ có mã D001 vừa được thăng chức, hãy cập nhật
-- years_of_experience tăng thêm 1 và tăng consultation_fee lên 20%.

update Doctors set years_of_experience = years_of_experience + 1, 
consultation_fee = consultation_fee + (consultation_fee * 20/ 100 )
where doctor_id = 'D001';

-- 5. Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các bản ghi trong bảng
-- Appointments có trạng thái là "Cancelled" và lịch khám trước ngày "2025-03-01".

delete from Appointments 
where status = 'Cancelled' 
and appointment_date < '2025-03-01';

-- PHẦN 2: Truy vấn dữ liệu cơ bản
-- 6. Liệt kê danh sách các bác sĩ gồm: doctor_id, full_name, specialization có số năm
-- kinh nghiệm (years_of_experience) trên 5 năm.

select doctor_id, full_name, specialization 
from Doctors 
where years_of_experience > 5;

-- 7. Lấy thông tin patient_id, full_name, phone của những bệnh nhân có tên chứa từ
-- khóa "Nguyen".

select patient_id, full_name, phone 
from Patients 
where full_name like 'Nguyen%';

-- 8. Hiển thị danh sách tất cả các lịch hẹn gồm: appointment_id, appointment_date,
-- status. Kết quả sắp xếp theo ngày khám (appointment_date) tăng dần.

select appointment_id, appointment_date, status 
from Appointments
order by appointment_date asc;

-- 9. Lấy thông tin 3 bản ghi đầu tiên trong bảng Payments có phương thức thanh toán là
-- 'Cash'.

select * from Payment 
where payment_method = 'Cash'
limit 3;

-- 10. Hiển thị thông tin gồm mã bác sĩ (doctor_id) và tên bác sĩ (full_name) từ bảng
-- Doctors, bỏ qua 1 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (LIMIT và OFFSET).

select doctor_id, full_name 
from Doctors 
limit 3 offset 1;

--  PHẦN 3: Truy vấn dữ liệu nâng cao
-- 11. Hiển thị danh sách lịch hẹn gồm: appointment_id, patient_name (từ bảng Patients),
-- doctor_name (từ bảng Doctors) và status. Chỉ lấy những lịch hẹn có trạng thái là
-- 'Completed'.

select a.appointment_id, p.full_name, d.full_name 
from Appointments a
join Patients p on p.patient_id = a.patient_id
join Doctors d on a.doctor_id = d.doctor_id
where status = 'Completed';

-- 12. Liệt kê tất cả các bác sĩ trong hệ thống gồm: doctor_id, full_name và appointment_id
-- tương ứng. Kết quả phải bao gồm cả những bác sĩ chưa từng được đặt lịch khám nào.

select d.doctor_id, d.full_name, a.appointment_id 
from Doctors d
left join Appointments a on a.doctor_id = d.doctor_id;

-- 13. Tính tổng doanh thu (SUM(amount)) theo từng phương thức thanh toán
-- (payment_method). Kết quả hiển thị 2 cột: payment_method và Total_Revenue.

select payment_method, sum(amount) as Total_Revenue 
from Payment
group by payment_method;

-- 14. Thống kê số lượng lịch hẹn của mỗi bác sĩ. Hiển thị doctor_id, full_name và
-- Total_Appointments. Chỉ hiện những bác sĩ có từ 2 lịch hẹn trở lên.

select doctor_id, full_name, 
(select count(doctor_id) 
from Appointments 
where doctor_id = Doctors.doctor_id) 
as Total_Appointments
from Doctors
where (select count(doctor_id) 
from Appointments 
where doctor_id = Doctors.doctor_id) > 2;

-- 15. Lấy thông tin chi tiết các bác sĩ (doctor_id, full_name, consultation_fee) có phí khám
-- cao hơn phí khám trung bình của tất cả các bác sĩ.

select doctor_id, full_name, consultation_fee 
from Doctors
where consultation_fee >
(select avg(consultation_fee) 
from Doctors);

-- 	16. Hiển thị patient_id và full_name của những bệnh nhân đã từng khám tại chuyên
-- khoa 'Cardiology' (Tim mạch).

select patient_id, full_name 
from Patients 
where patient_id in
(select patient_id 
from Appointments 
where doctor_id =
(select doctor_id 
from Doctors 
where specialization = 'Tim mạch'));

-- 17. Hiển thị thông tin tổng hợp gồm: appointment_id, patient_name, doctor_name,
-- payment_method và amount.

select a.appointment_id, p.full_name, d.full_name, pm.payment_method, pm.amount 
from Appointments a
join Patients p on a.patient_id = p.patient_id
join Doctors d on a.doctor_id = d.doctor_id
join Payment pm on a.appointment_id = pm.appointment_id;
