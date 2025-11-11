package servlet;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Optional;

import dao.ClientDAO;
import dao.OrderDAO;
import dao.OrderDetailDAO;
import dao.StatClientByRevenueDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Client;
import model.Order;
import model.OrderDetail;
import model.StatClientByRevenue;

@WebServlet("/StatisticServlet")
public class StatisticServlet extends HttpServlet {
    private StatClientByRevenueDAO statClientDAO;
    private OrderDAO orderDAO;
    private ClientDAO clientDAO;
    private OrderDetailDAO orderDetailDAO;
    @Override
    public void init() throws ServletException {
    	statClientDAO = new StatClientByRevenueDAO();
        orderDAO = new OrderDAO();
        clientDAO = new ClientDAO();
        orderDetailDAO = new OrderDetailDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String action = request.getParameter("action");
        System.out.println("Action: " + action);
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("role") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }

        String role = (String) session.getAttribute("role");
        if (!"admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }
        if(action == null) {
        	RequestDispatcher dispatcher = request.getRequestDispatcher("/ManagerHomeView.jsp");
            dispatcher.forward(request, response);
            return;
        }
        try {
            switch (action) {
                case "goToManagerHome":
                    goToManagerHome(request, response);
                    break;
                case "goToStatisticView":
                    goToStatisticView(request, response);
                    break;
                case "viewClientStatistics":
                    viewClientStatistics(request, response);
                    break;
                case "viewClientDetail":
                    viewClientDetail(request, response);
                    break;
                case "viewOrderDetail":
                    viewOrderDetail(request, response);
                    break;
                default:
                    goToManagerHome(request, response);
                    break;
            }
        } catch (Exception e) {
            System.err.println("Error in StatisticServlet: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void goToManagerHome(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/ManagerHomeView.jsp");
        dispatcher.forward(request, response);
    }

    private void goToStatisticView(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("/StatisticView.jsp");
        dispatcher.forward(request, response);
    }

    private void viewClientStatistics(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        
        System.out.println("Start Date: " + startDateStr);
        System.out.println("End Date: " + endDateStr);
        
        // Parse dates
        SimpleDateFormat sdf = new SimpleDateFormat("MM/dd/yyyy");
        Date startDate = null;
        Date endDate = null;
        
        try {
            if (startDateStr != null && !startDateStr.isEmpty()) {
                startDate = sdf.parse(startDateStr);
            }
            if (endDateStr != null && !endDateStr.isEmpty()) {
                endDate = sdf.parse(endDateStr);
            }
        } catch (ParseException e) {
            System.err.println("Date parsing error: " + e.getMessage());
        }
        
        // Fetch client statistics data
        List<StatClientByRevenue> clients = statClientDAO.getStatisticInTime(startDate, endDate);
        
        // Convert dates to HTML date format (YYYY-MM-DD) for display
        String htmlStartDate = convertToHtmlDateFormat(startDateStr);
        String htmlEndDate = convertToHtmlDateFormat(endDateStr);
        
        request.setAttribute("clients", clients);
        request.setAttribute("startDate", htmlStartDate);
        request.setAttribute("endDate", htmlEndDate);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/StatisticView.jsp");
        dispatcher.forward(request, response);
    }

    private void viewClientDetail(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String clientId = request.getParameter("clientId");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        
        System.out.println("Client ID: " + clientId);
        System.out.println("Start Date: " +startDateStr);
        System.out.println("End Date: " + endDateStr);
        
        // Parse dates
        SimpleDateFormat sdf = new SimpleDateFormat("MM/dd/yyyy");
        Date startDate = null;
        Date endDate = null;
        
        try {
            if (startDateStr != null && !startDateStr.isEmpty()) {
                startDate = sdf.parse(startDateStr);
            }
            if (endDateStr != null && !endDateStr.isEmpty()) {
                endDate = sdf.parse(endDateStr);
            }
        } catch (ParseException e) {
            System.err.println("Date parsing error: " + e.getMessage());
        }
        
        // Fetch client details and orders
        Client client = clientDAO.getClientById(clientId);
        List<Order> orders = orderDAO.getOrderInTimeByClientId(clientId, startDate, endDate);
        
        // Convert dates to HTML date format (YYYY-MM-DD) for display
        String htmlStartDate = convertToHtmlDateFormat(startDateStr);
        String htmlEndDate = convertToHtmlDateFormat(endDateStr);
        for(Order x: orders) {
        	System.out.println(x.getId());
        }
        request.setAttribute("client", client);
        request.setAttribute("orders", orders);
        HttpSession session = request.getSession();
        session.setAttribute("orders", orders);
        request.setAttribute("tmpstartDate", htmlStartDate);
        request.setAttribute("tmpendDate", htmlEndDate);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("/ClientStatisticDetailView.jsp");
        dispatcher.forward(request, response);
    }

    private void viewOrderDetail(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String orderId = request.getParameter("orderId");
        
        System.out.println("Order ID: " + orderId);
        
        // Fetch order details
        //Order order = orderDAO.getOrderById(orderId);
        
        List<OrderDetail> orderDetails = orderDetailDAO.getOrderDetailsByOrderId(orderId);
        System.out.println(orderDetails.size());
        HttpSession session = request.getSession(false);
        List<Order> orders = (List<Order>) session.getAttribute("orders");
        for(Order x: orders) {
        	System.out.println("x:" + x.getId());
        }
        System.out.println("orders in session:" + orders.size());
	     // Dùng stream để tìm kiếm
	     Optional<Order> foundOrder = orders.stream()
	                                        .filter(o -> o.getId().equals(orderId))
	                                        .findFirst(); 
	
	     // Chỉ đặt attribute nếu tìm thấy order
	     foundOrder.ifPresent(order -> request.setAttribute("order", order));
	     System.out.println(foundOrder.get().getTotalPay());
	     request.setAttribute("orderDetails", orderDetails);
         RequestDispatcher dispatcher = request.getRequestDispatcher("/ClientOrderDetailView.jsp");
         dispatcher.forward(request, response);
    }
    
    /**
     * Convert date from MM/dd/yyyy format to YYYY-MM-DD format for HTML date input.
     * Handles null, empty, and attempts to parse YYYY-MM-DD as a fallback.
     * Returns current date in YYYY-MM-DD if all parsing fails.
     */
    private String convertToHtmlDateFormat(String dateStr) {
        SimpleDateFormat outputFormat = new SimpleDateFormat("yyyy-MM-dd");
        
        // Default date if input is null, empty, or unparseable
        String defaultHtmlDate = outputFormat.format(new Date()); // Current date in YYYY-MM-DD
        
        if (dateStr == null || dateStr.isEmpty()) {
            return defaultHtmlDate; // Return default if no input
        }
        
        try {
            // First, try to parse as MM/dd/yyyy (expected format from frontend)
            SimpleDateFormat inputFormat = new SimpleDateFormat("MM/dd/yyyy");
            Date date = inputFormat.parse(dateStr);
            return outputFormat.format(date);
        } catch (ParseException e) {
            System.err.println("Date conversion error (MM/dd/yyyy parse failed): " + e.getMessage() + " for input: " + dateStr);
            // If parsing MM/dd/yyyy fails, it might be because dateStr is already YYYY-MM-DD
            // Try parsing as YYYY-MM-DD as a fallback
            try {
                SimpleDateFormat inputFormatFallback = new SimpleDateFormat("yyyy-MM-dd"); // Try YYYY-MM-DD format
                Date date = inputFormatFallback.parse(dateStr);
                return outputFormat.format(date); // Convert to YYYY-MM-DD
            } catch (ParseException e2) {
                System.err.println("Fallback date conversion error (YYYY-MM-DD parse failed): " + e2.getMessage() + " for input: " + dateStr);
                return defaultHtmlDate; // Return default if all parsing fails
            }
        }
    }
}
