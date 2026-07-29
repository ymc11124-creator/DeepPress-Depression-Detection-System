using DPWcfService.Model;
using System;
using System.Collections.Generic;
using System.Data.Entity.Infrastructure;
using System.Linq;
using System.ServiceModel;
using System.Web;

namespace DPWcfService.Controller
{
    public class ModelMetricsController
    {
        #region static function
        internal static ModelMetrics TransferToDTO(DP.Data.ModelMetric model)
        {
            ModelMetrics modelDTO = null;

            if (model != null)
            {
                modelDTO = new ModelMetrics()
                {
                    PkId = model.pk_id,
                    Accuracy = (float)model.accuracy,
                    Sensitivity = (float)model.sensitivity,
                    F1Score = (float)model.f1_score,
                    Mode = model.mode
                };
            }

            return modelDTO;
        }

        internal static DP.Data.ModelMetric TransferFromDTO(ModelMetrics modelDTO)
        {
            DP.Data.ModelMetric model = null;

            if (modelDTO != null)
            {
                model = new DP.Data.ModelMetric()
                {
                    pk_id = modelDTO.PkId,
                    accuracy = modelDTO.Accuracy,
                    sensitivity = modelDTO.Sensitivity,
                    f1_score = modelDTO.F1Score,
                    mode = modelDTO.Mode
                };
            }

            return model;
        }
        #endregion

        public void UpdateModelMetrics(ModelMetrics modelDTO)
        {
            string reason = "UpdateModelMetrics Service Exception";

            try
            {
                if (modelDTO == null)
                {
                    throw new Exception("Null record is not allowed.");
                }

                DP.Data.ModelMetric model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.ModelMetric> _rep = new DP.Data.GenericRepository<DP.Data.ModelMetric>(ctx);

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

        public List<ModelMetrics> GetModelMetrics()
        {
            List<ModelMetrics> modelDTOs = null;

            try
            {
                List<DP.Data.ModelMetric> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.ModelMetric> _rep = new DP.Data.GenericRepository<DP.Data.ModelMetric>(ctx);
                    models = _rep.GetAll().ToList();
                }

                if (models != null && models.Count > 0)
                {
                    modelDTOs = new List<ModelMetrics>();

                    foreach (var model in models)
                    {
                        modelDTOs.Add(TransferToDTO(model));
                    }
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetDepartments Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public ModelMetrics GetModelMetricsById(int id)
        {
            ModelMetrics modelDTO = null;

            try
            {
                DP.Data.ModelMetric model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.ModelMetric> _rep = new DP.Data.GenericRepository<DP.Data.ModelMetric>(ctx);
                    model = _rep.GetById(id);
                }

                if (model != null)
                {
                    modelDTO = TransferToDTO(model);
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetModelMetricsById Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTO;
        }
    }
}