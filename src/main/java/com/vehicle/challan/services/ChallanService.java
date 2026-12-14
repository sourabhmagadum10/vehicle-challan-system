package com.vehicle.challan.services;

import org.springframework.stereotype.Service;

import com.vehicle.challan.entity.Challan;
import com.vehicle.challan.entity.Vehicle;

@Service
public interface ChallanService {
	Challan save(Challan challan);
	Vehicle getAllChallanByVehicleId(Long vehicleId);
}
