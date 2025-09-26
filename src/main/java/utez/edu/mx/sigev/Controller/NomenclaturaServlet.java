package utez.edu.mx.sigev.Controller;

import utez.edu.mx.sigev.Model.bean.GeneracionBean;
import utez.edu.mx.sigev.Model.bean.NomenclaturaBean;
import utez.edu.mx.sigev.Model.dao.GeneracionDao;
import utez.edu.mx.sigev.Model.dao.NomenclaturaDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "NomenclaturaServlet", value = "/NomenclaturaServlet")
public class NomenclaturaServlet extends HttpServlet {
    private NomenclaturaDao dao = new NomenclaturaDao();
    private GeneracionDao genDao = new GeneracionDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idGenStr = req.getParameter("idGeneracion");
        String idNomStr = req.getParameter("idNomenclatura");
        String nuevo = req.getParameter("nuevo");

        if (idNomStr != null && !idNomStr.isEmpty()) {
            // Editar nomenclatura
            int idNom = Integer.parseInt(idNomStr);
            NomenclaturaBean n = dao.findById(idNom);
            req.setAttribute("nomenclatura", n);
            req.getRequestDispatcher("/jsp/formNomenclatura.jsp").forward(req, resp);

        } else if (nuevo != null && nuevo.equals("true") && idGenStr != null) {
            // Crear nueva nomenclatura
            int idGen = Integer.parseInt(idGenStr);
            NomenclaturaBean bean = new NomenclaturaBean();
            bean.setIdGeneracion(idGen); // asignar idGeneracion
            bean.setIdNomenclatura(0);   // marcar como nuevo
            req.setAttribute("nomenclatura", bean);
            req.getRequestDispatcher("/jsp/formNomenclatura.jsp").forward(req, resp);

        } else if (idGenStr != null && !idGenStr.isEmpty()) {
            // Listar nomenclaturas
            int idGen = Integer.parseInt(idGenStr);
            List<NomenclaturaBean> lista = dao.findByGeneracion(idGen);
            GeneracionBean generacion = genDao.findById(idGen);

            req.setAttribute("listaNomenclaturas", lista);
            req.setAttribute("generacion", generacion);
            req.setAttribute("idGeneracion", idGen);
            req.getRequestDispatcher("/jsp/nomenclaturas.jsp").forward(req, resp);

        } else {
            // fallback
            resp.sendRedirect(req.getContextPath() + "/GeneracionServlet");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idNomStr = req.getParameter("idNomenclatura");
        String idGenStr = req.getParameter("idGeneracion");
        String valorStr = req.getParameter("valorNumerico");
        String descripcion = req.getParameter("descripcion");

        // Debug para verificar parámetros
        System.out.println("---- doPost ejecutado ----");
        System.out.println("idNomStr=" + idNomStr);
        System.out.println("idGenStr=" + idGenStr);
        System.out.println("valorStr=" + valorStr);
        System.out.println("descripcion=" + descripcion);

        // Validar parámetros
        if (idGenStr == null || idGenStr.trim().isEmpty() ||
                valorStr == null || valorStr.trim().isEmpty() ||
                descripcion == null || descripcion.trim().isEmpty()) {

            System.out.println("⚠Error en parámetros, redirigiendo a GeneracionServlet");
            resp.sendRedirect(req.getContextPath() + "/GeneracionServlet");
            return;
        }

        int valor = Integer.parseInt(valorStr);
        int idGen = Integer.parseInt(idGenStr);
        boolean status = true;

        // Verificar si es actualización o inserción
        if (idNomStr != null && !idNomStr.isEmpty() && !idNomStr.equals("0")) {
            // actualizar nomenclatura
            int idNom = Integer.parseInt(idNomStr);
            NomenclaturaBean n = new NomenclaturaBean(idNom, valor, descripcion, idGen, status);
            dao.update(n);
            System.out.println(" Nomenclatura actualizada: " + idNom);
        } else {
            // insertar nueva nomenclatura
            NomenclaturaBean n = new NomenclaturaBean(0, valor, descripcion, idGen, status);
            dao.insert(n);
            System.out.println(" Nomenclatura insertada en generación: " + idGen);
        }

        // Redirigir a la lista de nomenclaturas de la generación correspondiente
        resp.sendRedirect(req.getContextPath() + "/NomenclaturaServlet?idGeneracion=" + idGen);
    }
}
