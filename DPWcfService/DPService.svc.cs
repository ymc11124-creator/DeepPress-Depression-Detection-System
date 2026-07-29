using DPWcfService.Controller;
using DPWcfService.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Channels;
using System.ServiceModel.Web;
using System.Text;
using System.Text.RegularExpressions;

namespace DPWcfService
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service1" in code, svc and config file together.
    // NOTE: In order to launch WCF Test Client for testing this service, please select Service1.svc or Service1.svc.cs at the Solution Explorer and start debugging.
    public class DPService : IDPService
    {
        #region EEGRecords
        public int EEGRecords_Add(EEGRecords modelDTO)
        {
            return (new EEGRecordsController()).InsertEEGRecords(modelDTO);
        }

        public void EEGRecords_Update(EEGRecords modelDTO)
        {
            (new EEGRecordsController()).UpdateEEGRecords(modelDTO);
        }

        public void EEGRecords_Delete(EEGRecords modelDTO)
        {
            (new EEGRecordsController()).DeleteEEGRecords(modelDTO.PkId);
        }

        public List<EEGRecords> EEGRecords_GetAll()
        {
            return (new EEGRecordsController()).GetEEGRecords();
        }

        public List<EEGRecords> EEGRecords_GetByParam(string param)
        {
            return (new EEGRecordsController().GetEEGRecordsByParam(param));
        }

        public List<EEGRecords> EEGRecords_GetBySubmittedBy(int submittedBy)
        {
            return (new EEGRecordsController()).GetEEGRecordsBySubmittedBy(submittedBy);
        }

        public EEGRecords EEGRecords_GetById(int id)
        {
            return (new EEGRecordsController()).GetEEGRecordsById(id);
        }
        #endregion

        #region Patients
        public int Patients_Add(Patients modelDTO)
        {
            return (new PatientsController()).InsertPatients(modelDTO);
        }

        public void Patients_Update(Patients modelDTO)
        {
            (new PatientsController()).UpdatePatients(modelDTO);
        }

        public void Patients_Delete(Patients modelDTO)
        {
            (new PatientsController()).DeletePatients(modelDTO.PkId);
        }

        public List<Patients> Patients_GetAll()
        {
            return (new PatientsController()).GetPatients();
        }

        public List<Patients> Patients_GetByParam(string param)
        {
            return (new PatientsController()).GetPatientsByParam(param);
        }

        public Patients Patients_GetById(int id)
        {
            return (new PatientsController()).GetPatientsById(id);
        }
        #endregion

        #region Users
        public int Users_Add(Users modelDTO)
        {
            return (new UsersController()).InsertUsers(modelDTO);
        }

        public void Users_Update(Users modelDTO)
        {
            (new UsersController()).UpdateUsers(modelDTO);
        }

        public void Users_Delete(Users modelDTO)
        {
            (new UsersController()).DeleteUsers(modelDTO.PkId);
        }

        public List<Users> Users_GetAll()
        {
            return (new UsersController()).GetUsers();
        }

        public List<Users> Users_GetByParam(string param)
        {
            return (new UsersController()).GetUsersByParam(param);
        }

        public Users Users_GetById(int id)
        {
            return (new UsersController()).GetUsersById(id);
        }

        public Users Users_GetByName(string userName)
        {
            return (new UsersController()).GetUsersByName(userName);
        }

        public Users Users_GetByEmail(string userEmail)
        {
            return (new UsersController()).GetUsersByEmail(userEmail);
        }
        #endregion

        #region UserRoles
        public List<UserRoles> UserRoles_GetAll()
        {
            return (new UserRolesController()).GetUserRoles();
        }

        public UserRoles UserRoles_GetById(int id)
        {
            return (new UserRolesController()).GetUserRolesById(id);
        }
        #endregion

        #region ModelMetrics
        public void ModelMetrics_Update(ModelMetrics modelDTO)
        {
            (new ModelMetricsController()).UpdateModelMetrics(modelDTO);
        }

        public List<ModelMetrics> ModelMetrics_GetAll()
        {
            return(new ModelMetricsController()).GetModelMetrics();
        }

        public ModelMetrics ModelMetrics_GetById(int id)
        {
            return(new ModelMetricsController()).GetModelMetricsById(id);
        }
        #endregion

        public bool IsValidEmail(string email) //use regex
        {
            string pattern = @"^[^@\s]+@[^@\s]+\.[^@\s]+$";
            return Regex.IsMatch(email, pattern);
        }
    }
}
