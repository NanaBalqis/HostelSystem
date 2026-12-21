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
public class Hostel {
    private String id;
    private int quota;
    private String floor;
    private String location;
    private String block;

    public Hostel(String id, int quota, String floor, String location, String block) {
        this.id = id;
        this.quota = quota;
        this.floor = floor;
        this.location = location;
        this.block = block;
    }

    public void setId(String id) { 
        this.id = id; }
    
    public void setQuota(int quota) { 
        this.quota = quota; }
    
    public void setFloor(String floor) { 
        this.floor = floor; }
    
    public void setLocation(String location) { 
        this.location = location; }
    
    public void setBlock(String block) { 
        this.block = block; }
    
    public String getId() { 
        return id; }
    
    public int getQuota() { 
        return quota; }
    
    public String getFloor() { 
        return floor; }
    
    public String getLocation() { 
        return location; }
    
    public String getBlock() { 
        return block; }
}