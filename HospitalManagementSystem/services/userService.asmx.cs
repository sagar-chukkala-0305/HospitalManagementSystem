using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using HospitalManagementSystemDTO;
using HospitalManagementSystemBLL.users;
using System.Data;
using Newtonsoft.Json;

namespace HospitalManagementSystem.services
{
    /// <summary>
    /// Summary description for userService
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    [System.Web.Script.Services.ScriptService]
    public class userService : System.Web.Services.WebService
    {

        SessionData objSessionData = new SessionData();
        string sessionid = string.Empty;
        public userService()
        {
            ApiResult<SessionData> apiResult = new ApiResult<SessionData>();
            sessionid = Context.Request.Headers["sessionid"];
            if (!string.IsNullOrEmpty(sessionid))
                apiResult = new userBLL().GetSessionData(sessionid);
            if (apiResult.ResultData == null)
                objSessionData = null;
            objSessionData = apiResult.ResultData;
        }

        [WebMethod(EnableSession = true)]
        public string GetLogin(string username, string password, string role)
        {
            ApiResult<LoginDTO> apiResult = new ApiResult<LoginDTO>();
            try
            {
                //if (objSessionData == null)
                //    apiResult = new ApiResult<LoginDTO>(ResultType.WARNING, ErrorCodes.Session_Expired_Login_Again, ErrorCodes.Session_Expired_Login_Again.GetErrorCodeDescription(), new LoginDTO());

                apiResult = new userBLL().GetLogin(username, password, role);
                return JsonConvert.SerializeObject(apiResult);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("userService.cs", "GetLogin", ex.Message);
                apiResult = new ApiResult<LoginDTO>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), new LoginDTO());
                return JsonConvert.SerializeObject(apiResult);
            }
        }
        [WebMethod(EnableSession = true)]
        public string SessionData()
        {
            ApiResult<SessionData> apiResult = new ApiResult<SessionData>();
            try
            {
                //if (objSessionData == null)
                //    apiResult = new ApiResult<LoginDTO>(ResultType.WARNING, ErrorCodes.Session_Expired_Login_Again, ErrorCodes.Session_Expired_Login_Again.GetErrorCodeDescription(), new LoginDTO());
                apiResult = new ApiResult<SessionData>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), objSessionData);
                return JsonConvert.SerializeObject(apiResult);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("userService.cs", "GetLogin", ex.Message);
                apiResult = new ApiResult<SessionData>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), new SessionData());
                return JsonConvert.SerializeObject(apiResult);
            }
        }

        [WebMethod(EnableSession = true)]
        public string RegisterData(RegisterDTO objRegisterDTO)
        {
            ApiResult<int> apiResult = new ApiResult<int>();
            try
            {
                apiResult = new userBLL().RegisterData(objRegisterDTO);
                return JsonConvert.SerializeObject(apiResult);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("userService.cs", "RegisterData", ex.Message);
                apiResult = new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
                return JsonConvert.SerializeObject(apiResult);
            }
        }
        [WebMethod(EnableSession = true)]
        public string SendVerificationCode(string email)
        {
            ApiResult<bool> apiResult = new ApiResult<bool>();
            try
            {
                apiResult = new userBLL().SendVerificationCode(email);
                return JsonConvert.SerializeObject(apiResult);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("userService.cs", "SendVerificationCode", ex.Message);
                apiResult = new ApiResult<bool>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), false);
                return JsonConvert.SerializeObject(apiResult);
            }
        }
        [WebMethod(EnableSession = true)]
        public string VerificationCode(string otp)
        {
            ApiResult<bool> apiResult = new ApiResult<bool>();
            try
            {
                apiResult = new userBLL().VerificationCode(otp);
                return JsonConvert.SerializeObject(apiResult);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("userService.cs", "VerificationCode", ex.Message);
                apiResult = new ApiResult<bool>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), false);
                return JsonConvert.SerializeObject(apiResult);
            }
        }
        [WebMethod(EnableSession = true)]
        public string UpdatePassword(string email, string password)
        {
            ApiResult<int> apiResult = new ApiResult<int>();
            try
            {
                apiResult = new userBLL().UpdatePassword(email, password);
                return JsonConvert.SerializeObject(apiResult);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("userService.cs", "VerificationCode", ex.Message);
                apiResult = new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
                return JsonConvert.SerializeObject(apiResult);
            }
        }

    }
}
