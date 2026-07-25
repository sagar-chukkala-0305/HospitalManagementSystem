using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Reflection;
using System.IO;

namespace HospitalManagementSystemDTO
{
    public class Errorlog
    {
        public static string path = string.Empty;
        public static void WriteErrorLog(string PageName, string functionName, string message)
        {
            path = Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location);
            try
            {
                string projectPath = AppDomain.CurrentDomain.BaseDirectory;
                string currentDate = DateTime.Now.ToString("yyyyMMdd");
                string logFolderPath = Path.Combine(projectPath, "Logs");
                string logFilePath = Path.Combine(logFolderPath, currentDate + "_ErrorAPIlog.txt");
                WriteLogs(logFolderPath, logFilePath, PageName, functionName, message);
            }
            catch (Exception ex) { }
        }
        public static void WriteWarnLog(string PageName, string functionName, string message)
        {
            path = Path.GetDirectoryName(Assembly.GetExecutingAssembly().Location);
            try
            {
                string projectPath = AppDomain.CurrentDomain.BaseDirectory;
                string currentDate = DateTime.Now.ToString("yyyyMMdd");
                string logFolderPath = Path.Combine(projectPath, "Logs");
                string logFilePath = Path.Combine(logFolderPath, currentDate + "_WarnAPIlog.txt");
                WriteLogs(logFolderPath, logFilePath, PageName, functionName, message);
            }
            catch (Exception ex) { }
        }
        public static void WriteLogs(string logFolderPath, string logFilePath, string PageName, string functionName, string message)
        {
            try
            {
                Directory.CreateDirectory(logFolderPath);
                using (StreamWriter sWrite = File.AppendText(logFilePath))
                {
                    sWrite.Write("\r\nLog Entry: ");
                    sWrite.WriteLine("{0}--{1}--{2}--{3}--{4}", DateTime.Now.ToString("yyyy-MM-dd"), DateTime.Now.ToString("HH:mm:ss"), PageName, functionName, message);
                }

            }
            catch (Exception ex) { }
        }
    }
}
