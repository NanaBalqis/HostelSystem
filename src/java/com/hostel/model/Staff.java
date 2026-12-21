package com.hostel.model;

public class Staff extends User{
    private String staffID;
    private String name;
    private String gender;
    private String birthDate;
    private String hireDate;
    private float salary;
    private String email;
    private String phoneNum;
    private String address;
    private String ic;
    private String job;
    
    public Staff(){
        super();
        staffID = "";
        name = "";
        gender = "";
        birthDate = "";
        hireDate = "";
        email = "";
        phoneNum = "";
        address = "";
        ic = "";
        job = "";
        salary = 0;
    }
    
    public Staff(int uid, String usr, String pss, String ut, String id, String nm, String g, String bd, String hd
                , String em, String pn, String add, String ic, String j, float sal){
        super(uid, usr, pss, ut);
        staffID = id;
        name = nm;
        gender = g;
        birthDate = bd;
        hireDate = hd;
        email = em;
        phoneNum = pn;
        address = add;
        this.ic = ic;
        job = j; 
        salary = sal;
    }
    
    public void setStaff(String id){
        staffID = id;
    }
    
    public void setName(String nm){
        name = nm;
    }
    
    public void setGender(String g){
        gender = g;
    }
    
    public void setBirthDate(String bd){
        birthDate = bd;
    }
    
    public void setHireDate(String hd){
        hireDate = hd;
    }
    
    public void setSalary(float sal){
        salary = sal;
    }
    
    public void setEmail(String em){
        email = em;
    }
    
    public void setPhoneNum(String pn){
        phoneNum = pn;
    }
    
    public void setAddress(String add){
        address = add;
    }
    
    public void setIC(String ic){
        this.ic = ic;
    }
    
    public void setJob(String j){
        job = j;
    }
    
    public String getStaffID(){
        return staffID;
    }
    
    public String getName(){
        return name;
    }
    
    public String getGender(){
        return gender;
    }
    
    public String getBirthDate(){
        return birthDate;
    }
    
    public String getHireDate(){
        return hireDate;
    }
    
    public float getSalary(){
        return salary;
    }
    
    public String getEmail(){
        return email;
    }
    
    public String getPhoneNum(){
        return phoneNum;
    }
    
    public String getAddress(){
        return address;
    }
    
    public String getIC(){
        return ic;
    }
    
    public String getJob(){
        return job;
    }
}
