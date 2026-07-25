using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HospitalManagementSystemDTO
{
    public class SessionData
    {
        public string sessionid { get; set; }
        public int userid { get; set; }
        public int roleid { get; set; }
        public string isactive { get; set; }
        public DateTime createddate { get; set; }
        public string isauthenticated { get; set; }
        public string isauthorization { get; set; }
        public string username { get; set; }
        public string email { get; set; }
        public string mobile { get; set; }
        public string rolename { get; set; }
    }
}
