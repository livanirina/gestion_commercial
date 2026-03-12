package com.erp.gestion.controller;

import jakarta.servlet.http.HttpServletRequest;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class DebugController {
    @PostMapping("/ui/debug-request")
    public String debug(HttpServletRequest req) {
        return "RequestURI: " + req.getRequestURI() + "\n" +
               "ContextPath: " + req.getContextPath() + "\n" +
               "ServletPath: " + req.getServletPath() + "\n" +
               "PathInfo: " + req.getPathInfo();
    }
}
