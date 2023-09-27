package com.vehicle.challan.servicesImpl;

import com.vehicle.challan.entity.Vehicle;
import com.vehicle.challan.repository.VehicleRepository;
import com.vehicle.challan.services.VehicleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.stereotype.Service;

@Component
public class VehicleServiceImpl implements VehicleService {

    @Autowired
    private VehicleRepository vehicleRepository;

    @Override
    public Vehicle save(Vehicle vehicle) {
        return vehicleRepository.save(vehicle);
    }
}
