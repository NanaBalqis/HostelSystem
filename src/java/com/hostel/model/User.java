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
public abstract class User {
    private int user_id;
    private String username;
    private String password;
    private String user_type;
    
    public User(){
        user_id = 0;
        username = "";
        password = "";
        user_type = "";
    }
    
    public User (int uid, String usr, String pss, String ut){
        user_id = uid;
        username = usr;
        password = pss;
        user_type = ut;
    }
    
    public void setUserID(int uid){
        user_id = uid;
    }
    
    public void setUsername(String usr){
        username = usr;
    }
    
    public void setPassword(String pss){
        password = pss;
    }
    
    public void setUserType(String ut){
        user_type = ut;
    }
    
    public int getUserID(){
        return user_id;
    }
    
    public String getUsername(){
        return username;
    }
    
    public String getPassword(){
        return password;
    }
    
    public String getUserType(){
        return user_type;
    }
}
