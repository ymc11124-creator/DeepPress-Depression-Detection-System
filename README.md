# DeepPress

A web-based system that allows users to analyze and understand their probability of experiencing depression, based on data-driven assessment. Built as a final year project.

## Overview

DeepPress combines a web application front-end with a machine learning model to provide users with an indicative analysis of depression probability. Users interact with the system through a web interface, and their input data is processed by a Python-based predictive model to generate results.

**Disclaimer:** This system is intended as an educational/academic tool and does not constitute a medical diagnosis. Users showing signs of depression should be encouraged to consult a qualified mental health professional.

## Features

- **User data input** — users provide relevant information through the web interface
- **Depression probability analysis** — submitted data is processed through a machine learning model to generate a probability/likelihood result
- **Result presentation** — the analysis outcome is displayed back to the user in an understandable format

## Tech Stack

| Layer | Technology |
|---|---|
| Front-end | HTML5, JavaScript |
| Back-end | C#, ASP.NET |
| Service Layer | WCF (Windows Communication Foundation) |
| Database | Microsoft SQL Server (MSSQL) |
| Machine Learning Model | Python (developed in Visual Studio Code) |

## Architecture

DeepPress integrates a traditional web application stack with a Python-based ML model:

1. **Front-end (HTML5/JavaScript)** — captures user input through the web interface.
2. **Back-end (ASP.NET, C#, WCF)** — receives the submitted data via WCF services, handles business logic, and manages communication with the database.
3. **Python Model Integration** — the back-end invokes the Python script, passing the collected data through to it for processing.
4. **Python Model** — analyzes the input data and returns a probability result, which is passed back to the back-end and displayed to the user.
5. **Database (MSSQL)** — stores user data, submissions, and results.

```
User (Browser)
   │  HTML5 / JavaScript
   ▼
ASP.NET Front-end
   │  WCF Service Call
   ▼
C# / WCF Back-end  ──────►  Python Model (script invocation)
   │                              │
   ▼                              ▼
MSSQL Database            Probability Result
   │                              │
   └───────────► Result displayed to user
```

## Getting Started

### Prerequisites
- Visual Studio (2019 or later recommended) — for the ASP.NET/WCF back-end
- Visual Studio Code — for the Python model
- Python (with required libraries for the model, e.g., pandas, scikit-learn — update based on your actual dependencies)
- Microsoft SQL Server (Express or full edition)
- IIS or IIS Express for hosting the ASP.NET application

### Setup
1. Clone the repository:
   ```
   git clone https://github.com/<your-username>/deeppress.git
   ```
2. Open the solution file (`.sln`) in Visual Studio for the web application and WCF services.
3. Open the Python model folder in Visual Studio Code, and install required Python dependencies:
   ```
   pip install -r requirements.txt
   ```
4. Update the connection string in `Web.config` to point to your local SQL Server instance.
5. Update the file path in the back-end code that points to the Python script, if needed.
6. Run the database setup scripts (if included) to create the required tables.
7. Build and run the ASP.NET solution (F5) to launch the web application.

## Project Structure

```
DeepPress/
├── DeepPress.Web/          # ASP.NET + HTML5/JavaScript front-end
├── DeepPress.Services/     # WCF service layer
├── DeepPress.Data/         # Database access / models
├── PythonModel/            # Python script(s) for depression probability analysis
└── Database/                # SQL scripts (if applicable)
```

## Future Improvements

- Improve model accuracy with a larger/more diverse training dataset
- Add data visualization for user results
- Provide resource links (helplines, mental health support) alongside results
- Migrate Python model integration to a REST API for better scalability

## Author

Final year project by Marcus.
