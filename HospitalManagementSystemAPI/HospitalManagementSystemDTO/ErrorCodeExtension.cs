using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Reflection;


namespace HospitalManagementSystemDTO
{
    public static class ErrorCodeExtension
    {
        public static string GetErrorCodeDescription(this ErrorCodes errorCode)
        {
            FieldInfo field = errorCode.GetType().GetField(errorCode.ToString());

            if (field != null)
            {
                DescriptionAttribute attribute =
                    (DescriptionAttribute)Attribute.GetCustomAttribute(
                        field,
                        typeof(DescriptionAttribute));

                if (attribute != null)
                    return attribute.Description;
            }

            return errorCode.ToString();
        }
    }
}
