<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Home Page</title>

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.x.x/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.x.x/css/all.min.css" />

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Indie+Flower&family=Dancing+Script:wght@700&display=swap" rel="stylesheet">

    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css">

    <style>
        * {
            margin: 0px;
            padding: 0px;
            box-sizing: border-box;
        }

        h2 {
            font-family: Indie Flower, serif;
            font-weight: bold;
            letter-spacing: 10px;
            font-size: 30px;
            border-radius: 20px 0px 20px 0px;
            animation-duration: 20s;
            animation-name: bg-color;
            animation-iteration-count: infinite;
            animation-timing-function: linear;
        }

        @keyframes bg-color {
            0% {
                background-color: dark;
                color: yellow;
                box-shadow: 0px 0px 15px blue;
            }
            25% {
                background-color: darked;
                color: white;
                box-shadow: 0px 0px 15px white;
            }
            50% {
                background-color: blueviolet;
                color: bisque;
                box-shadow: 0px 0px 15px deeppink;
            }
            75% {
                background-color: teal;
                color: red;
                box-shadow: 0px 0px 15px yellow;
            }
            100% {
                background-color: black;
                color: yellow;
                box-shadow: 0px 0px 15px blue;
            }
        }

        .display-6:hover {
            color: white;
            text-shadow: 5px 5px 10px black;
        }

        .bg-info {
            background: linear-gradient(indigo, teal, pink, darkslategray);
        }

        input:hover {
            box-shadow: 0px 0px 14px darkslategray;
            border: 3px solid blue;
        }

        select:hover {
            box-shadow: 0px 0px 14px darkslategray;
            border: 3px solid blue;
        }
    </style>
</head>
<body>
    <div class="col-12">
        <h2 class="text-center ms-0">
            <marquee>Welcome to Global Quest Technologies</marquee>
        </h2>
    </div>

    <div class="container-fluid">
        <div class="row">
            <div class="col-md-4 bg-info animate__animated animate__backInRight"
                 style="box-shadow: 0px 0px 15px black;">

                <p class="display-6 fw-bold text-center mb-0"
                   style="font-family: Dancing Script, serif;">
                    Student Registration
                </p>
                <hr>

                <form action="/StudentCourseManagementSystem/SaveRecord">
                    <div class="form-floating mb-3 mt-0">
                        <input type="text" placeholder="Student Id"
                               id="sid" name="sid"
                               class="form-control form-control-sm">
                        <label for="#sid" class="form-label">Student Id</label>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="text" placeholder="Student Name" id="fn"
                               name="fn" class="form-control">
                        <label for="#fn" class="form-label">Student Name</label>
                    </div>

                    <div class="mb-3">
                        <select name="gender" class="form-select">
                            <option value="">-- Select Gender --</option>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <select name="city" class="form-select">
                            <option value="">Select City --</option>
                            <option value="Hyderabad">Hyderabad</option>
                            <option value="Bengalore">Bengalore</option>
                            <option value="Pune">Pune</option>
                            <option value="Kadapa">Kadapa</option>
                            <option value="Anantapur">Anantapur</option>
                        </select>
                    </div>

                    <div class="mb-3">
                        <select name="course" class="form-select" id="course">
                            <option value="">-- Select Course --</option>
                            <option value="Java Full Stack">Java Full Stack</option>
                            <option value="Python Full Stack">Python Full Stack</option>
                            <option value="Testing">Testing</option>
                            <option value="Frontend Technologies">Frontend Technologies</option>
                            <option value="MySQL">MySQL</option>
                            <option value="Data Science">Data Science</option>
                            <option value="Data Analytics">Data Analytics</option>
                        </select>
                    </div>

                    <div class="form-floating mb-3">
                        <input type="text" placeholder="Amount to be Paid"
                               id="amount" name="amount"
                               class="form-control" value="0">
                        <label for="#amount" class="form-label">Amount to be Paid</label>
                    </div>

                    <div class="mt-4 d-grid gap-2">
                        <input type="submit" value="REGISTER"
                               class="btn btn-outline-dark fst-italic fs-5 fw-bold"
                               style="letter-spacing: 4px;">
                    </div>
                </form>
            </div>

            <div class="col-md-8">
    <img src="<%= request.getContextPath() %>/image/Office1.jpg"
         alt="Image not available"
         height="540px" width="100%">
</div>
        </div>
    </div>

    <script>
        let amountToBePaid = () => {
            let amountBox = document.querySelector("#amount");
            if (courseBox.value === "Java Full Stack") {
                amountBox.value = 35000;
            } else if (courseBox.value === "Python Full Stack") {
                amountBox.value = 32000;
            } else if (courseBox.value === "Testing") {
                amountBox.value = 17000;
            } else if (courseBox.value === "Frontend Technologies") {
                amountBox.value = 22000;
            } else if (courseBox.value === "MySQL") {
                amountBox.value = 12000;
            } else if (courseBox.value === "Data Science") {
                amountBox.value = 48000;
            } else if (courseBox.value === "Data Analytics") {
                amountBox.value = 23000;
            } else {
                amountBox.value = 0;
            }
        }

        let courseBox = document.querySelector("#course");
        courseBox.addEventListener("change", function () {
            amountToBePaid();
        });
    </script>

    <!-- Bootstrap JS CDN -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.x.x/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
