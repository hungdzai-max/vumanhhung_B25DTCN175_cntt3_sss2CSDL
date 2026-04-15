create table book(
	book_id char(5) primary key,
    book_name varchar(200) not null ,
    quantity int check (quantity > 0),
    book_rent decimal(10,2) default 5000
    
);
alter table book
add date_of_entry date;
 CREATE TABLE borrow (
	 borrow_id INT AUTO_INCREMENT PRIMARY KEY,
     book_id CHAR(5),
     borrow_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (book_id) REFERENCES book(book_id)
);