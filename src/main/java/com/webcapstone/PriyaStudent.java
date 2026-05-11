package com.webcapstone;

public class PriyaStudent {

    private int    id;
    private String name;
    private String department;
    private String course;

    public PriyaStudent() {}

    public PriyaStudent(String name, String department, String course) {
        this.name       = name;
        this.department = department;
        this.course     = course;
    }

    public int    getId()                          { return id; }
    public void   setId(int id)                    { this.id = id; }
    public String getName()                         { return name; }
    public void   setName(String name)              { this.name = name; }
    public String getDepartment()                   { return department; }
    public void   setDepartment(String department)  { this.department = department; }
    public String getCourse()                       { return course; }
    public void   setCourse(String course)          { this.course = course; }
}