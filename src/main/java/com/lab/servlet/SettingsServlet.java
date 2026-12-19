package com.lab.servlet;

import com.lab.common.Convert;
import com.lab.data.Result;
import com.lab.model.Setting;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/system/settings")
public class SettingsServlet extends BaseServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("settings", db.getList("sp_Settings_GetAll", Setting.class));
        showPage(request, response, "system/settings");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        Result result = db.execute("sp_Settings_Update",
                "SettingKey", Convert.toText(request, "key"),
                "SettingValue", Convert.toInt(request, "value"));
        redirect(request, response, "/system/settings", result, "The setting was saved.");
    }
}
