package com.hostel.model;

/**
 *
 * @author ArashyZ
 */
public class Admin extends User{
    private String adminID;
    private String name;
    private String phoneNum;
    private String email;
    
    public Admin(){
        super();
        name = "";
        phoneNum = "";
        email = "";
    }
    
    public Admin(int uid, String usr, String pss, String ut, String aid, String nm, String pn, String em){
        super(uid, usr, pss, ut);
        adminID = aid;
        name = nm;
        phoneNum = pn;
        email = em;
    }
    
    public void setAdminID(String aid){
        adminID = aid;
    }
    
    public void setName(String nm){
        name = nm;
    }
    
    public void setPhoneNum(String pn){
        phoneNum = pn;
    }
    
    public void setEmail(String em){
        email = em;
    }
    
    public String getAdminID(){
        return adminID;
    }
    
    public String getName(){
        return name;
    }
    
    public String getPhoneNum(){
        return phoneNum;
    }
    
    public String getEmail(){
        return email;
    }
}
