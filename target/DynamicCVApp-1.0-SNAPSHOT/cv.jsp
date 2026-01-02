<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${profile.name}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #FF7F50; /* Coral Red */
            --secondary-color: #DC143C; /* Crimson */
            --accent-color: #f8f7f2; /* Light Cream */
            --dark-color: #2C3E50; /* Dark Blue */
            --text-dark: #2C3E50;
            --text-light: #6b7280;
        }
        
        body { 
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
        }
        .cv-container {
            max-width: 1200px;
            margin: 2rem auto;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
            border-radius: 18px;
            overflow: hidden;
            background: white;
        }
        .sidebar {
            background: linear-gradient(160deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            padding: 2.5rem 2rem;
            height: 100%;
            position: relative;
        }
        .sidebar::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, var(--accent-color), #FFA07A);
        }
        .main-content {
            background-color: white;
            padding: 2.5rem;
        }
        .profile-img-container {
            width: 200px;
            height: 200px;
            border-radius: 50%;
            border: 6px solid rgba(255, 255, 255, 0.9);
            overflow: hidden;
            margin: 0 auto 2rem;
            box-shadow: 0 12px 30px rgba(0, 0, 0, 0.2);
            transition: transform 0.4s ease;
        }
        .profile-img-container:hover {
            transform: scale(1.05);
        }
        .profile-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .default-avatar {
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, #ffffff 0%, #f8f9fa 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary-color);
            font-size: 4.5rem;
        }
        .section-title { 
            color: var(--text-dark); 
            padding-bottom: 0.7rem; 
            margin-bottom: 1.8rem;
            font-weight: 700;
            position: relative;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .section-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 60px;
            height: 4px;
            background: var(--primary-color);
            border-radius: 2px;
        }
        .section-title i {
            color: var(--primary-color);
            font-size: 1.5rem;
        }
        .sidebar-title {
            color: white;
            padding-bottom: 0.7rem;
            margin-bottom: 1.5rem;
            font-weight: 600;
            position: relative;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .sidebar-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 0;
            width: 50px;
            height: 3px;
            background: var(--accent-color);
            border-radius: 2px;
        }
        .sidebar-title i {
            color: var(--accent-color);
        }
        .contact-info {
            list-style: none;
            padding-left: 0;
        }
        .contact-info li {
            margin-bottom: 1rem;
            display: flex;
            align-items: flex-start;
            padding: 0.5rem 0;
            transition: all 0.3s ease;
            border-radius: 8px;
            padding-left: 10px;
        }
        .contact-info li:hover {
            transform: translateX(8px);
            background: rgba(255, 255, 255, 0.15);
        }
        .contact-info i {
            margin-right: 12px;
            margin-top: 3px;
            width: 20px;
            color: var(--accent-color);
            font-size: 1.2rem;
        }
        .job-item, .edu-item, .about-item {
            margin-bottom: 2rem;
            padding: 1.8rem;
            border-radius: 12px;
            background: #f8fafc;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.08);
            border-left: 5px solid var(--primary-color);
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }
        .job-item::before, .edu-item::before, .about-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 3px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            opacity: 0;
            transition: opacity 0.3s ease;
        }
        .job-item:hover::before, .edu-item:hover::before, .about-item:hover::before {
            opacity: 1;
        }
        .job-item:hover, .edu-item:hover, .about-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(255, 127, 80, 0.15);
        }
        .job-item:last-child, .edu-item:last-child, .about-item:last-child {
            margin-bottom: 0;
        }
        .job-title, .edu-degree, .about-title {
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 0.5rem;
            font-size: 1.3rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .job-title i, .edu-degree i, .about-title i {
            color: var(--primary-color);
            font-size: 1.2rem;
        }
        .job-company, .edu-institution {
            color: var(--primary-color);
            font-weight: 600;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            font-size: 1.1rem;
        }
        .job-company::before, .edu-institution::before {
            content: '▸';
            margin-right: 10px;
            color: var(--secondary-color);
            font-size: 1.2rem;
        }
        
        /* Updated Year/Duration Styling */
        .job-duration, .edu-year {
            color: var(--text-light);
            font-style: italic;
            font-size: 0.95rem;
            background: rgba(255, 127, 80, 0.1);
            padding: 0.4rem 1rem;
            border-radius: 20px;
            display: inline-block;
            margin-bottom: 1rem;
            border: 1px solid rgba(255, 127, 80, 0.2);
        }
        
        .edu-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 0.5rem;
            flex-wrap: wrap;
            gap: 1rem;
        }
        
        .edu-institution-wrapper {
            display: flex;
            align-items: center;
            flex: 1;
        }
        
        .edu-year-right {
            color: var(--primary-color);
            font-weight: 600;
            font-size: 1rem;
            background: rgba(255, 127, 80, 0.1);
            padding: 0.3rem 0.8rem;
            border-radius: 15px;
            border: 1px solid rgba(255, 127, 80, 0.2);
        }
        
        .job-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 0.5rem;
            flex-wrap: wrap;
            gap: 1rem;
        }
        
        .job-company-wrapper {
            display: flex;
            align-items: center;
            flex: 1;
        }
        
        .job-duration-right {
            color: var(--primary-color);
            font-weight: 600;
            font-size: 1rem;
            background: rgba(255, 127, 80, 0.1);
            padding: 0.3rem 0.8rem;
            border-radius: 15px;
            border: 1px solid rgba(255, 127, 80, 0.2);
        }
        
        .job-description, .edu-details, .about-description {
            margin-top: 0.8rem;
            color: var(--text-dark);
            line-height: 1.7;
            font-size: 1.05rem;
        }
        .about-item {
            border-left: 5px solid var(--secondary-color);
        }
        .name-title {
            font-weight: 700;
            text-align: center;
            margin-bottom: 2rem;
            position: relative;
            padding-bottom: 1.2rem;
            font-size: 2rem;
        }
        .name-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 4px;
            background: var(--accent-color);
            border-radius: 2px;
        }
        .btn-custom {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            border: none;
            color: white;
            padding: 0.8rem 1.8rem;
            border-radius: 30px;
            font-weight: 600;
            transition: all 0.4s ease;
            box-shadow: 0 6px 20px rgba(255, 127, 80, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        .btn-custom:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 127, 80, 0.4);
            color: white;
        }
        .section-divider {
            height: 1px;
            background: linear-gradient(90deg, transparent, var(--primary-color), transparent);
            margin: 2.5rem 0;
        }
        @media (max-width: 768px) {
            .sidebar {
                text-align: center;
            }
            .contact-info li {
                justify-content: center;
            }
            .cv-container {
                margin: 1rem;
            }
            .section-title {
                justify-content: center;
            }
            .edu-header, .job-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 0.5rem;
            }
            .edu-year-right, .job-duration-right {
                align-self: flex-start;
            }
        }
    </style>
