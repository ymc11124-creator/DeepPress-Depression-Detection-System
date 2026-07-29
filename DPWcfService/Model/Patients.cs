using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Runtime.Serialization;

namespace DPWcfService.Model
{
    [DataContract]
    public class Patients
    {
        [DataMember]
        public int PkId {  get; set; }

        [DataMember]
        public string PatientName { get; set; }

        [DataMember]
        public string PhoneNumber {  get; set; }

        [DataMember]
        public string RecordingCondition {  get; set; }

        [DataMember]
        public int Age {  get; set; }

        [DataMember]
        public string Gender {  get; set; }

        [DataMember]
        public DateTime DateBirth {  get; set; }

        [DataMember]
        public string EEGReason {  get; set; }

        [DataMember]
        public string MedicalHistory {  get; set; }

        [DataMember]
        public string Medications {  get; set; }

        [DataMember]
        public string PreviousEEG {  get; set; }

        [DataMember]
        public string SleepDeprived {  get; set; }

        [DataMember]
        public DateTime RecordingDate {  get; set; }

        [DataMember]
        public string UploadedEdfFile {  get; set; }

        
    }
}