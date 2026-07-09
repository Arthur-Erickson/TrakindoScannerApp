namespace BackendAPI.Models
{
    public class EmployeeLicense
    {
        public string IdNo { get; set; }
        public string FullName { get; set; }
        public string Department { get; set; }
        public string Section { get; set; }
        public string LicenseCode { get; set; }
        public string LicenseDescription { get; set; }
        public string AreaDescription { get; set; }
        public DateTime IssueDate { get; set; }
        public DateTime ExpiryDate { get; set; }
        public string Status { get; set; }
        public string Authority { get; set; }
        public string KimperNo { get; set; }
        public string Jabatan { get; set; }
    }
}