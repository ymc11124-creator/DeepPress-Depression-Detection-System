using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Runtime.Serialization;

namespace DPWcfService.Model
{
    [DataContract]
    public class EEGRecords
    {
        [DataMember]
        public int PkId {  get; set; }

        [DataMember]
        public int PatientPkId {  get; set; }

        [DataMember]
        public string Result { get; set; }

        [DataMember]
        public int ProbabilityPercentage {  get; set; }

        [DataMember]
        public int MDDVotes {  get; set; }

        [DataMember]
        public int TotalEpochs {  get; set; }

        [DataMember]
        public decimal Confidence { get; set; }

        [DataMember]
        public float FrontalAlphaAsymmetry {  get; set; }

        [DataMember]
        public float FrontalThetaPower {  get; set; }

        [DataMember]
        public float GlobalBetaPower {  get; set; }

        [DataMember]
        public float GlobalDeltaPower {  get; set; }

        [DataMember]
        public float Sfreq {  get; set; }

        [DataMember]
        public int NChannels {  get; set; }

        [DataMember]
        public float DurationSeconds { get; set; }

        [DataMember]
        public int Highpass {  get; set; }

        [DataMember]
        public int Lowpass { get; set; }

        [DataMember]
        public DateTime CreatedAt { get; set; }

        [DataMember]
        public int? SubmittedBy {  get; set; }

        [DataMember]
        public string FilePath { get; set; }

        [DataMember]
        public DateTime RecordingDate { get; set; }

        [DataMember]
        public string Patients {  get; set; }
    }
}