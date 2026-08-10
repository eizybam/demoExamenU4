package com.financiera.cotizador.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.financiera.cotizador.service.CreditoServicio;

import java.io.IOException;

@WebServlet("/CotizadorServlet")
public class CotizadorServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String txtMonto = request.getParameter("txtMonto");
        String comboPlazo = request.getParameter("comboPlazo");
        String comboTipo = request.getParameter("comboTipo");

        try {
            double monto = Double.parseDouble(txtMonto);
            int plazo = Integer.parseInt(comboPlazo);

            if (comboTipo == null || comboTipo.isEmpty()) {
                throw new NumberFormatException("Tipo de cliente no seleccionado");
            }

            CreditoServicio servicio = new CreditoServicio(comboTipo, monto, plazo);

            if (servicio.esMontoValido()) {
                request.setAttribute("monto", servicio.getMontoSolicitado());
                request.setAttribute("tipo", servicio.getTipoCliente());
                request.setAttribute("plazo", servicio.getPlazo());
                request.setAttribute("interes", servicio.getInteresTotal());
                request.setAttribute("total", servicio.getPagoTotal());
                request.setAttribute("mensual", servicio.getPagoMensual());

                request.getRequestDispatcher("resultado.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "El monto debe ser mayor a $10,000.00 y no puede exceder $500,000.00");
                request.getRequestDispatcher("cotizador.jsp").forward(request, response);
            }

        } catch (NumberFormatException | NullPointerException e) {
            request.setAttribute("error", "Debes llenar todos los campos con valores validos.");
            request.getRequestDispatcher("cotizador.jsp").forward(request, response);
        }
    }
}
