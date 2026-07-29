using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Runtime.Serialization;
using System.EnterpriseServices.Internal;

namespace DPWcfService.Model
{
    [DataContract]
    public class Users
    {
        [DataMember]
        public int PkId {  get; set; }

        [DataMember]
        public string UserName {  get; set; }

        [DataMember]
        public string UserEmail {  get; set; }

        [DataMember] 
        public string UserContact { get; set; }

        [DataMember]
        public string UserPassword { get; set; }

        [DataMember]
        public int UserRolePkId { get; set; }

        [DataMember]
        public string UserRole {  get; set; }
    }
}