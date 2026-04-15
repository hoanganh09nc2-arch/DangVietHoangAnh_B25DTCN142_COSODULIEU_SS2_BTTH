create table book (
	bookId char(5) primary key,
    nameBook varchar(200) not null,
    quantity int check(quantity >= 0),
    cost decimal(14, 2) default 5000
    );

select * from book;

alter table book
add days date;

create table borrowBook (
		borrowId int auto_increment primary key,
        bookId char(5) not null,
        borrowDate date default (current_date()),
        constraint fk_bookId foreign key(bookId) references book(bookId)
);
select * from borrowBook;