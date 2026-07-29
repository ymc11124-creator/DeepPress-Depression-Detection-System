using DPWcfService.Model;
using System;
using System.Collections.Generic;
using System.Data.Entity.Core.Metadata.Edm;
using System.Data.Entity.Infrastructure;
using System.Diagnostics;
using System.Linq;
using System.Net.Configuration;
using System.ServiceModel;
using System.Web;

namespace DPWcfService.Controller
{
    public class EEGRecordsController
    {
        #region static function
        internal static EEGRecords TransferToDTO(DP.Data.EEGRecord model)
        {
            EEGRecords modelDTO = null;

            if (model != null)
            {
                modelDTO = new EEGRecords()
                {
                    PkId = model.pk_id,
                    PatientPkId = model.patient_pk_id,
                    Result = model.result,
                    ProbabilityPercentage = (int)model.probability_percentage,
                    MDDVotes = (int)model.mdd_votes,
                    TotalEpochs = (int)model.total_epochs,
                    Confidence = model.confidence,
                    FrontalAlphaAsymmetry = (float)model.frontal_alpha_asymmetry,
                    FrontalThetaPower = (float)model.frontal_theta_power,
                    GlobalBetaPower = (float)model.global_beta_power,
                    GlobalDeltaPower = (float)model.global_delta_power,
                    Sfreq = (float)model.sfreq,
                    NChannels = (int)model.n_channels,
                    DurationSeconds = (float)model.duration_seconds,
                    Highpass = (int)model.highpass,
                    Lowpass = (int)model.lowpass,
                    CreatedAt = (DateTime)model.created_at,
                    SubmittedBy = model.submitted_by,
                    FilePath = model.file_path,
                    RecordingDate = (new PatientsController()).GetPatientsById(model.patient_pk_id).RecordingDate,
                    Patients = (new PatientsController()).GetPatientsById(model.patient_pk_id).PatientName
                };
            }

            return modelDTO;
        }

        internal static DP.Data.EEGRecord TransferFromDTO(EEGRecords modelDTO)
        {
            DP.Data.EEGRecord model = null;

            if (modelDTO != null)
            {
                model = new DP.Data.EEGRecord()
                {
                    pk_id = modelDTO.PkId,
                    patient_pk_id = modelDTO.PatientPkId,
                    result = modelDTO.Result,
                    probability_percentage = modelDTO.ProbabilityPercentage,
                    mdd_votes = modelDTO.MDDVotes,
                    total_epochs = modelDTO.TotalEpochs,
                    confidence = modelDTO.Confidence,
                    frontal_alpha_asymmetry = modelDTO.FrontalAlphaAsymmetry,
                    frontal_theta_power = modelDTO.FrontalThetaPower,
                    global_beta_power = modelDTO.GlobalBetaPower,
                    global_delta_power = modelDTO.GlobalDeltaPower,
                    sfreq = modelDTO.Sfreq,
                    n_channels = modelDTO.NChannels,
                    duration_seconds = modelDTO.DurationSeconds,
                    highpass = modelDTO.Highpass,
                    lowpass = modelDTO.Lowpass,
                    created_at = modelDTO.CreatedAt,
                    submitted_by = modelDTO.SubmittedBy,
                    file_path = modelDTO.FilePath
                };
            }

            return model;
        }
        #endregion

