package com.mycompany.controller;

import com.mycompany.model.Profile;
import com.mycompany.model.Experience;
import com.mycompany.model.Education;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/my-cv")
public class CVServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Create and populate Profile object
        Profile myProfile = new Profile();
        myProfile.setName("Muhammad Nazif Bin Udin");
        myProfile.setEmail("2025157963@student.uitm.edu.my");
        myProfile.setPhone("+60 11-697 96891");
        myProfile.setSummary("Collaborative software developer with expertise in modern technologies and a commitment to writing clean, efficient code. Looking for opportunities to work with talented teams on meaningful projects and deliver quality software solutions.");
        myProfile.setProfilePicture("images/nazif.jpg");
        
        // Create Experiences list
        List<Experience> experiences = new ArrayList<>();
        experiences.add(new Experience(
            "Intern Developer", 
            "SMK Kandis", 
            "2023 - 2024", 
            "Developed Booking Room Management System using PHP and MySQL, delivering reliable solutions with strong backend functionality and database management."
        ));
        myProfile.setExperiences(experiences);
        
        // Create Educations list
        List<Education> educations = new ArrayList<>();
        educations.add(new Education(
            "Diploma in Computer Science", 
            "University Technology Mara", 
            "2024"
        ));
        educations.add(new Education(
            "Bachelor in Computer Science (Honours)", 
            "University Technology Mara", 
            "2027"
        ));
        myProfile.setEducations(educations);
        
        // Store the model in request attribute
        request.setAttribute("profile", myProfile);
        
        // Forward to the view
        RequestDispatcher dispatcher = request.getRequestDispatcher("/cv.jsp");
        dispatcher.forward(request, response);
    }
}