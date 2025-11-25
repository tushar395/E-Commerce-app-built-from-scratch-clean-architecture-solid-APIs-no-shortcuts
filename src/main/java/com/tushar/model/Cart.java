package com.tushar.model;

public class Cart extends Product {

    private int quantity;

    // constructor that accepts a Product object
    public Cart(Product p) {
        super(p.getId(), 
              p.getName(), 
              p.getCategory(), 
              p.getDescription(), 
              p.getPrice(), 
              p.getStock(), 
              p.getImage());
        this.quantity = 1;
    }

   

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
