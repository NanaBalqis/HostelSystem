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
public class Resident {
    private String residentID;
    private String applicationID;
    private String hostelID;
    private double feeID;
    private String startDate;
    private String endDate;

    public Resident(String residentID, String applicationID, String hostelID, double feeID, String startDate, String endDate) {
        this.residentID = residentID;
        this.applicationID = applicationID;
        this.hostelID = hostelID;
        this.feeID = feeID;
        this.startDate = startDate;
        this.endDate = endDate;
    }
    
    public void setResidentID(String residentID) { 
        this.residentID = residentID; }

    public void setApplicationID(String applicationID) { 
        this.applicationID = applicationID; }
    
    public void setHostelID(String hostelID) { 
        this.hostelID = hostelID; }
    
    public void setFeeID(double feeID) { 
        this.feeID = feeID; }
    
    public void setStartDate(String startDate) { 
        this.startDate = startDate; }
    
    public void setEndDate(String endDate) { 
        this.endDate = endDate; }
    
    public String getResidentID() { 
        return residentID; }
    
    public String getApplicationID() { 
        return applicationID; }
    
    public String getHostelID() { 
        return hostelID; }
    
    public double getFeeID() { 
        return feeID; }
    
    public String getStartDate() { 
        return startDate; }
    
    public String getEndDate() { 
        return endDate; }
}