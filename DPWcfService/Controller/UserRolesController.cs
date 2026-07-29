using DPWcfService.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.ServiceModel;
using System.Web;

namespace DPWcfService.Controller
{
    public class UserRolesController
    {
        #region static function
        internal static UserRoles TransferToDTO(DP.Data.UserRole model)
        {
            UserRoles modelDTO = null;

            if (model != null)
            {
                modelDTO = new UserRoles()
                {
                    PkId = model.pk_id,
                    UserRole = model.user_role,
                };
            }

            return modelDTO;
        }

        internal static DP.Data.UserRole TransferFromDTO(UserRoles modelDTO)
        {
            DP.Data.UserRole model = null;

            if (modelDTO != null)
            {
                model = new DP.Data.UserRole()
                {
                    pk_id = modelDTO.PkId,
                    user_role = modelDTO.UserRole,
                };
            }

            return model;
        }
        #endregion

        public List<UserRoles> GetUserRoles()
        {
            List<UserRoles> modelDTOs = null;

            try
            {
                List<DP.Data.UserRole> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.UserRole> _rep = new DP.Data.GenericRepository<DP.Data.UserRole>(ctx);
                    models = _rep.GetAll().ToList();
                }

                if (models != null && models.Count > 0)
                {
                    modelDTOs = new List<UserRoles>();

                    foreach (var model in models)
                    {
                        modelDTOs.Add(TransferToDTO(model));
                    }
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetUserRoles Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public UserRoles GetUserRolesById(int id)
        {
            UserRoles modelDTO = null;

            try
            {
                DP.Data.UserRole model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.UserRole> _rep = new DP.Data.GenericRepository<DP.Data.UserRole>(ctx);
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
                var reason = "GetUserRolesById Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTO;
        }
    }
}