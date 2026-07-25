using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace HospitalManagementSystemDTO
{
    public class ApiResult<T>
    {
        public string ErrorType { get; set; }

        public string ErrorCode { get; set; }

        public string ErrorDescription { get; set; }

        public T ResultData { get; set; }

        public string OtherData { get; set; }

        public ApiResult()
        {

        }

        public ApiResult(ResultType resultType,ErrorCodes errorCode,string errorDescription,T resultData)
        {
            ErrorType = resultType.ToString();
            ErrorCode = ((int)errorCode).ToString("D4");
            ErrorDescription = errorDescription;
            ResultData = resultData;
        }
    }
}
