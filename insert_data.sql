use librarymanagement;
insert into authors(author_name) 
values('author');
insert into authors(author_name) 
values('author1');
insert into authors(author_name) 
values('author2');

insert into genres(genre_name)
values('genre1');
insert into genres(genre_name)
values('genre2');
insert into genres(genre_name)
values('genre3');

insert into users(username, email)
values('username1', 'username1@gmail.com');
insert into users(username, email)
values('username2', 'username2@gmail.com');
insert into users(username, email)
values('username3', 'username3@gmail.com');

insert into books(title, pubication_year, author_id, genre_id)
values('Title4', 1991, 1, 2);
insert into books(title, pubication_year, author_id, genre_id)
values('Title5', 1998, 2, 1);
insert into books(title, pubication_year, author_id, genre_id)
values('Title6', 2012, 3, 2);


insert into borrowed_books(book_id, user_id, borrow_date, return_date)
values(1, 1, '2024-10-12', '2025-12-25');
insert into borrowed_books(book_id, user_id, borrow_date, return_date)
values(2, 3, '2025-03-09', '2026-10-03');