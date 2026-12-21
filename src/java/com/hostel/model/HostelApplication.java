/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.model;
/**
 *
 * @author ArashyZ
 */
public class HostelApplication {
    private int applicationID;
    private String submitDate;
    private String semester;
    private String applicationStatus;
    private String studentID;
    private String staffID; 
    private float totalMerit;
    
    public HostelApplication(){
        applicationID = 0;
        submitDate = "";
        semester = "";
        applicationStatus = "";
        studentID = "";
        staffID = "";
        totalMerit = 0;
    }
    
    public HostelApplication(int aid, String sd, String s, String as, String stuid, String staid, float totMer){
        applicationID = aid;
        submitDate = sd;
        semester = s;
        applicationStatus = as;
        studentID = stuid;
        staffID = staid;
        totalMerit = totMer;
    }
    
    public void setApplicationID(int aid){
        applicationID = aid;
    }
    
    public void setSubmitDate(String sd){
        submitDate = sd;
    }
    
    public void setSemester(String s){
        semester = s;
    }
    
    public void setApplicationStatus(String as){
        applicationStatus = as;
    }
    
    public void setStudentID(String stuid){
        studentID = stuid;
    }
    
    public void setStaffID(String staid){
        staffID = staid;
    }
    
    public void setTotalMerit(float totMer){
        totalMerit = totMer;
    }
    
    public int getApplicationID(){
        return applicationID;
    }
    
    public String getSubmitDate(){
        return submitDate;
    }
    
    public String getSemester(){
        return semester;
    }
    
    public String getApplicationStatus(){
        return applicationStatus;
    }
    
    public String getStudentID(){
        return studentID;
    }
    
    public String getStaffID(){
        return staffID;
    }
    
    public float getTotalMerit(){
        return totalMerit;
    }
}
