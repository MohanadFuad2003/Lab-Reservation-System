package com.lab.model;

import com.lab.common.Convert;
import com.lab.enums.ResourceType;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ScientificEquipment extends Resource {

    private String equipmentModel;
    private String serialNumber;
    private String usageInstructions;
    private String requiredTraining;

    @Override
    public ResourceType getType() {
        return ResourceType.SCIENTIFIC_EQUIPMENT;
    }

    @Override
    public void readForm(HttpServletRequest request) {
        super.readForm(request);
        equipmentModel = Convert.toText(request, "equipmentModel");
        serialNumber = Convert.toText(request, "serialNumber");
        usageInstructions = Convert.toText(request, "usageInstructions");
        requiredTraining = Convert.toText(request, "requiredTraining");
    }

    @Override
    public String validate() {
        if (equipmentModel == null) return "Equipment model is required.";
        if (serialNumber == null) return "Serial number is required.";
        return super.validate();
    }

    @Override
    public List<Object> getParams() {
        List<Object> params = super.getParams();
        addParam(params, "EquipmentModel", equipmentModel);
        addParam(params, "SerialNumber", serialNumber);
        addParam(params, "UsageInstructions", usageInstructions);
        addParam(params, "RequiredTraining", requiredTraining);
        return params;
    }

    @Override
    public Map<String, Object> getSpecificFields() {
        Map<String, Object> fields = new LinkedHashMap<>();
        fields.put("Equipment Model", equipmentModel);
        fields.put("Serial Number", serialNumber);
        fields.put("Usage Instructions", usageInstructions);
        fields.put("Required Training / Authorization", requiredTraining);
        return fields;
    }

    public String getEquipmentModel() { return equipmentModel; }
    public String getSerialNumber() { return serialNumber; }
    public String getUsageInstructions() { return usageInstructions; }
    public String getRequiredTraining() { return requiredTraining; }
}
