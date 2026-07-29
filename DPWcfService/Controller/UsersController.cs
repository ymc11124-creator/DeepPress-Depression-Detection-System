using System;
using System.Collections.Generic;
using System.Data.Entity.Core.Objects;
using System.Data.Entity.Infrastructure;
using System.Linq;
using System.Runtime.Remoting.Messaging;
using System.ServiceModel;
using System.Web;
using DPWcfService.Model;

namespace DPWcfService.Controller
{
    public class UsersController
    {
        #region static funciton
        internal static Users TransferToDTO(DP.Data.User model)
        {
            Users modelDTO = null;

            if (model != null)
            {
                modelDTO = new Users()
                {
                    PkId = model.pk_id,
                    UserName = model.user_name,
                    UserEmail = model.user_email,
                    UserContact = model.user_contact,
                    UserPassword = model.user_password,
                    UserRolePkId = model.user_role_pk_id,
                    UserRole = (new UserRolesController()).GetUserRolesById(model.user_role_pk_id).UserRole
                };
            }

            return modelDTO;
        }

        internal static DP.Data.User TransferFromDTO(Users modelDTO)
        {
            DP.Data.User model = null;

            if (modelDTO != null)
            {
                model = new DP.Data.User()
                {
                    pk_id = modelDTO.PkId,
                    user_name = modelDTO.UserName,
                    user_email = modelDTO.UserEmail,
                    user_contact = modelDTO.UserContact,
                    user_password = modelDTO.UserPassword,
                    user_role_pk_id = modelDTO.UserRolePkId,
                };
            }

            return model;
        }
        #endregion

        public int InsertUsers(Users modelDTO)
        {
            int iResult = 0;

            try
            {
                if (modelDTO == null)
                {
                    throw new Exception("Null record is not allowed.");
                }

                if (string.IsNullOrWhiteSpace(modelDTO.UserName))
                {
                    throw new Exception("Null UserName is not allowed.");
                }

                DP.Data.User model = TransferFromDTO(modelDTO);

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);

                    var iCount = _rep.GetBy(u => string.Compare(u.user_email, model.user_email, true) == 0 
                                            && string.Compare(u.user_contact, model.user_contact, true) == 0).Count();

                    if (iCount > 0)
                    {
                        throw new Exception("Duplicate UserName.");
                    }

                    _rep.Add(model);
                    ctx.SaveChanges();

                    iResult = model.pk_id;
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "InsertUsers Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return iResult;
        }

        public void UpdateUsers(Users modelDTO)
        {
            string reason = "UpdateUsers Service Exception";

            try
            {
                if (modelDTO == null)
                {
                    throw new Exception("Null record is not allowed.");
                }

                if (string.IsNullOrWhiteSpace(modelDTO.UserName))
                {
                    throw new Exception("Null UserName is not allowed.");
                }

                DP.Data.User model = TransferFromDTO(modelDTO);

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);

                    var iCount = _rep.GetBy(u => string.Compare(u.user_email, model.user_email, true) == 0
                                            && string.Compare(u.user_contact, model.user_contact, true) == 0
                                            && u.pk_id != model.pk_id).Count();

                    if (iCount > 0)
                    {
                        throw new Exception("Duplicate UserName.");
                    }

                    _rep.Update(model);
                    ctx.SaveChanges();
                }
            }

            catch(DbUpdateConcurrencyException)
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

        public void DeleteUsers(int id)
        {
            string reason = "DeleteUsers Service Exception";

            try
            {
                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);
                    DP.Data.User model = _rep.GetById(id);

                    if (model != null)
                    {
                        _rep.Delete(model.pk_id);
                        ctx.SaveChanges();
                    }
                    else
                    {
                        throw new Exception(string.Format("User Id: {0} not found.", id));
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

        public List<Users> GetUsers()
        {
            List<Users> modelDTOs = null;

            try
            {
                List<DP.Data.User> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);
                    models = _rep.GetAll().ToList();
                }

                if (models != null && models.Count > 0)
                {
                    modelDTOs = new List<Users>();

                    foreach (var model in models)
                    {
                        modelDTOs.Add(TransferToDTO(model));
                    }
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetUsers Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public List<Users> GetUsersByParam(string param)
        {
            List<Users> modelDTOs = null;

            try
            {
                List<DP.Data.User> models = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    if (!string.IsNullOrWhiteSpace(param))
                    {
                        models = ctx.Users.Where(i => i.user_name.Contains(param)
                                            || i.user_contact.Contains(param)
                                            || i.user_email.Contains(param)).ToList();
                    }
                    else
                    {
                        DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);
                        models = _rep.GetAll().ToList();
                    }

                    if (models != null && models.Count > 0)
                    {
                        modelDTOs = new List<Users>();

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
                var reason = "GetUsersByParam Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTOs;
        }

        public Users GetUsersById(int id)
        {
            Users modelDTO = null;

            try
            {
                DP.Data.User model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);
                    model = _rep.GetById(id);
                }

                if (model != null)
                {
                    modelDTO = TransferToDTO(model);
                }
                else
                {
                    throw new Exception(string.Format("User Id: {0} not found.", id));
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

        public Users GetUsersByName(string userName)
        {
            Users modelDTO = null;

            try
            {
                DP.Data.User model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);
                    model = _rep.GetBy(u => string.Compare(u.user_name, model.user_name, true) == 0).FirstOrDefault();
                }

                if (model != null)
                {
                    modelDTO = TransferToDTO(model);
                }
                else
                {
                    throw new Exception(string.Format("User Name: {0} not found.", userName));
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetUsersByName Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTO;
        }

        public Users GetUsersByEmail(string userEmail)
        {
            Users modelDTO = null;

            try
            {
                DP.Data.User model = null;

                using (var ctx = new DP.Data.DeepPressDBContext())
                {
                    DP.Data.GenericRepository<DP.Data.User> _rep = new DP.Data.GenericRepository<DP.Data.User>(ctx);
                    model = _rep.GetBy(u => u.user_email == userEmail).FirstOrDefault();

                    if (model != null)
                    {
                        modelDTO = TransferToDTO(model);
                    }
                }
            }

            catch (Exception ex)
            {
                var msg = ex.Message;
                var reason = "GetUsersByEmail Service Exception";
                throw new FaultException<ServiceFault>(new ServiceFault(msg), reason);
            }

            return modelDTO;
        }
    }
}