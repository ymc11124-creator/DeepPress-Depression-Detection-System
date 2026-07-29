using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DP.Data
{
    public interface IAuditInfo
    {
        Nullable<System.DateTime> created_on { get; set; }
        Nullable<System.DateTime> modified_on { get; set; }
    }
}
