package com.mycompany.model;

import java.util.List;

public class Profile {
    private String name;
    private String email;
    private String phone;
    private String summary;
    private String profilePicture;
    private List<Experience> experiences;
    private List<Education> educations;

    // Constructors
    public Profile() {}
    
    public Profile(String name, String email, String phone, String summary, String profilePicture) {
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.summary = summary;
        this.profilePicture = profilePicture;
    }

    // Getters and Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getSummary() { return summary; }
    public void setSummary(String summary) { this.summary = summary; }
    
    public String getProfilePicture() { return profilePicture; }
    public void setProfilePicture(String profilePicture) { this.profilePicture = profilePicture; }
    
    public List<Experience> getExperiences() { return experiences; }
    public void setExperiences(List<Experience> experiences) { this.experiences = experiences; }
    
    public List<Education> getEducations() { return educations; }
    public void setEducations(List<Education> educations) { this.educations = educations; }
}