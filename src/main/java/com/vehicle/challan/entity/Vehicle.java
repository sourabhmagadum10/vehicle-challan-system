package com.vehicle.challan.entity;

import javax.persistence.*;
import java.util.List;
import java.util.Set;

@Table(name = "VEHICLE")
@Entity
public class Vehicle {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "VEHICLE_ID")
    private Long id;

    @Column(name = "VEHICLE_NUMBER")
    private String vehicleNumber;

    @Column(name = "OWNER_FIRST_NAME")
    private String ownerFirstName;

    @Column(name = "OWNER_LAST_NAME")
    private String ownerLastName;

    @Column(name = "OWNER_PHONE_NUMBER")
    private Long ownerPhoneNumber;

    @OneToMany(mappedBy = "vehicle", cascade = CascadeType.ALL)
    private List<Challan> challan;

    public Long getId() {
        return id;
    }

    public String getVehicleNumber() {
        return vehicleNumber;
    }

    public void setVehicleNumber(String vehicleNumber) {
        this.vehicleNumber = vehicleNumber;
    }

    public String getOwnerFirstName() {
        return ownerFirstName;
    }

    public void setOwnerFirstName(String ownerFirstName) {
        this.ownerFirstName = ownerFirstName;
    }

    public String getOwnerLastName() {
        return ownerLastName;
    }

    public void setOwnerLastName(String ownerLastName) {
        this.ownerLastName = ownerLastName;
    }

    public Long getOwnerPhoneNumber() {
        return ownerPhoneNumber;
    }

    public void setOwnerPhoneNumber(Long ownerPhoneNumber) {
        this.ownerPhoneNumber = ownerPhoneNumber;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public List<Challan> getChallan() {
        return challan;
    }

    public Vehicle() {
    }

    public Vehicle(Long id, String vehicleNumber, String ownerFirstName, String ownerLastName, Long ownerPhoneNumber, List<Challan> challan) {
        this.id = id;
        this.vehicleNumber = vehicleNumber;
        this.ownerFirstName = ownerFirstName;
        this.ownerLastName = ownerLastName;
        this.ownerPhoneNumber = ownerPhoneNumber;
        this.challan = challan;
    }

    public void setChallan(List<Challan> challan) {
        this.challan = challan;
    }
}
