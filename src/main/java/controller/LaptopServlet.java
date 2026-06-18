package controller;

import dao.LaptopDAO;
import model.Laptop;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.Calendar;
import java.util.List;

@WebServlet(name = "LaptopServlet", urlPatterns = {"/laptops"})
public class LaptopServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list"; // Mặc định là list
        }
        
        LaptopDAO dao = new LaptopDAO();
        
        switch (action) {
            case "create":
                // Task 7: Show Add new laptop page [cite: 73]
                request.getRequestDispatcher("create.jsp").forward(request, response);
                break;
            case "delete":
                // Task 12: Show delete confirmation page [cite: 93]
                int idToDelete = Integer.parseInt(request.getParameter("id"));
                Laptop laptopToDelete = dao.findById(idToDelete);
                request.setAttribute("laptop", laptopToDelete);
                request.getRequestDispatcher("delete.jsp").forward(request, response);
                break;
            case "list":
            default:
                // Task 3: Handle action list and forward to laptops.jsp [cite: 24]
                List<Laptop> laptops = dao.findAll();
                request.setAttribute("laptops", laptops);
                request.getRequestDispatcher("laptops.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        LaptopDAO dao = new LaptopDAO();

        if ("create".equals(action)) {
            // Task 8 & 9: Handle form submission and insert to DB [cite: 74, 76]
            try {
                String brand = request.getParameter("brand");
                String model = request.getParameter("model");
                int releaseYear = Integer.parseInt(request.getParameter("releaseYear"));
                double price = Double.parseDouble(request.getParameter("price"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));

                // Backend Validation (Task 10) [cite: 78]
                int currentYear = Calendar.getInstance().get(Calendar.YEAR);
                if (!brand.isEmpty() && !model.isEmpty() && releaseYear == currentYear && price > 0 && quantity >= 0) {
                    Laptop lap = new Laptop(0, brand, model, releaseYear, price, quantity);
                    dao.insert(lap);
                }
            } catch (Exception e) {
                // Xử lý lỗi ép kiểu nếu người dùng nhập linh tinh
                e.printStackTrace();
            }
            // Redirect to list page on success [cite: 76]
            response.sendRedirect(request.getContextPath() + "/laptops?action=list");
            
        } else if ("delete".equals(action)) {
            // Task 13: Process deletion and redirect [cite: 100]
            int id = Integer.parseInt(request.getParameter("id"));
            dao.delete(id);
            response.sendRedirect(request.getContextPath() + "/laptops?action=list");
        }
    }
}