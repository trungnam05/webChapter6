<%-- Đổi 'javax' thành 'jakarta' nếu bạn dùng Tomcat 10+ --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Thanks!</title>
    
    <link rel="stylesheet" href="styles/survey.css">
    
    <style>
        /* CSS này sẽ áp dụng cho trang thanks.jsp */
        body {
            width: 600px;
            margin: 30px auto; /* Căn giữa trang */
            padding: 30px;
            border: 1px solid #ddd;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        h1 {
            color: #006666; /* Màu xanh giống trang survey */
        }
        span {
            font-weight: bold;
            color: #333;
            min-width: 200px;
            display: inline-block; /* Giúp căn chỉnh đẹp hơn */
        }
        p {
            line-height: 1.8;
            border-bottom: 1px solid #f0f0f0; /* Ngăn cách các dòng */
            padding-bottom: 10px;
        }
    </style>
</head>
<body>
    <h1>Thanks for joining our email list</h1>
    
    <p>Here is the information that you entered:</p>
    
    <p><span>Name:</span> ${lastName} ${firstName}</p>
    <p><span>Email:</span> ${email}</p>
    <p><span>Date of Birth:</span> ${birthDate}</p>
    
    <hr>
    
    <form action="index.jsp" method="get">
    <input type="submit" value="Return">
    </form>

</body>
</html>