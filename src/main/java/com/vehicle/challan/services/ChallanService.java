package com.vehicle.challan.services;

import org.springframework.stereotype.Service;

@Service
public interface ChallanService {
	Challan save(Challan challan);
	
	Vehicle getAllChallanByVehicleId(Long vehicleId);
}
