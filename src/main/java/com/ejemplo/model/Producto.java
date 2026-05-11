package com.ejemplo.model;

import java.text.NumberFormat;
import java.util.Locale;

public class Producto {
    private int id;
    private String nombre;
    private String categoria;
    private double precio;
    private int stock;
    public Producto(int id, String nombre, String categoria,
                    double precio, int stock) {
        this.id = id; this.nombre = nombre;
        this.categoria = categoria;
        this.precio = precio; this.stock = stock;
    }
    // Getters (sin setters para inmutabilidad del catálogo)
    public int getId() { return id; }
    public String getNombre() { return nombre; }
    public String getCategoria() { return categoria; }
    public double getPrecio() { return precio; }
    public int getStock() { return stock; }
    public String getPrecioFormateado() {
        return NumberFormat.getCurrencyInstance(Locale.US).format(precio);
    }
}
