using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HospitalManagementSystemDTO
{
    public enum ErrorCodes
    {
        [Description("No Data Found")]
        No_Data_Found = 1,

        [Description("Data Saved Successfully")]
        Save_Success = 2,

        [Description("Data Save Failed")]
        Save_Failed = 3,

        [Description("Data Updated Successfully")]
        Update_Success = 4,

        [Description("Data Update Failed")]
        Update_Failed = 5,

        [Description("Data Deleted Successfully")]
        Delete_Success = 6,

        [Description("Data Delete Failed")]
        Delete_Failed = 7,

        [Description("Invalid Request")]
        Invalid_Request = 8,

        [Description("Unexpected Error")]
        Unexpected_Error = 9,

        [Description("None")]
        None = 10,

        [Description("Error Exception")]
        Error_Exception = 11,

        [Description("Session Expired Login Again")]
        Session_Expired_Login_Again = 12,

        [Description("Invalid RoleId")]
        Invalid_RoleId = 13,

        [Description("Invalid Template Details")]
        Invalid_Template_Details = 14,

        [Description("Invalid otp")]
        Invalid_Otp = 15,

    }
}
