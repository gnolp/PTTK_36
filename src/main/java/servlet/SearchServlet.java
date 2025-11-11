package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import dao.GoodsDAO;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Goods;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {
	private GoodsDAO goodsDAO;

    @Override
    public void init() throws ServletException {
        goodsDAO = new GoodsDAO();
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String action = request.getParameter("action");
		System.out.println(action);
		try {
			switch (action) {
				case "goToResultSearchView":
					response.sendRedirect("resultSearchView.jsp");
					break;
				case "details":
					showProductDetail(request, response);
                    break;
				case "search":
					searchProductByKeyword(request, response);
					break;
				default:
					break;
			}
		} catch (Exception e) {
			System.err.println(e);
		}
			
	}
	private void searchProductByKeyword(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String key = request.getParameter("keyword");
		System.out.println(key);
		
		List<Goods> goods = goodsDAO.getGoodsByKeyword(key);
		for(Goods x: goods) {
			System.out.println(x.getName());
		}
		request.setAttribute("results", goods);
		request.setAttribute("key", key);
        request.getRequestDispatcher("/resultSearchView.jsp").forward(request, response);

	}
    private void showProductDetail(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect("error.jsp");
            return;
        }

        Goods product = goodsDAO.getDetailGoodsByGoodsId(idParam);

  
        request.setAttribute("product", product);

        
        RequestDispatcher dispatcher = request.getRequestDispatcher("detailView.jsp");
        dispatcher.forward(request, response);
    }
}
