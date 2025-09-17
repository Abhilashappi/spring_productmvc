<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Fetch Product Details</title>
    <link href="https://fonts.googleapis.com/css?family=Montserrat:700,400&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Montserrat', Arial, sans-serif;
            background: linear-gradient(135deg, #fff5e6 0%, #ffe0e0 100%);
            margin: 0;
            padding: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            background: #fff;
            padding: 30px 40px;
            border-radius: 16px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            text-align: center;
            max-width: 400px;
        }
        h1 {
            color: #d84315;
            margin-bottom: 24px;
        }
        input {
            width: 80%;
            padding: 10px;
            font-size: 1rem;
            border-radius: 8px;
            border: 1px solid #ccc;
            margin-bottom: 16px;
        }
        button {
            padding: 10px 20px;
            background-color: #d84315;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: background 0.2s;
        }
        button:hover {
            background-color: #bf360c;
        }
        .back-button {
            margin-top: 16px;
            background-color: #888;
        }
        .back-button:hover {
            background-color: #555;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Fetch Product Details By ID</h1>
        <form action="/productmvc/fetch" method="post">
            <input type="number" name="id" placeholder="Enter Product ID" required><br>
            <button type="submit">Submit</button>
        </form>
        <a href="/productmvc"><button class="back-button">Back</button></a>
    </div>
</body>
</html>
