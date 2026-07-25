using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using HospitalManagementSystemDTO;
using HospitalManagementSystemDAL.users;
using System.Data;
using System.Net.Mail;
using System.Net;

namespace HospitalManagementSystemBLL.users
{
    public class userBLL
    {
        public userBLL()
        {

        }

        public ApiResult<SessionData> GetSessionData(string sessionid)
        {
            try
            {
                SessionData objSessionData = new SessionData();
                DataTable dtSessionData = new userDAL().GetSessionData(sessionid).ResultData;
                if (dtSessionData.Rows.Count > 0)
                {
                    objSessionData.sessionid = dtSessionData.Rows[0]["sessionid"].ToString();
                    objSessionData.userid = Convert.ToInt32(dtSessionData.Rows[0]["userid"].ToString());
                    objSessionData.roleid = Convert.ToInt32(dtSessionData.Rows[0]["roleid"].ToString());
                    objSessionData.isactive = dtSessionData.Rows[0]["isactive"].ToString();
                    objSessionData.createddate = Convert.ToDateTime(dtSessionData.Rows[0]["createddate"].ToString());
                    objSessionData.isauthenticated = dtSessionData.Rows[0]["isauthenticated"].ToString();
                    objSessionData.isauthorization = dtSessionData.Rows[0]["isauthorization"].ToString();
                    objSessionData.username = dtSessionData.Rows[0]["username"].ToString();
                    objSessionData.email = dtSessionData.Rows[0]["email"].ToString();
                    objSessionData.mobile = dtSessionData.Rows[0]["mobile"].ToString();
                    objSessionData.rolename = dtSessionData.Rows[0]["rolename"].ToString();
                    return new ApiResult<SessionData>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), objSessionData);
                }
                return new ApiResult<SessionData>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), null);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "GetSessionData", ex.Message);
                return new ApiResult<SessionData>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), null);
            }
        }

        public ApiResult<LoginDTO> GetLogin(string username, string password, string role)
        {
            LoginDTO objLoginDTO = new LoginDTO();
            try
            {
                DataTable dtUsers = new userDAL().GetLogin(username, password, role).ResultData;
                if (dtUsers.Rows.Count == 0)
                    return new ApiResult<LoginDTO>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), new LoginDTO());
                objLoginDTO.userid = Convert.ToInt32(dtUsers.Rows[0]["userid"].ToString());
                objLoginDTO.username = dtUsers.Rows[0]["username"].ToString();
                objLoginDTO.roleid = Convert.ToInt32(dtUsers.Rows[0]["roleid"].ToString());
                objLoginDTO.rolename = dtUsers.Rows[0]["rolename"].ToString();
                objLoginDTO.isactive = dtUsers.Rows[0]["isactive"].ToString();
                objLoginDTO.isauthenticated = "Y";
                objLoginDTO.isauthorization = "Y";
                objLoginDTO.sessionid = Guid.NewGuid().ToString("N");

                SessionData objSessionData = new SessionData();
                objSessionData.sessionid = objLoginDTO.sessionid;
                objSessionData.userid = objLoginDTO.userid;
                objSessionData.roleid = objLoginDTO.roleid;
                objSessionData.isactive = objLoginDTO.isactive;
                objSessionData.createddate = DateTime.Now;
                objSessionData.isauthenticated = objLoginDTO.isauthenticated;
                objSessionData.isauthorization = objLoginDTO.isauthorization;
                int reslut = new userDAL().SaveSessionData(objSessionData).ResultData;
                if (reslut == 0)
                    return new ApiResult<LoginDTO>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), new LoginDTO());
                return new ApiResult<LoginDTO>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), objLoginDTO);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "GetLogin", ex.Message);
                return new ApiResult<LoginDTO>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), new LoginDTO());
            }
        }

        public ApiResult<int> RegisterData(RegisterDTO objRegisterDTO)
        {
            ApiResult<int> apiResult = new ApiResult<int>();
            try
            {
                apiResult = new userDAL().RegisterData(objRegisterDTO);
                if (apiResult.ResultData == 1)
                    SendRegisterEmail(objRegisterDTO);
                return apiResult;
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "RegisterData", ex.Message);
                return new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
            }
        }

        public ApiResult<bool> SendRegisterEmail(RegisterDTO objRegisterDTO)
        {
            try
            {
                string subject = string.Empty;
                string body = string.Empty;
                bool flag = false;

                DataTable dtTemplate = new userDAL().GetMessageTemplateDetails("user_registration").ResultData;
                if (dtTemplate.Rows.Count == 0)
                    return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.Invalid_Template_Details, ErrorCodes.Invalid_Template_Details.GetErrorCodeDescription(), false);
                DataRow[] drRows = dtTemplate.Select("messagedetailstype='email_subject'");
                if (drRows.Length > 0)
                {
                    DataRow drRow = drRows[0];
                    subject = drRow["messagedetails"].ToString();
                }
                drRows = dtTemplate.Select("messagedetailstype='email_body'");
                if (drRows.Length > 0)
                {
                    DataRow drRow = drRows[0];
                    body = drRow["messagedetails"].ToString();
                }

                body = body.Replace("{{username}}", objRegisterDTO.username ?? "")
                           .Replace("{{email}}", objRegisterDTO.email ?? "")
                           .Replace("{{rolename}}", objRegisterDTO.rolename ?? "")
                           .Replace("{{password}}", objRegisterDTO.password ?? "");

                DataTable dtPortal = new userDAL().GetPortalDetails().ResultData;
                if (dtPortal.Rows.Count > 0)
                    flag = SendCommonEmail(objRegisterDTO.email, subject, body, dtPortal, true).ResultData;
                if (flag)
                    return new ApiResult<bool>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), flag);
                return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), flag);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "SendRegisterEmail", ex.Message);
                return new ApiResult<bool>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), false);
            }
        }
        public ApiResult<bool> SendCommonEmail(string toemail, string subject, string body, DataTable dtPortal, bool flag)
        {
            try
            {
                MailMessage mail = new MailMessage();
                SmtpClient smtpServer = new SmtpClient(dtPortal.Rows[0]["smtpclient"].ToString());

                // Sender email address
                mail.From = new MailAddress(dtPortal.Rows[0]["email"].ToString());
                // Receiver email address
                mail.To.Add(toemail);
                // Email subject
                mail.Subject = subject;
                // Email body
                mail.Body = body;
                mail.IsBodyHtml = true;

                // Configure the SMTP client
                smtpServer.Port = Convert.ToInt32(dtPortal.Rows[0]["port"].ToString());
                smtpServer.Credentials = new NetworkCredential(dtPortal.Rows[0]["email"].ToString(), dtPortal.Rows[0]["credentials"].ToString()); // Use the generated app password here
                bool enablessl = false;
                if (dtPortal.Rows[0]["enablessl"].ToString() == "Y")
                    enablessl = true;
                if (flag)
                    enablessl = flag;
                smtpServer.EnableSsl = enablessl;

                // Send the email
                smtpServer.Send(mail);
                Errorlog.WriteErrorLog("UsersBLL.cs", "SendCommonEmail", "email sent successfuly.");
                return new ApiResult<bool>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), true);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "SendCommonEmail", ex.Message);
                return new ApiResult<bool>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), false);
            }
        }
        public ApiResult<bool> SendVerificationCode(string email)
        {
            try
            {
                string subject = string.Empty;
                string body = string.Empty;
                bool flag = false;

                string otp = GenerateOTP(4).ResultData;
                if (string.IsNullOrEmpty(otp))
                    return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.Invalid_Otp, ErrorCodes.Invalid_Otp.GetErrorCodeDescription(), false);

                DataTable dtTemplate = new userDAL().GetMessageTemplateDetails("user_verification").ResultData;
                if (dtTemplate.Rows.Count == 0)
                    return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.Invalid_Template_Details, ErrorCodes.Invalid_Template_Details.GetErrorCodeDescription(), false);
                DataRow[] drRows = dtTemplate.Select("messagedetailstype='email_subject'");
                if (drRows.Length > 0)
                {
                    DataRow drRow = drRows[0];
                    subject = drRow["messagedetails"].ToString();
                }
                drRows = dtTemplate.Select("messagedetailstype='email_body'");
                if (drRows.Length > 0)
                {
                    DataRow drRow = drRows[0];
                    body = drRow["messagedetails"].ToString();
                }

                body = body.Replace("{{email}}", email ?? "").Replace("{{verificationcode}}", otp ?? "");

                DataTable dtPortal = new userDAL().GetPortalDetails().ResultData;
                if (dtPortal.Rows.Count > 0)
                    flag = SendCommonEmail(email, subject, body, dtPortal, true).ResultData;
                if (flag)
                {
                    new userDAL().SaveVerificationCode(email, otp);
                    return new ApiResult<bool>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), flag);
                }
                return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), flag);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "SendVerificationCode", ex.Message);
                return new ApiResult<bool>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), false);
            }
        }
        public ApiResult<string> GenerateOTP(int length)
        {
            try
            {
                Random random = new Random();
                string otp = random.Next(0, (int)Math.Pow(10, length)).ToString("D" + length);
                return new ApiResult<string>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), otp);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "GenerateOTP", ex.Message);
                return new ApiResult<string>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), string.Empty);
            }
        }
        public ApiResult<bool> VerificationCode(string otp)
        {
            try
            {
                if (string.IsNullOrEmpty(otp))
                    return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.Invalid_Otp, ErrorCodes.Invalid_Otp.GetErrorCodeDescription(), false);

                string verifiactioncode = new userDAL().VerificationCode(otp).ResultData;
                if (string.IsNullOrEmpty(verifiactioncode))
                    return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), false);
                bool flag = false;
                if (otp == verifiactioncode)
                    flag = true;
                if (flag)
                {
                    new userDAL().UpdateVerificationCode(otp);
                    return new ApiResult<bool>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), flag);
                }
                return new ApiResult<bool>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), flag);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "VerificationCode", ex.Message);
                return new ApiResult<bool>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), false);
            }
        }
        public ApiResult<int> UpdatePassword(string email, string password)
        {
            ApiResult<int> apiResult = new ApiResult<int>();
            try
            {
                return new userDAL().UpdatePassword(email, password);
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("UsersBLL.cs", "RegisterData", ex.Message);
                return new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
            }
        }
    }
}
