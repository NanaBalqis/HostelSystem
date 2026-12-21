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
public class Merit {
    private int id;
    private String activityId;
    private String studentId;
    private float meritScore;

    public Merit(int id, String activityId, String studentId, float meritScore) {
        this.id = id;
        this.activityId = activityId;
        this.studentId = studentId;
        this.meritScore = meritScore;
    }

    public void setId(int id) { 
        this.id = id; }
    
    public void setActivityId(String activityId) { 
        this.activityId = activityId; }
    
    public void setStudentId(String studentId) { 
        this.studentId = studentId; }
    
    public void setMeritScore(float meritScore) { 
        this.meritScore = meritScore; }
    
    public int getId() { 
        return id; }
    
    public String getActivityId() { 
        return activityId; }
    
    public String getStudentId() { 
        return studentId; }
    
    public float getMeritScore() { 
        return meritScore; }
}
