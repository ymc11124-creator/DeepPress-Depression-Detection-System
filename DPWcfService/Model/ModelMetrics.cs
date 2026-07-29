using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.Web;

namespace DPWcfService.Model
{
    [DataContract]
    public class ModelMetrics
    {
        [DataMember]
        public int PkId {  get; set; }

        [DataMember]
        public float Accuracy {  get; set; }

        [DataMember]
        public float Sensitivity {  get; set; }

        [DataMember]
        public float F1Score {  get; set; }

        [DataMember]
        public string Mode {  get; set; }
    }
}