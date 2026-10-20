/*Create database week03;

use week03;

Create table hss_table1 (
	sno int,
    rollno int,
    sname char(60),
    cid char(15),
    cname char(60)
)

Create table hss_table02 (
	sno int,
    rollno int,
    sname char(60),
    cid char(15) primary key,
    cname char(60)
)


create table hss_table03 (
	sno int,
    rollno int,
    sname char(60),
    cid char(15),
    cname char(60)
)

alter table hss_table03 add primary key (rollno,cid);

truncate table hss_table1;
truncate table hss_table03;

Create table hss_table02 (
    cid char(15) primary key,
    cname char(60)
);

create table hss_table05 (
	sno int,
    rollno int primary key,
    sname char(60),
    cid char(15),
    cname char(60)
);
alter table hss_table05 add constraint fk_table05_cid foreign key(cid) references hss_table02(cid);
Create table hss_table03 (
    cid char(15),
    cname char(60)
);
Create table hss_table07 (
	sno int,
    rollno int primary key,
    sname char(60),
    cid char(15) ,
    cname char(60)
)
*/

alter table hss_table07 add constraint fk_hss_table07_cid foreign key(cid) references hss_table03(cid); 

 -- select * from hss_table02;
 -- select * from hss_table03;