        public int InsertEEGRecords(EEGRecords modelDTO)
        {
            int iResult = 0;

            try
            {
                if (modelDTO == null)
                {
                    throw new Exception("Null record is not allowed.");
                }

                DP.Data.EEGRecord model = TransferFromDTO(modelDTO);

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.EEGRecord> _rep = new DP.Data.GenericRepository<DP.Data.EEGRecord>(ctx);

                    var iCount = _rep.GetBy(u => u.pk_id == model.pk_id).Count();

                    if (iCount > 0)
                    {
                        throw new Exception("Duplicate data.");
                    }

                    _rep.Add(model);
                    ctx.SaveChanges();

                    iResult = model.pk_id;
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "InsertEEGRecords Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return iResult;
        }

        public void UpdateEEGRecords(EEGRecords modelDTO)
        {
            string reason = "UpdateEEGRecords Service Exception";

            try
            {
                if (modelDTO == null)
                {
                    throw new Exception("Null record is not allowed.");
                }

                DP.Data.EEGRecord model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.EEGRecord> _rep = new DP.Data.GenericRepository<DP.Data.EEGRecord>(ctx);

                    var iCount = _rep.GetBy(u => u.pk_id != model.pk_id).Count();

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

        public void DeleteEEGRecords(int id)
        {
            string reason = "DeleteEEGRecords Service Exception";

            try
            {
                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.EEGRecord> _rep = new DP.Data.GenericRepository<DP.Data.EEGRecord>(ctx);
                    DP.Data.EEGRecord model = _rep.GetById(id);

                    if (model != null)
                    {
                        _rep.Delete(model.pk_id);
                        ctx.SaveChanges();
                    }
                    else
                    {
                        throw new Exception(string.Format("EEG Record Id: {0} not found.", id));
                    }
                }
            }

            catch (DbUpdateConcurrencyException)
            {
                var msg = "Record has been updated or deleted by other user.";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }
        }

        public List<EEGRecords> GetEEGRecords()
        {
            List<EEGRecords> modelDTOs = null;

            try
            {
                List<DP.Data.EEGRecord> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.EEGRecord> _rep = new DP.Data.GenericRepository<DP.Data.EEGRecord>(ctx);
                    models = _rep.GetAll().ToList();
                }

                if (models != null && models.Count > 0)
                {
                    modelDTOs = new List<EEGRecords>();

                    foreach (var model in models)
                    {
                        modelDTOs.Add(TransferToDTO(model));
                    }
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetEEGRecords Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public List<EEGRecords> GetEEGRecordsByParam(string param)
        {
            List<EEGRecords> modelDTOs = null;

            try
            {
                List<DP.Data.EEGRecord> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    if (!string.IsNullOrWhiteSpace(param))
                    {
                        models = ctx.EEGRecords.Where(i => i.result.Contains(param)).ToList();
                    }
                    else
                    {
                        DP.Data.GenericRepository<DP.Data.EEGRecord> _rep = new DP.Data.GenericRepository<DP.Data.EEGRecord>(ctx);
                        models = _rep.GetAll().ToList();
                    }

                    if (models != null && models.Count > 0)
                    {
                        modelDTOs = new List<EEGRecords>();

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
                var reason = "GetEEGRecordsByParam Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public List<EEGRecords> GetEEGRecordsBySubmittedBy(int submittedBy)
        {
            List<EEGRecords> modelDTOs = null;

            try
            {
                List<DP.Data.EEGRecord> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    if (submittedBy > 0)
                    {
                        models = ctx.EEGRecords.Where(i => i.submitted_by == submittedBy).ToList();
                    }
                    else
                    {
                        DP.Data.GenericRepository<DP.Data.EEGRecord> _rep = new DP.Data.GenericRepository<DP.Data.EEGRecord>(ctx);
                        models = _rep.GetAll().ToList();
                    }

                    if (models != null && models.Count > 0)
                    {
                        modelDTOs = new List<EEGRecords>();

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
                var reason = "GetEEGRecordsBySubmittedBy Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public EEGRecords GetEEGRecordsById(int id)
        {
            EEGRecords modelDTO = null;

            try
            {
                DP.Data.EEGRecord model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.EEGRecord> _rep = new DP.Data.GenericRepository<DP.Data.EEGRecord>(ctx);
                    model = _rep.GetById(id);
                }

                if (model != null)
                {
                    modelDTO = TransferToDTO(model);
                }
                else
                {
                    throw new Exception(string.Format("EEG Records Id: {0} not found.", id));
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetDepartmentById Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTO;
        }
    }
}