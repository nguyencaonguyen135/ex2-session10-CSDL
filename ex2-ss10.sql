create table patients (
    patient_id int auto_increment primary key,
    full_name varchar(100),
    phone varchar(20),
    age int,
    address varchar(255)
);

-- tạo procedure để chèn 500.000 dòng dữ liệu
delimiter //
create procedure seedpatients()
begin
    declare i int default 1;
    while i <= 500000 do
        insert into patients (full_name, phone, age, address)
        values (concat('patient ', i), concat('090', i), floor(rand()*100), 'ho chi minh city');
        set i = i + 1;
    end while;
end //
delimiter ;

-- gọi procedure để nạp dữ liệu (quá trình này có thể mất vài phút)
call seedpatients();

-- dùng explain để phân tích
explain select * from patients where phone = '090123456';

-- thực hiện truy vấn và ghi lại thời gian (thường sẽ chậm, > 3 giây)
select * from patients where phone = '090123456';

create index idx_phone on patients(phone);

-- dùng explain để kiểm tra (cột 'type' nên chuyển từ 'all' sang 'ref' hoặc 'const')
explain select * from patients where phone = '090123456';

-- thực hiện truy vấn và so sánh thời gian (thường sẽ gần như tức thì)
select * from patients where phone = '090123456';

delimiter //
create procedure testinsertspeed()
begin
    declare i int default 1;
    while i <= 1000 do
        insert into patients (full_name, phone, age, address)
        values ('new patient', concat('088', i), 30, 'hanoi');
        set i = i + 1;
    end while;
end //
delimiter ;

-- thực thi để đo thời gian khi bảng đã có index
call testinsertspeed();