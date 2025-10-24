package com.cutm.smo.models;

import jakarta.persistence.*;
import java.time.ZonedDateTime;
import lombok.Data;

@Data
@Entity
@Table(name = "workstationjobs")
public class WorkstationJobsTable {
    @ManyToOne
    @JoinColumn(name = "employeeid")
    private EmployeeLoginTable employeeid;

    private int machineid;

    @Enumerated(EnumType.STRING)
    private JobStatus jobstatus;

    private ZonedDateTime inscan;
    private ZonedDateTime outscan;

   
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    private int jobid;
    
    
 // --- ADD THIS RELATIONSHIP ---
    @ManyToOne
    @JoinColumn(name = "order_id")
    private OrdersTable order;

    

    public enum JobStatus { inprogress, pending, completed }
}