SELECT title,price, 
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;

/*
- Tác dụng: Scalar Subquery trong SELECT trả về một giá trị đơn trị (duy nhất). Nó hoạt động như một hằng số được tính toán động.
- nó không yêu cầu GROUP BY ở câu lệnh chính. Điều này giúp chúng ta giữ lại được đầy đủ các dòng chi tiết 
(title, price) trong khi vẫn có thể thực hiện phép tính với dữ liệu tổng quan (AVG).
*/