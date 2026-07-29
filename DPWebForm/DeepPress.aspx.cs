using DPWebForm.DPServiceReference;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DPWebForm
{
    public partial class DeepPress : System.Web.UI.Page
    {
        DPServiceClient dpClient = new DPServiceClient();

        private static readonly string PythonExe = @"C:\VS Studio\venv\Scripts\python.exe";
        private static readonly string InferenceScript = @"C:\VS Studio\inference.py";
        private static readonly string EdfQueueDir = @"C:\VS Studio\edf_queue\";

        #region Load Specific Data
        private void StatusCount()
        {
            var patients = dpClient.Patients_GetAll().ToList().Count();
            var eeg = dpClient.EEGRecords_GetAll().ToList().Count();

            if (patients > 0)
            {
                totalPatients.InnerText = patients.ToString();
            }

            if (eeg > 0)
            {
                totalSessions.InnerText = eeg.ToString();
            }
        }

        private void LoadDoctorSessions()
        {
            if (hfUserRole.Value.ToLower().Trim() != "doctor") return;

            var sessions = dpClient.EEGRecords_GetAll();

            rptDoctorSessions.DataSource = sessions;
            rptDoctorSessions.DataBind();

            rptDcotorPatientReport.DataSource = sessions;
            rptDcotorPatientReport.DataBind();

            // ── ADD THESE LINES ──
            // Build a PkId → FilePath map and inject it into the page
            var fileMap = sessions.Where(s => !string.IsNullOrEmpty(s.FilePath)).ToDictionary(s => s.PkId, s => s.FilePath);

            string json = Newtonsoft.Json.JsonConvert.SerializeObject(fileMap);

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "dpFileMap",
                "window.__dpFileMap = " + json + ";",
                addScriptTags: true
            );
            // ── END ADD ──
        }

        private void LoadPatientSessions()
        {
            if (hfUserRole.Value.ToLower().Trim() != "patient") return;  // ← change this
            //if (Session["UserPkId"] == null) return;

            int userPkId = (int)Session["UserPkId"];

            var patientSessions = dpClient.EEGRecords_GetBySubmittedBy(userPkId);

            rptPatientSessions.DataSource = patientSessions;
            rptPatientSessions.DataBind();

            rptPatientReports.DataSource = patientSessions;
            rptPatientReports.DataBind();

            // ── Inject file map for View/Download buttons ──
            var fileMap = patientSessions != null
                ? patientSessions
                    .Where(s => !string.IsNullOrEmpty(s.FilePath))
                    .ToDictionary(s => s.PkId, s => s.FilePath)
                : new Dictionary<int, string>();

            string fileMapJson = Newtonsoft.Json.JsonConvert.SerializeObject(fileMap);

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "dpFileMap",
                "window.__dpFileMap = " + fileMapJson + ";",
                addScriptTags: true
            );
        }

        private void LoadModelMetrics()
        {
            string acc = "null";
            string sens = "null";
            string f1 = "null";
            string mode = "Demo";

            var metric = dpClient.ModelMetrics_GetById(1);

            if (metric != null)
            {
                acc = metric.Accuracy > 0 ? metric.Accuracy.ToString("0.00") : "null";
                sens = metric.Sensitivity > 0 ? metric.Sensitivity.ToString("0.00") : "null";
                f1 = metric.F1Score > 0 ? metric.F1Score.ToString("0.00") : "null";
                mode = !string.IsNullOrEmpty(metric.Mode) ? metric.Mode : "Live";
            }

            string js = string.Format(
                "window.__dpModelMetrics = {{ val_acc:{0}, val_sens:{1}, val_f1:{2}, mode:'{3}' }};",
                acc, sens, f1, mode
            );

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "dpModelMetrics",
                js,
                addScriptTags: true
            );
        }

        private void DurationCount()
        {
            var duration = dpClient.EEGRecords_GetAll().ToList();

            var avgDuration = duration.Average(d => d.DurationSeconds);

            int minutes = (int)(avgDuration / 60);
            int seconds = (int)(avgDuration % 60);

            string format = $"{minutes}: {seconds}";

            avgDur.InnerText = format;
        }

        private void LoadRiskDistrubution()
        {
            int total = dpClient.EEGRecords_GetAll().Count();
            int lowCount = dpClient.EEGRecords_GetByParam("Healthy").Count();
            int highCount = dpClient.EEGRecords_GetByParam("MDD").Count();

            if (lowCount > 0 && highCount > 0)
            {
                double lowPct = Math.Round((double)lowCount / total * 100, 1);
                double highPct = Math.Round((double)highCount / total * 100, 1);

                hfLowPct.Value = lowPct.ToString();
                hfHighPct.Value = highPct.ToString();
            }
        }

        private void LoadHighRiskCount()
        {
            int highRisk = dpClient.EEGRecords_GetByParam("MDD").Count();

            if (highRisk > 0)
            {
                highRiskC.InnerText = highRisk.ToString();
            }
        }

        private void AvgModelConfidenceCount()
        {
            var confidence = dpClient.EEGRecords_GetAll();

            var avgConf = confidence.Average(x => x.Confidence);

            avgConfidence.InnerText = $"{avgConf:F2}%";
        }

        private string RunInference(string patientPkId, string edfPath, string submittedBy)
        {
            string logPath = @"C:\VS Studio\inference_log.txt";

            try
            {
                File.AppendAllText(logPath, "\n=== " + DateTime.Now + " ===\n");
                File.AppendAllText(logPath, "C# RunInference called\n");
                File.AppendAllText(logPath, "patientPkId: " + patientPkId + "\n");
                File.AppendAllText(logPath, "edfPath: " + edfPath + "\n");
                File.AppendAllText(logPath, "PythonExe: " + PythonExe + "\n");
                File.AppendAllText(logPath, "InferenceScript: " + InferenceScript + "\n");
                File.AppendAllText(logPath, "Running as: " + System.Security.Principal.WindowsIdentity.GetCurrent().Name + "\n");

                var psi = new ProcessStartInfo
                {
                    FileName = PythonExe,
                    Arguments = string.Format(
                        "\"{0}\" --edf \"{1}\" --patient_id \"{2}\" --submitted_by \"{3}\" --output json",
                        InferenceScript, edfPath, patientPkId, submittedBy),
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                    WorkingDirectory = System.IO.Path.GetDirectoryName(InferenceScript), // ← add this
                    EnvironmentVariables = { ["PYTHONIOENCODING"] = "utf-8" }
                };

                File.AppendAllText(logPath, "Arguments: " + psi.Arguments + "\n");
                File.AppendAllText(logPath, "Starting process...\n");

                using (var proc = Process.Start(psi))
                {
                    File.AppendAllText(logPath, "Process started. PID: " + proc.Id + "\n");

                    var stdoutTask = Task.Run(() => proc.StandardOutput.ReadToEnd());
                    var stderrTask = Task.Run(() => proc.StandardError.ReadToEnd());

                    bool finished = proc.WaitForExit(180000);  // wait max 3 min

                    string stdout = stdoutTask.Result;
                    string stderr = stderrTask.Result;

                    File.AppendAllText(logPath, "Finished: " + finished + "\n");
                    File.AppendAllText(logPath, "ExitCode: " + proc.ExitCode + "\n");
                    File.AppendAllText(logPath, "STDOUT: " + stdout + "\n");
                    File.AppendAllText(logPath, "STDERR: " + stderr + "\n");

                    if (!finished)
                    {
                        proc.Kill();
                        throw new Exception("Analysis timed out.");
                    }

                    if (proc.ExitCode != 0 || string.IsNullOrWhiteSpace(stdout))
                    {
                        throw new Exception("Python error: " + stderr);
                    }

                    string jsonLine = stdout.Split(new[] { '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries).LastOrDefault(line => line.TrimStart().StartsWith("{"));

                    if (string.IsNullOrEmpty(jsonLine))
                    {
                        throw new Exception("No JSON result found. STDERR: " + stderr);
                    }

                    return jsonLine.Trim(); // this is the JSON result
                }
            }
            catch (Exception ex)
            {
                File.AppendAllText(logPath, "EXCEPTION: " + ex.Message + "\n");
                return "{\"error\": \"" + ex.Message + "\"}";
            }
        }
        private void SetLoginError(string message)
        {
            lErr.Text = message;
            lErr.Visible = true;
            lErr.Style["display"] = "block";
            hfUserLoggedIn.Value = "0";   // JS window.onload will NOT call launch()
            hfSelectedRole.Value = "0";   // reset back to "not selected"
            hfActiveAuthForm.Value = "login";
        }

        private void SetRegisterError(string message)
        {
            rErr.Text = message;
            rErr.Visible = true;
            rErr.Style["display"] = "block";
            hfUserLoggedIn.Value = "0";
            hfActiveAuthForm.Value = "register";
        }

        private void HandleReportResponse(string filePath, string disposition)
        {
            if (string.IsNullOrEmpty(filePath) || !File.Exists(filePath))
            {
                return;
            }

            string fileName = Path.GetFileName(filePath);
            Response.Clear();
            Response.ContentType = "application/pdf";

            if (disposition == "attachment")
            {
                Response.AddHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");
            }
            Response.TransmitFile(filePath);
            Response.End();
        }
        #endregion

        protected void Page_Load(object sender, EventArgs e)
        {
            // ── Restore hidden fields from Session on every postback ──
            if (Session["UserRolePkId"] != null && string.IsNullOrEmpty(hfUserRole.Value))
            {
                int rolePkId = (int)Session["UserRolePkId"];
                hfUserRole.Value = rolePkId == 1 ? "doctor" : "patient";
                hfUserLoggedIn.Value = "1";
                hfUserName.Value = Session["UserName"] as string ?? "";
            }

            if (!IsPostBack)
            {
                hfSelectedRole.Value = "1";
                hfSelectedRegisterRole.Value = "1";

                StatusCount();
                DurationCount();
                LoadRiskDistrubution();
                LoadHighRiskCount();
                AvgModelConfidenceCount();
            }

            LoadModelMetrics();
            LoadDoctorSessions();
            LoadPatientSessions();

            if (Request.QueryString["registered"] == "1")
            {
                lOk.Text = "✓ Account created successfully! Please sign in.";
                lOk.Visible = true;
                lOk.Style["display"] = "block";
            }
        }

        protected void btnStartAnalysis_Click(object sender, EventArgs e)
        {
            string filePath = string.Empty;

            if (eegFileUpload.HasFile || !string.IsNullOrEmpty(hfEdfPath.Value))
            {
                if (eegFileUpload.HasFile)
                {
                    string fileName = Guid.NewGuid().ToString() + "_" + System.IO.Path.GetFileName(eegFileUpload.FileName);
                    string uploadDir = Server.MapPath("~/Uploads/");

                    // Create folder if the ~/Uploads/ file doesn't exist
                    if (!System.IO.Directory.Exists(uploadDir))
                    {
                        System.IO.Directory.CreateDirectory(uploadDir);
                    }

                    // Save file to server
                    string fullPath = System.IO.Path.Combine(uploadDir, fileName);
                    eegFileUpload.SaveAs(fullPath);

                    // Store relative path for database
                    //filePath = System.IO.Path.Combine(uploadDir, fileName);
                    filePath = fullPath;
                }
            }

            if (string.IsNullOrEmpty(filePath))
            {
                hfInferenceResult.Value = "{\"error\": \"No file uploaded.\"}";
                return;
            }

            DPWcfService.Model.Patients patients = new DPWcfService.Model.Patients()
            {
                PatientName = pifName.Text,
                PhoneNumber = pifPhoneNumber.Text,
                RecordingCondition = hfCondition.Value,
                Age = Convert.ToInt32(pifAge.Text),
                Gender = pifSex.SelectedValue,
                DateBirth = DateTime.Parse(pifDob.Text),
                EEGReason = hfReason.Value,
                MedicalHistory = pifHx.Text,
                Medications = pifMeds.Text,
                PreviousEEG = pifPreviousEEG.SelectedValue,
                SleepDeprived = pifSleep.SelectedValue,
                RecordingDate = DateTime.Parse(pifRecDate.Text),
                UploadedEdfFile = filePath
            };

            int patientPkId = dpClient.Patients_Add(patients);

            // ── Fire inference.py — Python reads EDF path from DB ─
            if (!string.IsNullOrEmpty(filePath) && patientPkId > 0)
            {
                string submittedBy = Session["UserPkId"] != null ? Session["UserPkId"].ToString() : "0";
                string resultJson = RunInference(patientPkId.ToString(), filePath, submittedBy);
                hfInferenceResult.Value = resultJson;
                // resultJson is the JSON printed by inference.py
                // Store it or redirect — next step will handle displaying it
            }
            else
            {
                hfInferenceResult.Value = "{\"error\": \"No file uploaded or patient save failed.\"}";
            }
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            string email = lEm.Text.Trim();
            string password = lPw.Text.Trim();

            var users = dpClient.Users_GetByEmail(email);

            if (users == null) 
            {
                SetLoginError($"Could not find {email}.");
                return;
            }

            string selectedRoleRaw = Request.Form["hfSelectedRole"] ?? "0";
            int.TryParse(selectedRoleRaw, out int userRole);

            if (!string.IsNullOrWhiteSpace(email) && !string.IsNullOrWhiteSpace(password))
            {
                if (string.Equals(email, users.UserEmail) 
                    && string.Equals(password, users.UserPassword) 
                    && userRole == users.UserRolePkId)
                {
                    hfUserLoggedIn.Value = "1";
                    hfUserName.Value = users.UserName;
                    hfUserRole.Value = users.UserRole.ToLower().Trim();

                    Session["UserPkId"] = users.PkId;
                    Session["UserRolePkId"] = users.UserRolePkId;
                    Session["UserName"] = users.UserName;

                    LoadDoctorSessions();
                    LoadPatientSessions();
                }
                else
                {
                    SetLoginError("Invalid Email or Password.");
                    return;
                }
            }
            else
            {
                SetLoginError("Email or Password cannot be empty.");
                return;
            }
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string fullName = rFn.Text.Trim();
            string email = rEm.Text.Trim();
            string nPassword = rPw.Text;
            string cPassword = rCf.Text;

            string selectedRoleRaw = Request.Form["hfSelectedRegisterRole"] ?? "1";
            int.TryParse(selectedRoleRaw, out int selectedRoleId);

            if (!string.IsNullOrWhiteSpace(fullName) && 
                !string.IsNullOrWhiteSpace(email) &&
                !string.IsNullOrWhiteSpace(nPassword) &&
                !string.IsNullOrWhiteSpace(cPassword))
            {
                //var existing = dpClient.Users_GetByEmail(email);

                //if (existing != null)
                //{
                //    SetRegisterError("This user already exist.");
                //    return;
                //}

                if (!string.Equals(nPassword, cPassword))
                {
                    SetRegisterError("Password does not match.");
                    return;
                }

                DPWcfService.Model.Users users = new DPWcfService.Model.Users()
                {
                    UserName = fullName,
                    UserEmail = email,
                    UserPassword = cPassword,
                    UserRolePkId = selectedRoleId
                };

                dpClient.Users_Add(users);

                Response.Redirect("~/DeepPress/DeepPress.aspx?registered=1");
            }
            else
            {
                SetRegisterError("Please fill in all fields.");
                return;
            }
        }

        protected void btnDownloadReport_Click(object sender, EventArgs e)
        {
            string filePath = Request.Form["hfReportFilePath"];
            string disposition = "attachment";

            HandleReportResponse(filePath, disposition);
        }

        protected void btnViewReport_Click(object sender, EventArgs e)
        {
            string filePath = Request.Form["hfReportFilePath"];
            string disposition = "inline";
            
            HandleReportResponse(filePath, disposition);
        }
    }
}