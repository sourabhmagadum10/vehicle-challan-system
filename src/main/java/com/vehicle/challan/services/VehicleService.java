package com.vehicle.challan.services;

import com.vehicle.challan.entity.Vehicle;
import org.springframework.stereotype.Service;

@Service
public interface VehicleService {

    public Vehicle save(Vehicle vehicle);

}
