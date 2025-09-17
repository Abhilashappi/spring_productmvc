<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Details</title>
    <link href="https://fonts.googleapis.com/css?family=Montserrat:700,400&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Montserrat', Arial, sans-serif;
            margin: 0;
            padding: 0;
            min-height: 100vh;

            /* Full page background using product image */
            background: url('${product.image}') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            position: relative;
        }

        /* Overlay for readability */
        body::before {
            content: "";
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0,0,0,0.5);
            z-index: 0;
        }

        .container {
            position: relative;
            z-index: 1;
            background-color: rgba(255,255,255,0.9);
            padding: 30px 20px;
            border-radius: 16px;
            text-align: center;
            max-width: 400px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.3);
        }

        h1 {
            color: #d84315;
            margin-bottom: 16px;
        }

        h2 {
            color: #333;
            margin: 10px 0;
        }

        h3 {
            color: #555;
            margin: 10px 0;
            font-weight: normal;
        }

        .price {
            margin-top: 12px;
            font-size: 1.4rem;
            font-weight: bold;
            color: #d84315;
        }

        /* Small product image inside container */
        .product-img {
            width: 150px;
            height: 150px;
            object-fit: cover;
            border-radius: 12px;
            margin-bottom: 16px;
            border: 2px solid #d84315;
        }

        button {
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #d84315;
            color: #fff;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: background 0.3s;
        }

        button:hover {
            background-color: #bf360c;
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Small product image -->
        <img class="product-img" src="${product.image}" alt="${product.name}">
        <h1>${product.name}</h1>
        <h3>${product.description}</h3>
        <div class="price">Price: &#8377; ${product.price}</div>
        <a href="/productmvc/fetch"><button>Back</button></a>
    </div>
</body>
</html>
