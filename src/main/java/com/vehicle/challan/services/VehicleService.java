package com.vehicle.challan.services;

import com.vehicle.challan.entity.Vehicle;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public interface VehicleService {

    public Vehicle save(Vehicle vehicle);

    public Vehicle getVehicleById(Long vehicleId);

    public List<Vehicle> getAllVehicle();

}
