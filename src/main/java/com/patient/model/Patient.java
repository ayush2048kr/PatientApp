package com.patient.model;

public class Patient {
    private int    id;
    private String name;
    private int    age;
    private String gender;
    private String disease;
    private String doctor;
    private String admitDate;
    private String contact;

    public Patient() {}

    public Patient(int id, String name, int age, String gender,
                   String disease, String doctor, String admitDate, String contact) {
        this.id        = id;
        this.name      = name;
        this.age       = age;
        this.gender    = gender;
        this.disease   = disease;
        this.doctor    = doctor;
        this.admitDate = admitDate;
        this.contact   = contact;
    }

    // Getters & Setters
    public int    getId()                   { return id; }
    public void   setId(int id)             { this.id = id; }

    public String getName()                 { return name; }
    public void   setName(String name)      { this.name = name; }

    public int    getAge()                  { return age; }
    public void   setAge(int age)           { this.age = age; }

    public String getGender()               { return gender; }
    public void   setGender(String g)       { this.gender = g; }

    public String getDisease()              { return disease; }
    public void   setDisease(String d)      { this.disease = d; }

    public String getDoctor()               { return doctor; }
    public void   setDoctor(String d)       { this.doctor = d; }

    public String getAdmitDate()            { return admitDate; }
    public void   setAdmitDate(String ad)   { this.admitDate = ad; }

    public String getContact()              { return contact; }
    public void   setContact(String c)      { this.contact = c; }
}
