/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.model;

/**
 *
 * @author AMIRUL
 */
public class Student extends User{
    private String studentId;
    private String name;
    private String gender;
    private String address;
    private String birthDate;
    private String course;
    private float cgpa;
    private String part;
    private String phoneNum;
    private String ic;
    private String email;
    
    public Student(){
        super();
        studentId = "";
        name = "";
        gender = "";
        address = "";
        birthDate = "";
        course = "";
        cgpa = 0;
        part = "";
        phoneNum = "";
        ic = "";
        email = "";
    }
    
    public Student(int uid, String usr, String pss, String ut, String sid, String nm, String g,
            String add, String bd, String c, float cgpa, String p, String pn, String ic, String em){
        super(uid, usr, pss, ut);
        studentId = sid;
        name = nm;
        gender = g;
        address = add;
        birthDate = bd;
        course = c;
        this.cgpa = cgpa;
        part = p;
        phoneNum = pn;
        this.ic = ic;
        email = em;
    }
    
    public void setStudentId(String sid){
        studentId = sid;
    }
    
    public void setName(String nm){
        name = nm;
    }
    
    public void setGender(String g){
        gender = g;
    }
    
    public void setAddress(String add){
        address = add;
    }
    
    public void setBirthDate(String bd){
        birthDate = bd;
    }
    
    public void setCourse(String c){
        course = c;
    }
    
    public void setCGPA(float cgpa){
        this.cgpa = cgpa;
    }
    
    public void setPart(String p){
        part = p;
    }
    
    public void setPhoneNum(String pn){
        phoneNum = pn;
    }
    
    public void setIC(String ic){
        this.ic = ic;
    }
    
    public void setEmail(String em){
        email = em;
    }

    public String getStudentId(){
        return studentId;
    }
    
    public String getName(){
        return name;
    }
    
    public String getGender(){
        return gender;
    }
    
    public String getAddress(){
        return address;
    }
    
    public String getBirthDate(){
        return birthDate;
    }
    
    public String getCourse(){
        return course;
    }
    
    public float getCGPA(){
        return cgpa;
    }
    
    public String getPart(){
        return part;
    }
    
    public String getPhoneNum(){
        return phoneNum;
    }
    
    public String getIC(){
        return ic;
    }
    
    public String getEmail(){
        return email;
    }
}
