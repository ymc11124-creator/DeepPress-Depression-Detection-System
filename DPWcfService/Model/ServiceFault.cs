using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace DPWcfService.Model
{
    using System.Runtime.Serialization;

    [DataContract]
    public class ServiceFault
    {
        public ServiceFault(string msg)
        {
            FaultMessage = msg;
        }

        [DataMember]
        public string FaultMessage { get; set; }
    }
}