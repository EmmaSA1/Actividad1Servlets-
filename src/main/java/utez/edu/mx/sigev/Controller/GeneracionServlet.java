package utez.edu.mx.sigev.Controller;

import utez.edu.mx.sigev.Model.bean.GeneracionBean;
import utez.edu.mx.sigev.Model.dao.GeneracionDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "GeneracionServlet", value = "/GeneracionServlet")
public class GeneracionServlet extends HttpServlet {
    private GeneracionDao dao = new GeneracionDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<GeneracionBean> lista = dao.findAll();
        req.setAttribute("listaGeneraciones", lista);
        req.getRequestDispatcher("jsp/generaciones.jsp").forward(req, resp);
    }
}


