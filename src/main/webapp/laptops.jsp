<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <title>List of Laptops</title>
        <style>
            table {
                width: 80%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            th, td {
                border: 1px solid black;
                padding: 8px;
                text-align: left;
            }
            .low-stock {
                color: red;
                font-weight: bold;
            } /* Task 6 Constraint [cite: 36, 37] */
        </style>
    </head>
    <body>
        <h2>Our Laptops</h2>
        <a href="laptops?action=create">Add new laptop</a>
        <table id="laptop-table"> <thead>
                <tr>
                    <th>ID</th><th>Brand</th><th>Model</th><th>Release Year</th><th>Price</th><th>Quantity</th><th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="lap" items="${laptops}">
                    <tr class="laptop-row ${lap.quantity < 5 ? 'low-stock' : ''}">
                        <td>${lap.id}</td>
                        <td>${lap.brand}</td>
                        <td>${lap.model}</td>
                        <td>${lap.releaseYear}</td>
                        <td>$${lap.price}</td>
                        <td>${lap.quantity}</td>
                        <td>
                            <a href="laptops?action=delete&id=${lap.id}"><button>Delete</button></a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </body>
</html>