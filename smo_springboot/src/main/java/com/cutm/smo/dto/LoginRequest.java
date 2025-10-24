package com.cutm.smo.dto;

public class LoginRequest {
    private String loginid;
    private String password;

    // Default constructor
    public LoginRequest() {
    }

    // Constructor with parameters
    public LoginRequest(String loginid, String password) {
        this.loginid = loginid;
        this.password = password;
    }

    // Getters
    public String getLoginid() {
        return loginid;
    }

    public String getPassword() {
        return password;
    }

    // Setters
    public void setLoginid(String loginid) {
        this.loginid = loginid;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}