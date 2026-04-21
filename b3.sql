-- thiết lập i/O ta thấy : với count(*) ra dữ nguyên còn trong hàm sum() ta truyền vào cho nó một cái case when kết hợp để đếm được số lượng status = 'CANCELLED' ta cho nó là 1 còn nếu không cho nó là 0 , khi đó sum sẽ tính tông  các giá trị là 1 rồi đưa ra tổngg kết quả
-- tiếp đến ra dùng group by để gộp du3wx liệu theo id , cuối cùng dùng having để xét điều kiện theo id  
-- code : 


select count(*) , user_id , sum( case when status = 'CANCELLED' THEN '1' else '0' end ) as cancelled_total 
from orders
group by user_id
having 
count(*) >= 10 and  sum( case when status = 'CANCELLED' THEN '1' else '0' end );

