package servlet;

import java.io.IOException;

import dao.MemberDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
    private MemberDAO memberDAO;

    @Override
    public void init() throws ServletException {
        memberDAO = new MemberDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        try {
            if ("login".equals(action)) {
                login(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/Login.jsp");
            }
        } catch (Exception e) {
            System.err.println("Error in LoginServlet: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void login(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = memberDAO.Login(username, password);

        if (role == null) {
            request.setAttribute("error", "Username or password is incorrect!");
            request.getRequestDispatcher("/Login.jsp").forward(request, response);
        }
        else if ("admin".equals(role)) {
            HttpSession session = request.getSession();
            session.setAttribute("role", role);
            session.setAttribute("username", username);
            response.sendRedirect(request.getContextPath() + "/ManagerHomeView.jsp");
        } 
        else {
            request.setAttribute("error", "Bạn cần tài khoản admin để tiếp tục!");
            request.getRequestDispatcher("/Login.jsp").forward(request, response);
        }
    }
}
