SELECT Movie_num, Movie_title, Price_code
FROM Movie
WHERE Movie_title LIKE 'R%';

SELECT Movie_num, Movie_title, Movie_cost, Movie_genre
FROM Movie
WHERE (Movie_genre = 'ACTION' OR Movie_genre = 'COMEDY')
  AND Movie_cost < 50
ORDER BY Movie_genre ASC;

SELECT Mem_num, Mem_Fname, Mem_Lname, Mem_street, Mem_state, Mem_balance
FROM Membership
WHERE Mem_state = 'TN'
  AND Mem_balance < 5
  AND Mem_street LIKE '%Avenue';

SELECT Movie_genre, AVG(Movie_cost) AS Avg_Cost
FROM Movie
GROUP BY Movie_genre;

SELECT Movie_title, Movie_genre, Price_description, Price_rentfee
FROM Movie
JOIN Price ON Movie.Price_code = Price.Price_code;

SELECT Movie_title, (Movie_cost / Price_rentfee) AS BreakEven_Rentals
FROM Movie
JOIN Price ON Movie.Price_code = Price.Price_code;

SELECT r.Rent_num, r.Rent_date, dr.Vid_num, m.Movie_title,
       dr.Detail_duedate, dr.Detail_return_date
FROM Rental r
JOIN DetailRental dr ON r.Rent_num = dr.Rent_num
JOIN Video v ON dr.Vid_num = v.Vid_num
JOIN Movie m ON v.Movie_num = m.Movie_num
WHERE dr.Detail_return_date IS NOT NULL
  AND dr.Detail_return_date > dr.Detail_duedate
ORDER BY r.Rent_num, m.Movie_title;

SELECT Movie_num, Movie_title, Movie_cost
FROM Movie
WHERE Movie_cost > 40;