package com.patient.model;

public class User {
    private int    id;
    private String username;
    private String password;

    public User() {}

    public User(int id, String username, String password) {
        this.id       = id;
        this.username = username;
        this.password = password;
    }

    // Getters & Setters
    public int    getId()       { return id; }
    public void   setId(int id) { this.id = id; }

    public String getUsername()              { return username; }
    public void   setUsername(String u)      { this.username = u; }

    public String getPassword()              { return password; }
    public void   setPassword(String p)      { this.password = p; }
}
