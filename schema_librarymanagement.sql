create schema if not exists `LibraryManagement`;
use `LibraryManagement`;
create table if not exists `authors`(
    author_id int auto_increment primary key,
    author_name varchar(50)
);
create table if not exists `genres`(
	genre_id int auto_increment primary key,
    genre_name varchar(100)
);
create table if not exists `books`(
	book_id int auto_increment primary key,
    title varchar(100),
    pubication_year year,
    author_id int,
    foreign key (author_id) references authors (author_id),
    genre_id int,
    foreign key (genre_id) references genres (genre_id)
);
create table if not exists `users` (
	user_id int auto_increment primary key,
    username varchar(100),
    email varchar(50)
);
create table if not exists `borrowed_books`(
	borrow_id int auto_increment primary key,
    book_id int,
    foreign key (book_id) references books (book_id),
    user_id int,
    foreign key (user_id) references users (user_id),
    borrow_date date,
    return_date date
);