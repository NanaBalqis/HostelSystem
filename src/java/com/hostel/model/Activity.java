/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.hostel.model;

import java.sql.Date;

/**
 *
 * @author aiynaa
 */
public class Activity {
    private int id;
    private String name;
    private String desc;
    private String type;
    private String date;
    private String venue;
    private String organiser;
    private float merit_score;

    public Activity() {}

    public Activity(int id, String name, String desc, String type, String date, String venue, String organiser, float merit_score) {
        this.id = id;
        this.name = name;
        this.desc = desc;
        this.type = type;
        this.date = date;
        this.venue = venue;
        this.organiser = organiser;
        this.merit_score = merit_score;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDesc() { return desc; }
    public void setDesc(String desc) { this.desc = desc; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getVenue() { return venue; }
    public void setVenue(String venue) { this.venue = venue; }

    public String getOrganiser() { return organiser; }
    public void setOrganiser(String organiser) { this.organiser = organiser; }
    
    public float getMeritScore() { return merit_score; }
    public void setMeritScore(float merit_score) { this.merit_score = merit_score; }
}
