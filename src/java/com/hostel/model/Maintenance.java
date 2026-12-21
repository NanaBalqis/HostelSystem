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
public class Maintenance {
    private int id;
    private String name;
    private String block;
    private String room;
    private String type;
    private String desc;
    private String date;
    private String time;
    private String status;
    private String residentId;
    private String staffId;

    public Maintenance(int id, String name, String block, String room, String type, String desc, String date, String time, String status, String residentId, String staffId) {
        this.id = id;
        this.name = name;
        this.block = block;
        this.room = room;
        this.type = type;
        this.desc = desc;
        this.date = date;
        this.time = time;
        this.status = status;
        this.residentId = residentId;
        this.staffId = staffId;
    }

    public void setId(int id) { 
        this.id = id; }
    
    public void setName(String name) { 
        this.name = name; }
    
    public void setBlock(String block) { 
        this.block = block; }
    
    public void setRoom(String room) { 
        this.room = room; }
    
    public void setType(String type) { 
        this.type = type; }
    
    public void setDesc(String desc) { 
        this.desc = desc; }
    
    public void setDate(String date) { 
        this.date = date; }
    
    public void setTime(String time) { 
        this.time = time; }
    
    public void setStatus(String status) { 
        this.status = status; }
    
    public void setResidentId(String residentId) { 
        this.residentId = residentId; }
    
    public void setStaffId(String staffId) { 
        this.staffId = staffId; }
    
    public int getId() { 
        return id; }
    
    public String getName() { 
        return name; }
    
    public String getBlock() { 
        return block; }
    
    public String getRoom() { 
        return room; }
    
    public String getType() { 
        return type; }
    
    public String getDesc() { 
        return desc; }
    
    public String getDate() { 
        return date; }
    
    public String getTime() { 
        return time; }
    
    public String getStatus() { 
        return status; }
    
    public String getResidentId() { 
        return residentId; }
    
    public String getStaffId() { 
        return staffId; }
}
