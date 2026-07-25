using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HospitalManagementSystemDTO
{
    public class RegisterDTO
    {
        public int userid { get; set; }
        public string fullname { get; set; }
        public string username { get; set; }
        public string email { get; set; }
        public string mobile { get; set; }
        public int roleid { get; set; }
        public string rolename { get; set; }
        public string bloodgroup { get; set; }
        public string password { get; set; }
        public string confirmpassword { get; set; }
        public string agree { get; set; }
        public DateTime createddate { get; set; } = DateTime.Now;
    }
}
