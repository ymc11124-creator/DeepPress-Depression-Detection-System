using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.Web;

namespace DPWcfService.Model
{
    [DataContract]
    public class UserRoles
    {
        [DataMember]
        public int PkId {  get; set; }

        [DataMember]
        public string UserRole {  get; set; }
    }
}