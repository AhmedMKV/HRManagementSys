namespace HRManagementSys.Dtos
{
    public class SetSalaryDto
    {
        public int EmployeeId { get; set; }
        public decimal BaseSalary { get; set; }
        public DateTime EffectiveDate { get; set; }
    }
}