</head>
<body>
    <div class="container-fluid py-4">
        <div class="cv-container">
            <div class="row g-0">
                <!-- Sidebar -->
                <div class="col-lg-4">
                    <div class="sidebar">
                        <!-- Profile Picture -->
                        <div class="profile-img-container">
                            <c:choose>
                                <c:when test="${not empty profile.profilePicture}">
                                    <img src="${profile.profilePicture}" alt="${profile.name}" class="profile-img">
                                </c:when>
                                <c:otherwise>
                                    <div class="default-avatar">
                                        <i class="bi bi-person-circle"></i>
                                    </div>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        
                        <!-- Name -->
                        <h1 class="name-title">${profile.name}</h1>
                        
                        <!-- Contact Information -->
                        <h4 class="sidebar-title">
                            <i class="bi bi-person-lines-fill"></i>Contact
                        </h4>
                        <ul class="contact-info">
                            <li><i class="bi bi-envelope-fill"></i> ${profile.email}</li>
                            <li><i class="bi bi-telephone-fill"></i> ${profile.phone}</li>
                        </ul>
                    </div>
                </div>
                
                <!-- Main Content -->
                <div class="col-lg-8">
                    <div class="main-content">
                        <!-- About Me Section -->
                        <h3 class="section-title">
                            <i class="bi bi-person-badge"></i>About Me
                        </h3>
                        <div class="about-item">
                            <div class="about-title">
                                <i class="bi bi-info-circle"></i>Professional Summary
                            </div>
                            <div class="about-description">${profile.summary}</div>
                        </div>

                        <div class="section-divider"></div>
                        
                        <!-- Work Experience -->
                        <h3 class="section-title">
                            <i class="bi bi-briefcase-fill"></i>Work Experience
                        </h3>
                        <c:forEach var="exp" items="${profile.experiences}">
                            <div class="job-item">
                                <div class="job-title">
                                    <i class="bi bi-building"></i>${exp.jobTitle}
                                </div>
                                <div class="job-header">
                                    <div class="job-company-wrapper">
                                        <div class="job-company">${exp.company}</div>
                                    </div>
                                    <div class="job-duration-right">${exp.duration}</div>
                                </div>
                                <div class="job-description">${exp.description}</div>
                            </div>
                        </c:forEach>

                        <div class="section-divider"></div>
                        
                        <!-- Education -->
                        <h3 class="section-title">
                            <i class="bi bi-mortarboard-fill"></i>Education
                        </h3>
                        <c:forEach var="edu" items="${profile.educations}">
                            <div class="edu-item">
                                <div class="edu-degree">
                                    <i class="bi bi-book-half"></i>${edu.degree}
                                </div>
                                <div class="edu-header">
                                    <div class="edu-institution-wrapper">
                                        <div class="edu-institution">${edu.institution}</div>
                                    </div>
                                    <div class="edu-year-right">${edu.graduationYear}</div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Back Button -->
        <div class="text-center mt-4">
            <a href="index.html" class="btn btn-custom">
                <i class="bi bi-arrow-left me-2"></i>Home
            </a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>