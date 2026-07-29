using DPWcfService.Model;
using System;
using System.Collections.Generic;
using System.Data.Entity.Infrastructure;
using System.Linq;
using System.ServiceModel;
using System.Web;

namespace DPWcfService.Controller
{
    public class PatientsController
    {
        #region static function
        internal static Patients TransferToDTO(DP.Data.Patient model)
        {
            Patients modelDTO = null;

            if (model != null)
            {
                modelDTO = new Patients()
                {
                    PkId = model.pk_id,
                    PatientName = model.patient_name,
                    PhoneNumber = model.phone_number,
                    RecordingCondition = model.recording_condition,
                    Age = model.age,
                    Gender = model.gender,
                    DateBirth = model.date_birth,
                    EEGReason = model.eeg_reason,
                    MedicalHistory = model.medical_history,
                    Medications = model.medications,
                    PreviousEEG = model.previous_eeg,
                    SleepDeprived = model.sleep_deprived,
                    RecordingDate = model.recording_date,
                    UploadedEdfFile = model.uploaded_edf_file
                };
            }
            
            return modelDTO;
        }

        internal static DP.Data.Patient TransferFromDTO(Patients modelDTO)
        {
            DP.Data.Patient model = null;

            if (modelDTO != null)
            {
                model = new DP.Data.Patient()
                {
                    pk_id = modelDTO.PkId,
                    patient_name = modelDTO.PatientName,
                    phone_number = modelDTO.PhoneNumber,
                    recording_condition = modelDTO.RecordingCondition,
                    age = modelDTO.Age,
                    gender = modelDTO.Gender,
                    date_birth = modelDTO.DateBirth,
                    eeg_reason = modelDTO.EEGReason,
                    medical_history = modelDTO.MedicalHistory,
                    medications = modelDTO.Medications,
                    previous_eeg = modelDTO.PreviousEEG,
                    sleep_deprived = modelDTO.SleepDeprived,
                    recording_date = modelDTO.RecordingDate,
                    uploaded_edf_file = modelDTO.UploadedEdfFile,
                };
            }

            return model;
        }
        #endregion

        public int InsertPatients(Patients modelDTO)
        {
            int iResult = 0;

            try
            {
                if (modelDTO == null)
                {
                    throw new Exception("Null record is not allowed.");
                }

                DP.Data.Patient model = TransferFromDTO(modelDTO);

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.Patient> _rep = new DP.Data.GenericRepository<DP.Data.Patient>(ctx);

                    var iCount = _rep.GetBy(u => u.phone_number == model.phone_number).Count();

                    if (iCount > 0)
                    {
                        throw new Exception("Duplicate phone number.");
                    }

                    _rep.Add(model);
                    ctx.SaveChanges();

                    iResult = model.pk_id;
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "InsertPatients Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return iResult;
        }

        public void UpdatePatients(Patients modelDTO)
        {
            string reason = "UpdatePatients Service Exception";

            try
            {
                if (modelDTO == null)
                {
                    throw new Exception("Null record is not allowed.");
                }

                DP.Data.Patient model = TransferFromDTO(modelDTO);

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.Patient> _rep = new DP.Data.GenericRepository<DP.Data.Patient>(ctx);

                    var iCount = _rep.GetBy(u => u.phone_number == model.phone_number || u.pk_id != model.pk_id).Count();

                    if (iCount > 0)
                    {
                        throw new Exception("Duplicate data.");
                    }

                    _rep.Update(model);
                    ctx.SaveChanges();
                }
            }

            catch (DbUpdateConcurrencyException)
            {
                var msg = "Record has been updated or deleted by another user.";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }
        }

        public void DeletePatients(int id)
        {
            string reason = "DeletePatients Service Exception";

            try
            {
                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.Patient> _rep = new DP.Data.GenericRepository<DP.Data.Patient>(ctx);
                    DP.Data.Patient model = _rep.GetById(id);

                    if (model != null)
                    {
                        _rep.Delete(model);
                        ctx.SaveChanges();
                    }
                    else
                    {
                        throw new Exception(string.Format("Patients Id: {0} not found.", id));
                    }
                }
            }

            catch (DbUpdateConcurrencyException)
            {
                var msg = "Record has been updated or deleted by other users.";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }
        }

        public List<Patients> GetPatients()
        {
            List<Patients> modelDTOs = null;

            try
            {
                List<DP.Data.Patient> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.Patient> _rep = new DP.Data.GenericRepository<DP.Data.Patient>(ctx);
                    models = _rep.GetAll().ToList();
                }

                if (models != null && models.Count > 0)
                {
                    modelDTOs = new List<Patients>();

                    foreach (var model in models)
                    {
                        modelDTOs.Add(TransferToDTO(model));
                    }
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetPatients Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public List<Patients> GetPatientsByParam(string param)
        {
            List<Patients> modelDTOs = null;

            try
            {
                List<DP.Data.Patient> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    if (!string.IsNullOrWhiteSpace(param))
                    {
                        models = ctx.Patients.Where(i => i.age.Equals(param)
                                                      || i.gender.Contains(param)
                                                      || i.date_birth.Equals(param)
                                                      || i.medical_history.Contains(param)
                                                      || i.medications.Contains(param)).ToList();
                    }
                    else
                    {
                        DP.Data.GenericRepository<DP.Data.Patient> _rep = new DP.Data.GenericRepository<DP.Data.Patient>(ctx);
                        models = _rep.GetAll().ToList();
                    }
                    
                    if (models != null && models.Count > 0)
                    {
                        modelDTOs = new List<Patients>();

                        foreach (var model in models)
                        {
                            modelDTOs.Add(TransferToDTO(model));
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetPatientsByParam Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public Patients GetPatientsById(int id)
        {
            Patients modelDTO = null;

            try
            {
                DP.Data.Patient model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.Patient> _rep = new DP.Data.GenericRepository<DP.Data.Patient>(ctx);
                    model = _rep.GetById(id);
                }

                if (model != null)
                {
                    modelDTO = TransferToDTO(model);
                }
                else
                {
                    throw new Exception(string.Format("Patients Id: {0} not found.", id));
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetPatientsById Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTO;
        }
    }
}