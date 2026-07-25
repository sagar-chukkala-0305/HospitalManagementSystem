using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using HospitalManagementSystemDTO;
using MySql.Data.MySqlClient;
using System.Data;

namespace HospitalManagementSystemDAL.users
{
    public class userDAL
    {
        public userDAL()
        {

        }
        public ApiResult<DataTable> GetSessionData(string sessionid)
        {
            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                try
                {
                    string sSql = string.Empty;
                    sSql = @"select s.sessionid,s.userid,s.roleid,s.isactive,s.createddate,s.isauthenticated,s.isauthorization,u.username,u.email,u.mobile,r.rolename from sessiondata s inner join users u on s.userid=u.userid inner join roles r on s.roleid=r.roleid where s.sessionid=@sessionid and s.isactive=@isactive and s.isactive=@isactive and r.isactive=@isactive";
                    connection.Open();
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@sessionid", sessionid);
                    cmd.Parameters.AddWithValue("@isactive", "Y");

                    MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                    DataTable dtSessionData = new DataTable();
                    da.Fill(dtSessionData);
                    connection.Close();
                    if (dtSessionData.Rows.Count == 0)
                        return new ApiResult<DataTable>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), new DataTable());
                    return new ApiResult<DataTable>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), dtSessionData);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "GetSessionData", ex.Message);
                    return new ApiResult<DataTable>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), new DataTable());
                }
            }
        }
        public ApiResult<DataTable> GetLogin(string username, string password, string role)
        {
            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                try
                {
                    string sSql = string.Empty;
                    sSql = @"select u.userid,u.username,u.email,u.mobile,u.isactive,r.roleid,r.rolename from users u inner join roles r on u.roleid=r.roleid where u.username=@username and u.password=@password and u.isactive=@isactive and r.isactive=@isactive and r.rolename=@rolename";
                    connection.Open();
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@username", username);
                    cmd.Parameters.AddWithValue("@password", password);
                    cmd.Parameters.AddWithValue("@isactive", "Y");
                    cmd.Parameters.AddWithValue("@rolename", role);

                    MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                    DataTable dtUsers = new DataTable();
                    da.Fill(dtUsers);
                    connection.Close();
                    if (dtUsers.Rows.Count == 0)
                        return new ApiResult<DataTable>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), new DataTable());
                    return new ApiResult<DataTable>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), dtUsers);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "GetLogin", ex.Message);
                    return new ApiResult<DataTable>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), new DataTable());
                }
            }
        }
        public ApiResult<int> SaveSessionData(SessionData objSessionData)
        {

            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionStringAdmin()))
            {
                int result = 0;
                try
                {
                    string sSql = @"insert into sessiondata(sessionid,userid,roleid,isactive,createddate,isauthenticated,isauthorization)
                                    values(@sessionid,@userid,@roleid,@isactive,@createddate,@isauthenticated,@isauthorization)";

                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@sessionid", objSessionData.sessionid);
                    cmd.Parameters.AddWithValue("@userid", objSessionData.userid);
                    cmd.Parameters.AddWithValue("@roleid", objSessionData.roleid);
                    cmd.Parameters.AddWithValue("@isactive", objSessionData.isactive);
                    cmd.Parameters.AddWithValue("@createddate", objSessionData.createddate);
                    cmd.Parameters.AddWithValue("@isauthenticated", objSessionData.isauthenticated);
                    cmd.Parameters.AddWithValue("@isauthorization", objSessionData.isauthorization);
                    connection.Open();
                    result = cmd.ExecuteNonQuery();
                    connection.Close();
                    if (result == 0)
                        return new ApiResult<int>(ResultType.WARNING, ErrorCodes.Save_Failed, ErrorCodes.Save_Failed.GetErrorCodeDescription(), 0);
                    return new ApiResult<int>(ResultType.SUCCESS, ErrorCodes.Save_Success, ErrorCodes.Save_Success.GetErrorCodeDescription(), result);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "SaveSessionData", ex.Message);
                    return new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
                }
            }
        }

        public ApiResult<int> RegisterData(RegisterDTO objRegisterDTO)
        {

            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionStringAdmin()))
            {
                int result = 0;
                try
                {
                    connection.Open();

                    string sSql = @"select roleid from roles where rolename=@rolename and isactive=@isactive limit 1";
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@rolename", objRegisterDTO.rolename);
                    cmd.Parameters.AddWithValue("@isactive", "Y");

                    object objResult = cmd.ExecuteScalar();
                    if (string.IsNullOrEmpty(objResult.ToString()) || Convert.ToInt32(objResult.ToString()) == 0)
                        return new ApiResult<int>(ResultType.WARNING, ErrorCodes.Invalid_RoleId, ErrorCodes.Invalid_RoleId.GetErrorCodeDescription(), 0);
                    objRegisterDTO.roleid = Convert.ToInt32(objResult.ToString());

                    sSql = @"insert into users(username,password,roleid,email,mobile,isactive,createddate)
                                    values(@username,@password,@roleid,@email,@mobile,@isactive,@createddate)";

                    cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@username", objRegisterDTO.username);
                    cmd.Parameters.AddWithValue("@password", objRegisterDTO.password);
                    cmd.Parameters.AddWithValue("@roleid", objRegisterDTO.roleid);
                    cmd.Parameters.AddWithValue("@email", objRegisterDTO.email);
                    cmd.Parameters.AddWithValue("@mobile", objRegisterDTO.mobile);
                    cmd.Parameters.AddWithValue("@isactive", "Y");
                    cmd.Parameters.AddWithValue("@createddate", objRegisterDTO.createddate);
                    result = cmd.ExecuteNonQuery();
                    connection.Close();
                    if (result == 0)
                        return new ApiResult<int>(ResultType.WARNING, ErrorCodes.Save_Failed, ErrorCodes.Save_Failed.GetErrorCodeDescription(), 0);
                    return new ApiResult<int>(ResultType.SUCCESS, ErrorCodes.Save_Success, ErrorCodes.Save_Success.GetErrorCodeDescription(), result);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "RegisterData", ex.Message);
                    return new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
                }
            }
        }

        public ApiResult<DataTable> GetMessageTemplateDetails(string templateAlias)
        {
            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                try
                {
                    string sSql = string.Empty;
                    sSql = @"select t.id,t.templatealias,td.messagetype,td.messagedetailstype,td.messagedetails from messagetemplates t inner join messagetemplatesdetails td on t.id=td.templateid where t.templatealias=@templatealias and t.isactive=@isactive and td.isactive=@isactive";
                    connection.Open();
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@templatealias", templateAlias);
                    cmd.Parameters.AddWithValue("@isactive", "Y");

                    MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                    DataTable dtTemplate = new DataTable();
                    da.Fill(dtTemplate);
                    connection.Close();
                    if (dtTemplate.Rows.Count == 0)
                        return new ApiResult<DataTable>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), new DataTable());
                    return new ApiResult<DataTable>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), dtTemplate);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "GetLogin", ex.Message);
                    return new ApiResult<DataTable>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), new DataTable());
                }
            }
        }
        public ApiResult<DataTable> GetPortalDetails()
        {
            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                try
                {
                    string sSql = string.Empty;
                    sSql = @"select smtpclient,email,mobile,port,credentials,enablessl from portaldetails where isactive=@isactive";
                    connection.Open();
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@isactive", "Y");

                    MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                    DataTable dtPoatls = new DataTable();
                    da.Fill(dtPoatls);
                    connection.Close();
                    if (dtPoatls.Rows.Count == 0)
                        return new ApiResult<DataTable>(ResultType.WARNING, ErrorCodes.No_Data_Found, ErrorCodes.No_Data_Found.GetErrorCodeDescription(), new DataTable());
                    return new ApiResult<DataTable>(ResultType.SUCCESS, ErrorCodes.None, ErrorCodes.None.GetErrorCodeDescription(), dtPoatls);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "GetLogin", ex.Message);
                    return new ApiResult<DataTable>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), new DataTable());
                }
            }
        }

        public ApiResult<int> SaveVerificationCode(string email, string otp)
        {

            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                int result = 0;
                try
                {
                    connection.Open();
                    string sSql = @"insert into userverifications(email,otp,status,isactive,createddate)
                                    values(@email,@otp,@status,@isactive,@createddate)";
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@otp", otp);
                    cmd.Parameters.AddWithValue("@status", "Y");
                    cmd.Parameters.AddWithValue("@isactive", "Y");
                    cmd.Parameters.AddWithValue("@createddate", DateTime.Now);
                    result = cmd.ExecuteNonQuery();
                    connection.Close();
                    if (result == 0)
                        return new ApiResult<int>(ResultType.WARNING, ErrorCodes.Save_Failed, ErrorCodes.Save_Failed.GetErrorCodeDescription(), 0);
                    return new ApiResult<int>(ResultType.SUCCESS, ErrorCodes.Save_Success, ErrorCodes.Save_Success.GetErrorCodeDescription(), result);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "SaveVerificationCode", ex.Message);
                    return new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
                }
            }
        }
        public ApiResult<string> VerificationCode(string otp)
        {

            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                try
                {
                    connection.Open();
                    string sSql = @"select otp from userverifications where otp=@otp and status=@status and isactive=@isactive";
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@otp", otp);
                    cmd.Parameters.AddWithValue("@status", "Y");
                    cmd.Parameters.AddWithValue("@isactive", "Y");
                    object objResult = cmd.ExecuteScalar();
                    connection.Close();
                    if (string.IsNullOrEmpty(objResult.ToString()))
                        return new ApiResult<string>(ResultType.WARNING, ErrorCodes.Save_Failed, ErrorCodes.Save_Failed.GetErrorCodeDescription(), string.Empty);
                    return new ApiResult<string>(ResultType.SUCCESS, ErrorCodes.Save_Success, ErrorCodes.Save_Success.GetErrorCodeDescription(), objResult.ToString());
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "VerificationCode", ex.Message);
                    return new ApiResult<string>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), string.Empty);
                }
            }
        }
        public ApiResult<int> UpdateVerificationCode(string otp)
        {

            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                int result = 0;
                try
                {
                    connection.Open();
                    string sSql = @"update userverifications set status=@status where otp=@otp";
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@otp", otp);
                    cmd.Parameters.AddWithValue("@status", "N");
                    result = cmd.ExecuteNonQuery();
                    connection.Close();
                    if (result == 0)
                        return new ApiResult<int>(ResultType.WARNING, ErrorCodes.Save_Failed, ErrorCodes.Save_Failed.GetErrorCodeDescription(), 0);
                    return new ApiResult<int>(ResultType.SUCCESS, ErrorCodes.Save_Success, ErrorCodes.Save_Success.GetErrorCodeDescription(), result);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "SaveVerificationCode", ex.Message);
                    return new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
                }
            }
        }
        public ApiResult<int> UpdatePassword(string email,string password)
        {

            using (MySqlConnection connection = new MySqlConnection(DBConString.ConnectionString()))
            {
                int result = 0;
                try
                {
                    connection.Open();
                    string sSql = @"update users set password=@password where email=@email";
                    MySqlCommand cmd = new MySqlCommand(sSql, connection);
                    cmd.Parameters.AddWithValue("@password", password);
                    cmd.Parameters.AddWithValue("@email", email);
                    result = cmd.ExecuteNonQuery();
                    connection.Close();
                    if (result == 0)
                        return new ApiResult<int>(ResultType.WARNING, ErrorCodes.Save_Failed, ErrorCodes.Save_Failed.GetErrorCodeDescription(), 0);
                    return new ApiResult<int>(ResultType.SUCCESS, ErrorCodes.Save_Success, ErrorCodes.Save_Success.GetErrorCodeDescription(), result);
                }
                catch (Exception ex)
                {
                    Errorlog.WriteErrorLog("UsersDAL.cs", "SaveVerificationCode", ex.Message);
                    return new ApiResult<int>(ResultType.ERROR, ErrorCodes.Error_Exception, ErrorCodes.Error_Exception.GetErrorCodeDescription(), 0);
                }
            }
        }
    }
}
