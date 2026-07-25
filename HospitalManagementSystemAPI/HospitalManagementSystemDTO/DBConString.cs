using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HospitalManagementSystemDTO
{
    public class DBConString
    {
        public DBConString()
        {
        }
        public static string ConnectionString()
        {
            return System.Configuration.ConfigurationManager.AppSettings["DBCon"].ToString();
        }
        public static string ConnectionString(string PortalAlias)
        {
            string str = System.Configuration.ConfigurationManager.AppSettings["DBCon"].ToString();
            try
            {
                str = str.Replace("*****", PortalAlias);
                return str;
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("DBConString", "ConnectionString", ex.Message);
                return str;
            }
        }
        public static string ConnectionStringAdmin()
        {
            return System.Configuration.ConfigurationManager.AppSettings["DBCon"].ToString();
        }
        public static string ConnectionStringAdminMaster()
        {
            return System.Configuration.ConfigurationManager.AppSettings["DBConAdminMaster"].ToString();
        }
        public static string GetConnectionString(string strNewDatabase)
        {
            string strConn = System.Configuration.ConfigurationManager.AppSettings["DBCon"].ToString();
            int intPos = strConn.IndexOf("database=");
            int intLen = "database=".Length;
            string strOld = strConn.Substring(intPos, strConn.IndexOf(';', intPos) - intPos);
            strConn = strConn.Replace(strOld, "database=" + strNewDatabase);
            return strConn;
        }

        public static string GetAdminDBName()
        {
            string strConn = System.Configuration.ConfigurationManager.AppSettings["DBConAdmin"].ToString();
            int intPos = strConn.IndexOf("database=");
            string strOld = strConn.Substring(intPos, strConn.IndexOf(';', intPos) - intPos);
            strOld = strOld.Replace("database=", string.Empty);
            return strOld;
        }
        public static string GetAdminMasterDBName()
        {
            string strConn = System.Configuration.ConfigurationManager.AppSettings["DBConAdminMaster"].ToString();
            int intPos = strConn.IndexOf("database=");
            string strOld = strConn.Substring(intPos, strConn.IndexOf(';', intPos) - intPos);
            strOld = strOld.Replace("database=", string.Empty);
            return strOld;
        }
        public static bool IsReadOnlyAccess()
        {
            try
            {
                if (System.Configuration.ConfigurationManager.AppSettings["IsReadOnlyAccess"] != null)
                {
                    string Flag = System.Configuration.ConfigurationManager.AppSettings["IsReadOnlyAccess"].ToString();
                    if (Flag == "Y")
                        return true;
                }
                return false;
            }
            catch (Exception ex)
            {
                Errorlog.WriteErrorLog("DBConString.cs", "IsReadOnlyAccess", ex.Message);
                return false;
            }
        }
    }
}
