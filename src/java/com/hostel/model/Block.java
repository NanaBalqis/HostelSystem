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
public class Block {
    private String id;
    private String name;
    private String gender;
    private int floor;

    public Block(String id, String name, String gender, int floor) {
        this.id = id;
        this.name = name;
        this.gender = gender;
        this.floor = floor;
    }

    public void setId(String id) { 
        this.id = id; }
    
    public void setName(String name) { 
        this.name = name; }
    
    public void setGender(String gender) { 
        this.gender = gender; }
    
    public void setFloor(int floor) { 
        this.floor = floor; }
    
    public String getId() { 
        return id; }
    
    public String getName() { 
        return name; }
    
    public String getGender() { 
        return gender; }
    
    public int getFloor() { 
        return floor; }
}