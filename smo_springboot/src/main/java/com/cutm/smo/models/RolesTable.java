package com.cutm.smo.models;

import jakarta.persistence.*;

@Entity
@Table(name = "roles")
public class RolesTable {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    @Column(unique = true)
    private int roleid;

    private String rolename;

    private boolean qrscanning;

    private boolean assignqr;

    private boolean unassignqr;

    private boolean viewindividualdashboard;

    private boolean viewpersonaldashboard;

    private boolean mergeqr;

    private boolean viewoveralldashboard;

    // Default constructor
    public RolesTable() {
    }

    // Getters
    public Long getId() {
        return id;
    }

    public int getRoleid() {
        return roleid;
    }

    public String getRolename() {
        return rolename;
    }

    public boolean isQrscanning() {
        return qrscanning;
    }

    public boolean isAssignqr() {
        return assignqr;
    }

    public boolean isUnassignqr() {
        return unassignqr;
    }

    public boolean isViewindividualdashboard() {
        return viewindividualdashboard;
    }

    public boolean isViewpersonaldashboard() {
        return viewpersonaldashboard;
    }

    public boolean isMergeqr() {
        return mergeqr;
    }

    public boolean isViewoveralldashboard() {
        return viewoveralldashboard;
    }

    // Setters
    public void setId(Long id) {
        this.id = id;
    }

    public void setRoleid(int roleid) {
        this.roleid = roleid;
    }

    public void setRolename(String rolename) {
        this.rolename = rolename;
    }

    public void setQrscanning(boolean qrscanning) {
        this.qrscanning = qrscanning;
    }

    public void setAssignqr(boolean assignqr) {
        this.assignqr = assignqr;
    }

    public void setUnassignqr(boolean unassignqr) {
        this.unassignqr = unassignqr;
    }

    public void setViewindividualdashboard(boolean viewindividualdashboard) {
        this.viewindividualdashboard = viewindividualdashboard;
    }

    public void setViewpersonaldashboard(boolean viewpersonaldashboard) {
        this.viewpersonaldashboard = viewpersonaldashboard;
    }

    public void setMergeqr(boolean mergeqr) {
        this.mergeqr = mergeqr;
    }

    public void setViewoveralldashboard(boolean viewoveralldashboard) {
        this.viewoveralldashboard = viewoveralldashboard;
    }
}