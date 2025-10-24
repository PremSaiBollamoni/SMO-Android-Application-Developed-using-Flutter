package com.cutm.smo.models;

import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "employeeinfo")
public class EmployeeInfoTable {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    @Column(unique = true)
    private int employeeid;

    private String loginid;

    private String name;

    private String contact;

    private String email;

    private String district;

    private String ro;

    private String branch;

    private String aadhar;

    private String pancard;

    private String validfrom;

    private String validto;

    @Enumerated(EnumType.STRING)
    private Sex sex;

    @Column(precision = 10, scale = 2)
    private BigDecimal salary;

    @Enumerated(EnumType.STRING)
    private Accommodation accommodation;

    public enum Sex { male, female, other }
    public enum Accommodation { yes, no }

    // Default constructor
    public EmployeeInfoTable() {
    }

    // Getters
    public Long getId() {
        return id;
    }

    public int getEmployeeid() {
        return employeeid;
    }

    public String getLoginid() {
        return loginid;
    }

    public String getName() {
        return name;
    }

    public String getContact() {
        return contact;
    }

    public String getEmail() {
        return email;
    }

    public String getDistrict() {
        return district;
    }

    public String getRo() {
        return ro;
    }

    public String getBranch() {
        return branch;
    }

    public String getAadhar() {
        return aadhar;
    }

    public String getPancard() {
        return pancard;
    }

    public String getValidfrom() {
        return validfrom;
    }

    public String getValidto() {
        return validto;
    }

    public Sex getSex() {
        return sex;
    }

    public BigDecimal getSalary() {
        return salary;
    }

    public Accommodation getAccommodation() {
        return accommodation;
    }

    // Setters
    public void setId(Long id) {
        this.id = id;
    }

    public void setEmployeeid(int employeeid) {
        this.employeeid = employeeid;
    }

    public void setLoginid(String loginid) {
        this.loginid = loginid;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setContact(String contact) {
        this.contact = contact;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public void setRo(String ro) {
        this.ro = ro;
    }

    public void setBranch(String branch) {
        this.branch = branch;
    }

    public void setAadhar(String aadhar) {
        this.aadhar = aadhar;
    }

    public void setPancard(String pancard) {
        this.pancard = pancard;
    }

    public void setValidfrom(String validfrom) {
        this.validfrom = validfrom;
    }

    public void setValidto(String validto) {
        this.validto = validto;
    }

    public void setSex(Sex sex) {
        this.sex = sex;
    }

    public void setSalary(BigDecimal salary) {
        this.salary = salary;
    }

    public void setAccommodation(Accommodation accommodation) {
        this.accommodation = accommodation;
    }
}