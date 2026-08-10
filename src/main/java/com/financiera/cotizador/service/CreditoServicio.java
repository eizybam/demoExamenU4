package com.financiera.cotizador.service;

public class CreditoServicio {
    private double tasa;
    private double pagoTotal;
    private double pagoMensual;
    private double montoSolicitado;
    private double interesTotal;
    private String tipoCliente;
    private int plazo;

    public CreditoServicio(String tipoCliente, double montoSolicitado, int plazo){
        this.tipoCliente = tipoCliente;
        this.montoSolicitado = montoSolicitado;
        this.plazo = plazo;
    }

    private void calcularTasa() {
        if ("Preferente".equals(this.tipoCliente)){
            setTasa(0.10);
        }

        else {
            setTasa(0.15);
        }
    }

    private void calcularPagoTotal() {

        setPagoTotal(getMontoSolicitado() + getInteresTotal());

    }

    private double getTasa() {
        calcularTasa();
        return this.tasa;
    }

    private void setTasa(double newTasa) {
        this.tasa = newTasa;
    }

    public double getPagoTotal() {
        calcularPagoTotal();
        return this.pagoTotal;
    }

    private void setPagoTotal(double newPagoTotal) {
        this.pagoTotal = newPagoTotal;
    }

    private void calcularInteresTotal() {
        setInteresTotal(getMontoSolicitado() * getTasa());
    }

    public double getInteresTotal() {
        calcularInteresTotal();
        return this.interesTotal;
    }

    private void setInteresTotal(double newInteresTotal) {
        this.interesTotal = newInteresTotal;
    }

    public double getMontoSolicitado() {
        return this.montoSolicitado;
    }

    private void setPagoMensual(double newPagoMensual) {
        this.pagoMensual = newPagoMensual;
    }

    private void calcularPagoMensual(int plazo) {
        setPagoMensual(getPagoTotal() / plazo);
    }

    public double getPagoMensual() {
        calcularPagoMensual(this.plazo);
        return this.pagoMensual;
    }

    public String getTipoCliente() {
        return this.tipoCliente;
    }

    public int getPlazo() {
        return this.plazo;
    }

    public boolean esMontoValido() {
        return (getMontoSolicitado() > 10000 && getMontoSolicitado() <= 500000);
    }
}
