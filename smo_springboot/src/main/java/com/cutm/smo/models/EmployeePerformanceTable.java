package com.cutm.smo.models;

import jakarta.persistence.*;
import java.time.ZonedDateTime;
import lombok.Data;

@Data
@Entity
@Table(name = "employeeperformance")
public class EmployeePerformanceTable {
    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    // --- ADD THIS RELATIONSHIP ---
    @ManyToOne
    @JoinColumn(name = "order_id")
    private OrdersTable order;

    private int employeeid;
    private int machineid;
    private ZonedDateTime inscan;
    private ZonedDateTime outscan;
    private String style;
    private String jobtype;

    @OneToOne
    @JoinColumn(name = "workstationjob_id", referencedColumnName = "id")
    private WorkstationJobsTable workstationjob;
}