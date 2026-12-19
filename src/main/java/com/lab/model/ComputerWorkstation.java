package com.lab.model;

import com.lab.common.Convert;
import com.lab.enums.ResourceType;
import jakarta.servlet.http.HttpServletRequest;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ComputerWorkstation extends Resource {

    private String computerSpecs;
    private String installedSoftware;
    private String operatingSystem;

    @Override
    public ResourceType getType() {
        return ResourceType.COMPUTER_WORKSTATION;
    }

    @Override
    public void readForm(HttpServletRequest request) {
        super.readForm(request);
        computerSpecs = Convert.toText(request, "computerSpecs");
        installedSoftware = Convert.toText(request, "installedSoftware");
        operatingSystem = Convert.toText(request, "operatingSystem");
    }

    @Override
    public String validate() {
        if (computerSpecs == null) return "Computer specifications are required.";
        if (operatingSystem == null) return "Operating system is required.";
        return super.validate();
    }

    @Override
    public List<Object> getParams() {
        List<Object> params = super.getParams();
        addParam(params, "ComputerSpecs", computerSpecs);
        addParam(params, "InstalledSoftware", installedSoftware);
        addParam(params, "OperatingSystem", operatingSystem);
        return params;
    }

    @Override
    public Map<String, Object> getSpecificFields() {
        Map<String, Object> fields = new LinkedHashMap<>();
        fields.put("Computer Specifications", computerSpecs);
        fields.put("Installed Software", installedSoftware);
        fields.put("Operating System", operatingSystem);
        return fields;
    }

    public String getComputerSpecs() { return computerSpecs; }
    public String getInstalledSoftware() { return installedSoftware; }
    public String getOperatingSystem() { return operatingSystem; }
}
