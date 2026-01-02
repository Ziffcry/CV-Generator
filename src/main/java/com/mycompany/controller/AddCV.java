package com.mycompany.controller;

import com.mycompany.model.Profile;
import com.mycompany.model.Experience;
import com.mycompany.model.Education;
import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Base64;

@WebServlet("/add-new")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 5,   // 5MB
    maxRequestSize = 1024 * 1024 * 10 // 10MB
)
public class AddCV extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Forward to the form page
        RequestDispatcher dispatcher = request.getRequestDispatcher("/createcv.jsp");
        dispatcher.forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String profilePictureData = null;
        
        // Handle file upload and convert to Base64
        Part filePart = request.getPart("profilePicture");
        if (filePart != null && filePart.getSize() > 0) {
            try (InputStream fileContent = filePart.getInputStream();
                 ByteArrayOutputStream outputStream = new ByteArrayOutputStream()) {
                
                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = fileContent.read(buffer)) != -1) {
                    outputStream.write(buffer, 0, bytesRead);
                }
                
                byte[] imageBytes = outputStream.toByteArray();
                String base64Image = Base64.getEncoder().encodeToString(imageBytes);
                String mimeType = filePart.getContentType();
                profilePictureData = "data:" + mimeType + ";base64," + base64Image;
                
            } catch (IOException e) {
                e.printStackTrace();
                // Continue without profile picture if there's an error
            }
        }
        
        // Get personal information
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String summary = request.getParameter("summary");
        
        // Create Profile object
        Profile profile = new Profile();
        profile.setName(name);
        profile.setEmail(email);
        profile.setPhone(phone);
        profile.setSummary(summary);
        profile.setProfilePicture(profilePictureData);
        
        // Handle experiences
        String[] jobTitles = request.getParameterValues("jobTitle");
        String[] companies = request.getParameterValues("company");
        String[] durations = request.getParameterValues("duration");
        String[] descriptions = request.getParameterValues("description");
        
        List<Experience> experiences = new ArrayList<>();
        if (jobTitles != null) {
            for (int i = 0; i < jobTitles.length; i++) {
                if (jobTitles[i] != null && !jobTitles[i].trim().isEmpty()) {
                    experiences.add(new Experience(
                        jobTitles[i],
                        companies != null && i < companies.length ? companies[i] : "",
                        durations != null && i < durations.length ? durations[i] : "",
                        descriptions != null && i < descriptions.length ? descriptions[i] : ""
                    ));
                }
            }
        }
        profile.setExperiences(experiences);
        
        // Handle education
        String[] degrees = request.getParameterValues("degree");
        String[] institutions = request.getParameterValues("institution");
        String[] graduationYears = request.getParameterValues("graduationYear");
        
        List<Education> educations = new ArrayList<>();
        if (degrees != null) {
            for (int i = 0; i < degrees.length; i++) {
                if (degrees[i] != null && !degrees[i].trim().isEmpty()) {
                    educations.add(new Education(
                        degrees[i],
                        institutions != null && i < institutions.length ? institutions[i] : "",
                        graduationYears != null && i < graduationYears.length ? graduationYears[i] : ""
                    ));
                }
            }
        }
        profile.setEducations(educations);
        
        // Store in request and forward to CV view
        request.setAttribute("profile", profile);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/cv.jsp");
        dispatcher.forward(request, response);
    }
}