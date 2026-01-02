

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Your Professional CV</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #FF7F50; /* Coral Red */
            --secondary-color: #DC143C; /* Crimson */
            --accent-color: #f8f7f2; /* Light Cream */
            --dark-color: #2C3E50; /* Dark Blue */
            --light-bg: #f8f9fa;
        }
        
        body { 
            background: linear-gradient(135deg, var(--light-bg) 0%, #e9ecef 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
        }
        
        .form-section { 
            background: white; 
            border-radius: 15px; 
            padding: 2.5rem; 
            margin-bottom: 2.5rem; 
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            border-left: 4px solid var(--primary-color);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .form-section:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(255, 127, 80, 0.15);
        }
        
        .profile-preview-container { 
            width: 140px; 
            height: 140px; 
            border-radius: 50%; 
            border: 4px solid var(--primary-color); 
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto;
            background: linear-gradient(135deg, var(--accent-color) 0%, #ffffff 100%);
            box-shadow: 0 6px 15px rgba(255, 127, 80, 0.2);
            transition: all 0.3s ease;
            overflow: hidden; /* Ensure content stays within circle */
        }
        
        .profile-preview-container:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(255, 127, 80, 0.3);
        }
        
        .profile-preview { 
            width: 100%; 
            height: 100%; 
            border-radius: 50%; 
            object-fit: cover; 
            display: none;
        }
        
        .file-upload-container { 
            border: 2px dashed #dee2e6; 
            border-radius: 12px; 
            padding: 2rem; 
            text-align: center; 
            transition: all 0.3s ease;
            background: linear-gradient(135deg, #f8f9fa 0%, #ffffff 100%);
        }
        
        .file-upload-container:hover { 
            border-color: var(--primary-color); 
            background: linear-gradient(135deg, #ffffff 0%, var(--accent-color) 100%);
            transform: translateY(-2px);
        }
        
        .file-upload-container.dragover { 
            border-color: var(--primary-color); 
            background: linear-gradient(135deg, var(--accent-color) 0%, #ffffff 100%);
        }
        
        .btn-primary-custom {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            border: none;
            color: white;
            padding: 0.8rem 2rem;
            border-radius: 30px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 6px 20px rgba(255, 127, 80, 0.3);
        }
        
        .btn-primary-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(255, 127, 80, 0.4);
            color: white;
        }
        
        .btn-outline-custom {
            border: 2px solid var(--primary-color);
            color: var(--primary-color);
            background: transparent;
            padding: 0.8rem 2rem;
            border-radius: 30px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-outline-custom:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 127, 80, 0.2);
        }

        /* Updated Back Button Styles */
        .btn-back-custom {
            border: 2px solid var(--dark-color);
            color: var(--dark-color);
            background: transparent;
            padding: 0.8rem 2rem;
            border-radius: 30px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-back-custom:hover {
            background: var(--dark-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(44, 62, 80, 0.2);
        }
        
        .form-label {
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 0.5rem;
        }
        
        .form-control, .form-select {
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 0.75rem 1rem;
            transition: all 0.3s ease;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 127, 80, 0.15);
        }
        
        .section-title {
            color: var(--dark-color);
            font-weight: 700;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .section-title i {
            color: var(--primary-color);
            font-size: 1.5rem;
        }
        
        .alert-info {
            background: linear-gradient(135deg, var(--accent-color) 0%, #ffffff 100%);
            border: 1px solid var(--primary-color);
            border-left: 4px solid var(--primary-color);
            color: var(--dark-color);
        }
        
        .text-primary {
            color: var(--primary-color) !important;
        }
        
        .hero-section {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white;
            border-radius: 20px;
            padding: 3rem 2rem;
            margin-bottom: 3rem;
            box-shadow: 0 15px 35px rgba(255, 127, 80, 0.2);
        }
        
        .experience-entry, .education-entry {
            background: linear-gradient(135deg, #f8fafc 0%, #ffffff 100%);
            border-radius: 10px;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            border-left: 4px solid var(--primary-color);
            transition: all 0.3s ease;
        }
        
        .experience-entry:hover, .education-entry:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.08);
        }
        
        .btn-remove {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            border: none;
            color: white;
            transition: all 0.3s ease;
        }
        
        .btn-remove:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(220, 53, 69, 0.3);
            color: white;
        }
        
        /* Required field indicator */
        .required-field::after {
            content: " *";
            color: var(--secondary-color);
        }
    </style>
</head>
<body class="bg-light">
    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <!-- Hero Section -->
                <div class="hero-section text-center">
                    <h1 class="display-4 fw-bold mb-3">Create Your Professional CV</h1>
                    <p class="lead mb-0">Fill in your details to generate a beautiful, professional CV</p>
                </div>

                <form action="add-new" method="POST" enctype="multipart/form-data" id="cvForm">
                    <!-- Personal Information -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="bi bi-person-circle"></i>Personal Information
                        </h3>
                        
                        <!-- Profile Picture Upload -->
                        <div class="row mb-4">
                            <div class="col-md-6">
                                <label class="form-label required-field">Profile Picture</label>
                                <div class="file-upload-container" id="fileUploadContainer">
                                    <i class="bi bi-cloud-arrow-up display-4 mb-3" style="color: var(--primary-color);"></i>
                                    <p class="text-muted mb-3">Drag & drop your profile picture here or click to browse</p>
                                    <input type="file" class="form-control d-none" name="profilePicture" 
                                           id="profilePicture" accept="image/*" required>
                                    <button type="button" class="btn btn-primary-custom" id="chooseFileBtn">
                                        <i class="bi bi-folder2-open me-1"></i>Choose File
                                    </button>
                                    <div class="mt-3">
                                        <small class="text-muted">Accepted formats: JPG, PNG, GIF. Max size: 2MB</small>
                                    </div>
                                </div>
                                <div id="fileInfo" class="mt-2 d-none">
                                    <div class="alert alert-info d-flex align-items-center">
                                        <i class="bi bi-check-circle-fill text-success me-2"></i>
                                        <span id="fileName" class="fw-semibold"></span>
                                        <button type="button" class="btn-close ms-auto" id="clearFileBtn"></button>
                                    </div>
                                </div>
                            </div>
                            <div class="col-md-6 text-center">
                                <h6 class="mb-3 fw-bold" style="color: var(--dark-color);">Profile Preview</h6>
                                <div class="profile-preview-container">
                                    <img id="profilePreview" class="profile-preview" alt="Profile Preview">
                                </div>
                                <div class="mt-3">
                                    <small class="text-muted">Preview will update after file selection</small>
                                </div>
                            </div>
                        </div>
                        
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label required-field">Full Name</label>
                                <input type="text" class="form-control" name="name" required placeholder="Enter your full name">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label required-field">Email</label>
                                <input type="email" class="form-control" name="email" required placeholder="Enter your email address">
                            </div>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label required-field">Phone Number</label>
                                <input type="tel" class="form-control" name="phone" required placeholder="Enter your phone number">
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label required-field">Professional Summary</label>
                            <textarea class="form-control" name="summary" rows="4" required placeholder="Brief description of your professional background, skills, and achievements..."></textarea>
                        </div>
                    </div>

                    <!-- Work Experience Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="bi bi-briefcase"></i>Work Experience
                        </h3>
                        <div id="experience-container">
                            <div class="experience-entry">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required-field">Job Title</label>
                                        <input type="text" class="form-control" name="jobTitle" required placeholder="e.g., Software Engineer">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required-field">Company</label>
                                        <input type="text" class="form-control" name="company" required placeholder="e.g., Google Inc.">
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required-field">Duration</label>
                                        <input type="text" class="form-control" name="duration" required placeholder="e.g., 2020 - 2022">
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label required-field">Description</label>
                                    <textarea class="form-control" name="description" rows="3" required placeholder="Describe your responsibilities and achievements..."></textarea>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-outline-custom" onclick="addExperience()">
                            <i class="bi bi-plus-circle me-1"></i>Add Another Experience
                        </button>
                    </div>

                    <!-- Education Section -->
                    <div class="form-section">
                        <h3 class="section-title">
                            <i class="bi bi-mortarboard"></i>Education
                        </h3>
                        <div id="education-container">
                            <div class="education-entry">
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required-field">Degree/Certificate</label>
                                        <input type="text" class="form-control" name="degree" required placeholder="e.g., Bachelor of Computer Science">
                                    </div>
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required-field">Institution</label>
                                        <input type="text" class="form-control" name="institution" required placeholder="e.g., University of Technology">
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6 mb-3">
                                        <label class="form-label required-field">Graduation Year</label>
                                        <input type="text" class="form-control" name="graduationYear" required placeholder="e.g., 2020">
                                    </div>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-outline-custom" onclick="addEducation()">
                            <i class="bi bi-plus-circle me-1"></i>Add Another Education
                        </button>
                    </div>

                    <!-- Submit Button with Updated Back Button -->
                    <div class="text-center mt-4">
                        <div class="d-flex justify-content-center gap-3">
                            <a href="index.html" class="btn btn-back-custom btn-lg px-4">
                                <i class="bi bi-arrow-left me-2"></i>Back
                            </a>
                            <button type="submit" class="btn btn-primary-custom btn-lg px-5">
                                <i class="bi bi-file-earmark-text me-2"></i>Generate CV
                            </button>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        // File upload handling - FIXED VERSION
        document.addEventListener('DOMContentLoaded', function() {
            const fileUploadContainer = document.getElementById('fileUploadContainer');
            const profilePictureInput = document.getElementById('profilePicture');
            const profilePreview = document.getElementById('profilePreview');
            const fileInfo = document.getElementById('fileInfo');
            const fileName = document.getElementById('fileName');
            const chooseFileBtn = document.getElementById('chooseFileBtn');
            const clearFileBtn = document.getElementById('clearFileBtn');

            console.log('File upload script loaded'); // Debug log

            // Click handler for choose file button
            chooseFileBtn.addEventListener('click', function() {
                console.log('Choose file button clicked'); // Debug log
                profilePictureInput.click();
            });

            // File input change handler
            profilePictureInput.addEventListener('change', handleFileSelect);

            // Clear file handler
            clearFileBtn.addEventListener('click', clearFile);

            // Drag and drop functionality
            fileUploadContainer.addEventListener('dragover', (e) => {
                e.preventDefault();
                fileUploadContainer.classList.add('dragover');
            });

            fileUploadContainer.addEventListener('dragleave', () => {
                fileUploadContainer.classList.remove('dragover');
            });

            fileUploadContainer.addEventListener('drop', (e) => {
                e.preventDefault();
                fileUploadContainer.classList.remove('dragover');
                const files = e.dataTransfer.files;
                if (files.length > 0) {
                    profilePictureInput.files = files;
                    handleFileSelect({ target: profilePictureInput });
                }
            });

            function handleFileSelect(event) {
                const file = event.target.files[0];
                console.log('File selected:', file); // Debug log
                
                if (file) {
                    // Validate file type
                    const validTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif'];
                    if (!validTypes.includes(file.type)) {
                        alert('Please select a valid image file (JPG, PNG, GIF)');
                        clearFile();
                        return;
                    }

                    // Validate file size (2MB)
                    if (file.size > 2 * 1024 * 1024) {
                        alert('File size must be less than 2MB');
                        clearFile();
                        return;
                    }

                    // Display file info
                    fileName.textContent = file.name;
                    fileInfo.classList.remove('d-none');

                    // Create preview
                    const reader = new FileReader();
                    reader.onload = function(e) {
                        console.log('File reader loaded'); // Debug log
                        profilePreview.src = e.target.result;
                        profilePreview.style.display = 'block';
                    };
                    reader.onerror = function(e) {
                        console.error('File reader error:', e); // Debug log
                        alert('Error reading file. Please try another image.');
                        clearFile();
                    };
                    reader.readAsDataURL(file);
                }
            }

            function clearFile() {
                console.log('Clearing file'); // Debug log
                profilePictureInput.value = '';
                fileInfo.classList.add('d-none');
                profilePreview.style.display = 'none';
                profilePreview.src = '';
            }
        });

        function addExperience() {
            const container = document.getElementById('experience-container');
            const newEntry = document.createElement('div');
            newEntry.className = 'experience-entry';
            newEntry.innerHTML = `
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label required-field">Job Title</label>
                        <input type="text" class="form-control" name="jobTitle" required placeholder="e.g., Software Engineer">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label required-field">Company</label>
                        <input type="text" class="form-control" name="company" required placeholder="e.g., Google Inc.">
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label required-field">Duration</label>
                        <input type="text" class="form-control" name="duration" required placeholder="e.g., 2020 - 2022">
                    </div>
                </div>
                <div class="mb-3">
                    <label class="form-label required-field">Description</label>
                    <textarea class="form-control" name="description" rows="3" required placeholder="Describe your responsibilities and achievements..."></textarea>
                </div>
                <button type="button" class="btn btn-remove btn-sm" onclick="this.parentElement.remove()">
                    <i class="bi bi-trash me-1"></i>Remove Experience
                </button>
            `;
            container.appendChild(newEntry);
        }

        function addEducation() {
            const container = document.getElementById('education-container');
            const newEntry = document.createElement('div');
            newEntry.className = 'education-entry';
            newEntry.innerHTML = `
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label required-field">Degree/Certificate</label>
                        <input type="text" class="form-control" name="degree" required placeholder="e.g., Bachelor of Computer Science">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label required-field">Institution</label>
                        <input type="text" class="form-control" name="institution" required placeholder="e.g., University of Technology">
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label required-field">Graduation Year</label>
                        <input type="text" class="form-control" name="graduationYear" required placeholder="e.g., 2020">
                    </div>
                </div>
                <button type="button" class="btn btn-remove btn-sm" onclick="this.parentElement.remove()">
                    <i class="bi bi-trash me-1"></i>Remove Education
                </button>
            `;
            container.appendChild(newEntry);
        }
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>