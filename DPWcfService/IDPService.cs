using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using DPWcfService.Model;

namespace DPWcfService
{
    // NOTE: You can use the "Rename" command on the "Refactor" menu to change the interface name "IService1" in both code and config file together.
    [ServiceContract]
    public interface IDPService
    {
        #region EEGRecords
        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        int EEGRecords_Add(EEGRecords modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        void EEGRecords_Update(EEGRecords modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        void EEGRecords_Delete(EEGRecords modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<EEGRecords> EEGRecords_GetAll();

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<EEGRecords> EEGRecords_GetByParam(string param);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<EEGRecords> EEGRecords_GetBySubmittedBy(int submittedBy);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        EEGRecords EEGRecords_GetById(int id);
        #endregion

        #region Patients
        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        int Patients_Add(Patients modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        void Patients_Update(Patients modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        void Patients_Delete(Patients modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<Patients> Patients_GetAll();

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<Patients> Patients_GetByParam(string param);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        Patients Patients_GetById(int id);
        #endregion

        #region Users
        [OperationContract]
        [FaultContract (typeof(Model.ServiceFault))]
        int Users_Add(Users modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        void Users_Update(Users modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        void Users_Delete(Users modelDTO);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<Users> Users_GetAll();

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<Users> Users_GetByParam(string param);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        Users Users_GetById(int id);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        Users Users_GetByName(string userName);

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        Users Users_GetByEmail(string userEmail);
        #endregion

        #region UserRoles
        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        List<UserRoles> UserRoles_GetAll();

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        UserRoles UserRoles_GetById(int id);
        #endregion

        #region ModelMetrics
        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        void ModelMetrics_Update(ModelMetrics modelDTO);

        [OperationContract]
        [FaultContract (typeof(Model.ServiceFault))]
        List<ModelMetrics> ModelMetrics_GetAll();

        [OperationContract]
        [FaultContract(typeof (Model.ServiceFault))]
        ModelMetrics ModelMetrics_GetById(int id);
        #endregion

        [OperationContract]
        [FaultContract(typeof(Model.ServiceFault))]
        bool IsValidEmail(string email);
    }

}
