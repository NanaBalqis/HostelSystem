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
public class Announcement {
    private int id;
    private String name;
    private String desc;
    private String date;
    private String time;
    private String type;
    private String staffId;

    public Announcement(int id, String name, String desc, String date, String time, String type, String staffId) {
        this.id = id;
        this.name = name;
        this.desc = desc;
        this.date = date;
        this.time = time;
        this.type = type;
        this.staffId = staffId;
    }

    public void setId(int id) { 
        this.id = id; }
    
    public void setName(String name) { 
        this.name = name; }
    
    public void setDesc(String desc) { 
        this.desc = desc; }
    
    public void setDate(String date) { 
        this.date = date; }
    
    public void setTime(String time) { 
        this.time = time; }
    
    public void setType(String type) { 
        this.type = type; }
    
    public void setStaffId(String staffId) { 
        this.staffId = staffId; }
    
    public int getId() { 
        return id; }
    
    public String getName() { 
        return name; }
    
    public String getDesc() { 
        return desc; }
    
    public String getDate() { 
        return date; }
    
    public String getTime() { 
        return time; }
    
    public String getType() { 
        return type; }
    
    public String getStaffId() { 
        return staffId; }
}
