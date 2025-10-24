package com.cutm.smo.models;

import jakarta.persistence.*;
import java.time.ZonedDateTime;

@Entity
@Table(name = "employeelogin")
public class EmployeeLoginTable {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    private String loginid;
    private String password;
    private boolean status;

    @ManyToOne
    @JoinColumns({
        @JoinColumn(name = "roleid", referencedColumnName = "roleid")
    })
    private RolesTable role;

    private ZonedDateTime createdon;
    private String androidip;
    private String ipaddress;

    @OneToOne
    @JoinColumns({
        @JoinColumn(name = "employeeid", referencedColumnName = "employeeid")
    })
    private EmployeeInfoTable employeeinfo;

    // Default constructor
    public EmployeeLoginTable() {
    }

    // Getters
    public Long getId() {
        return id;
    }

    public String getLoginid() {
        return loginid;
    }

    public String getPassword() {
        return password;
    }

    public boolean isStatus() {
        return status;
    }

    public RolesTable getRole() {
        return role;
    }

    public ZonedDateTime getCreatedon() {
        return createdon;
    }

    public String getAndroidip() {
        return androidip;
    }

    public String getIpaddress() {
        return ipaddress;
    }

    public EmployeeInfoTable getEmployeeinfo() {
        return employeeinfo;
    }

    // Getters for employeeid
    public int getEmployeeid() {
        return employeeinfo.getEmployeeid();
    }

    // Setters
    public void setId(Long id) {
        this.id = id;
    }

    public void setLoginid(String loginid) {
        this.loginid = loginid;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

    public void setRole(RolesTable role) {
        this.role = role;
    }

    public void setCreatedon(ZonedDateTime createdon) {
        this.createdon = createdon;
    }

    public void setAndroidip(String androidip) {
        this.androidip = androidip;
    }

    public void setIpaddress(String ipaddress) {
        this.ipaddress = ipaddress;
    }

    public void setEmployeeinfo(EmployeeInfoTable employeeinfo) {
        this.employeeinfo = employeeinfo;
    }
}