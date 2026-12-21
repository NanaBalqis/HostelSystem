/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.model;

/**
 *
 * @author aiynaa
 */
public class Fee {
    private int id;
    private String status;
    private String feeDate;
    private String payDate;
    private String method;
    private float price;

    public Fee(int id, String status, String feeDate, String payDate, String method, float price) {
        this.id = id;
        this.status = status;
        this.feeDate = feeDate;
        this.payDate = payDate;
        this.method = method;
        this.price = price;
    }

    public void setId(int id) { 
        this.id = id; }
    
    public void setStatus(String status) { 
        this.status = status; }
    
    public void setFeeDate(String feeDate) { 
        this.feeDate = feeDate; }
    
    public void setPayDate(String payDate) { 
        this.payDate = payDate; }
      
     public void setMethod(String method) { 
        this.method = method; }
    
    public void setPrice(float price) { 
        this.price = price; }
    
    public int getId() { 
        return id; }
    
    public String getStatus() { 
        return status; }
    
    public String getFeeDate() { 
        return feeDate; }
    
    public String getPayDate() { 
        return payDate; }
    
    public String getMethod() { 
        return method; }
    
    public float getPrice() { 
        return price; }
}
