<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
<style>
    /* Full-screen 3D background using a gradient and perspective effect */
    body {
        margin: 0;
        padding: 0;
        height: 100vh;
        font-family: 'Arial', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #6a11cb, #2575fc);
        perspective: 1000px;
        overflow: hidden;
        color: #fff;
    }

    /* Container with 3D transform */
    .container {
        text-align: center;
        background: rgba(0, 0, 0, 0.5);
        padding: 50px 80px;
        border-radius: 20px;
        box-shadow: 0 15px 35px rgba(0,0,0,0.5);
        transform: rotateX(10deg) rotateY(-5deg);
        transition: transform 0.5s;
    }

    .container:hover {
        transform: rotateX(0deg) rotateY(0deg);
    }

    h1 {
        margin: 10px 0;
    }

    .message {
        font-size: 1.2em;
        margin: 10px 0;
    }

    .message.success {
        color: #00ff7f;
    }

    .message.failure {
        color: #ff4500;
    }

    /* Button styles */
    .btn {
        display: inline-block;
        margin: 15px 10px;
        padding: 15px 35px;
        font-size: 1.1em;
        font-weight: bold;
        color: #fff;
        background: linear-gradient(45deg, #ff6a00, #ee0979);
        border: none;
        border-radius: 10px;
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        text-decoration: none;
    }

    .btn:hover {
        transform: translateY(-5px) scale(1.05);
        box-shadow: 0 10px 25px rgba(0,0,0,0.5);
    }

    a {
        text-decoration: none;
    }
</style>
</head>
<body>
    <div class="container">
        <h1>Product hub</h1>
        <div class="message success">${success}</div>
        <div class="message failure">${failure}</div>
        
        <a href="/productmvc/insert" class="btn">Create</a>
        <a href="/productmvc/fetch" class="btn">Read</a>
        <a href="/productmvc/update" class="btn">Update</a>
        <a href="/productmvc/delete" class="btn">Delete</a>
    </div>
</body>
</html>
