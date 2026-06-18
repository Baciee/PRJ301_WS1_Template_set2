<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Confirm Delete</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f4f6f8;
                margin: 0;
                padding: 40px;
                display: flex;
                justify-content: center;
            }
            .container {
                background-color: #ffffff;
                padding: 40px;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.05);
                width: 100%;
                max-width: 450px;
                text-align: center;
            }
            h2 {
                margin-top: 0;
                color: #333;
                font-weight: 500;
                font-size: 28px;
            }
            p {
                color: #555;
                font-size: 15px;
                margin-bottom: 25px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 30px;
            }
            td {
                padding: 12px;
                border-bottom: 1px solid #dee2e6;
                text-align: left;
                color: #333;
            }
            td:first-child {
                font-weight: bold;
                width: 35%;
            }
            .btn {
                padding: 10px 20px;
                border: none;
                border-radius: 6px;
                font-size: 15px;
                cursor: pointer;
                text-decoration: none;
                display: inline-block;
            }
            .btn-danger {
                background-color: #dc3545;
                color: white;
            }
            .btn-danger:hover {
                background-color: #bb2d3b;
            }
            .btn-secondary {
                background-color: #6c757d;
                color: white;
                margin-left: 10px;
            }
            .btn-secondary:hover {
                background-color: #5c636a;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Confirm Delete</h2>
            <p>Are you sure you want to delete this laptop?</p>

            <table>
                <tr>
                    <td>ID</td>
                    <td>${laptop.id}</td>
                </tr>
                <tr>
                    <td>Brand</td>
                    <td>${laptop.brand}</td>
                </tr>
                <tr>
                    <td>Model</td>
                    <td>${laptop.model}</td>
                </tr>
                <tr>
                    <td>Price</td>
                    <td>$${laptop.price}</td>
                </tr>
            </table>

            <form action="laptops?action=delete" method="POST">
                <input type="hidden" name="id" value="${laptop.id}">
                <button type="submit" class="btn btn-danger">Yes, Delete</button>
                <a href="laptops?action=list" class="btn btn-secondary">Cancel</a>
            </form>
        </div>
    </body>
</html>