-- Uppgift 2
drop database if exists vetclinic;
create database vetclinic;
use vetclinic;

create table owner (
                       owner_id int auto_increment primary key,
                       owner_name varchar(100),
                       owner_phone varchar(20)
);

create table pet (
                     pet_id int auto_increment primary key,
                     pet_name varchar(50),
                     species varchar(50),
                     owner_id int,
                     foreign key (owner_id) references owner(owner_id)
);

create table visit (
                       visit_id int auto_increment primary key,
                       visit_date date,
                       diagnosis varchar(255),
                       fee int,
                       pet_id int,
                       foreign key (pet_id) references pet(pet_id)
);

-- Uppgift 3
insert into owner(owner_name, owner_phone)
values
    ('Anna Berg', '0701111111'),
    ('Erik Holm', '0702222222'),
    ('Sara Lind', '0703333333'),
    ('Pe Ve', '0704444444');

insert into pet(pet_name, species, owner_id)
values
    ('Rex', 'Hund', 1),
    ('Misse', 'Katt', 1),
    ('Bella', 'Hund', 2),
    ('Pelle', 'Kanin', 3),
    ('Carl', 'Sengångare', 4);

insert into visit(visit_date, diagnosis, fee, pet_id)
values
    ('2026-01-10', 'Vaccination', 450, 1),
    ('2026-03-02', 'Kloklippning', 150, 1),
    ('2026-02-14', 'Öroninflammation', 600, 2),
    ('2026-01-20', 'Hälta', 800, 3),
    ('2026-04-05', 'Kontroll', 300, 3),
    ('2026-02-28', 'Tandkontroll', 350, 4),
    ('2026-12-15', 'Beteendeterapi', 1200, 5);

-- Del B

-- Uppgift 4
alter table pet
modify column pet_name varchar(255) not null;

alter table owner
add unique (owner_phone);

alter table visit
add check (fee >= 0);

-- Uppgift 5
update pet
set pet_name = null
where owner_id = 1;
-- [23000][1048] Column 'pet_name' cannot be null

update pet
set owner_id = 30
where pet_id = 1;
-- [23000][1452] Cannot add or update a child row:
-- a foreign key constraint fails (`vetclinic`.`pet`,
-- CONSTRAINT `pet_ibfk_1` FOREIGN KEY (`owner_id`)
-- REFERENCES `owner` (`owner_id`))

-- Uppgift 6
start transaction;
insert into owner(owner_name, owner_phone)
values
    ('Lena Björk', '0705555555');

update pet
set owner_id = 5
where pet_id = 1;
commit;

select * from owner;