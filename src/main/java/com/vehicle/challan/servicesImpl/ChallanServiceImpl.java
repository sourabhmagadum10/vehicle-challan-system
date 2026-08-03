package com.vehicle.challan.servicesImpl;

import com.vehicle.challan.entity.Challan;
import com.vehicle.challan.entity.Vehicle;
import com.vehicle.challan.repository.ChallanRepository;
import com.vehicle.challan.repository.VehicleRepository;
import com.vehicle.challan.services.ChallanService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

@Component
public class ChallanServiceImpl implements ChallanService {

    @Autowired
    private ChallanRepository challanRepository;

    @Autowired
    private VehicleRepository vehicleRepository;

    @Override
    public Challan save(Challan challan){
        return challanRepository.save(challan);
    }

    @Override
    public Vehicle getAllChallanByVehicleId(Long vehicleId) {
        return vehicleRepository.findById(vehicleId).get();
    }


}
