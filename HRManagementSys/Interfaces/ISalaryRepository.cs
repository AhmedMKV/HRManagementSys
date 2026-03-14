using HRManagementSys.Models;
using System.Threading.Tasks;

namespace HRManagementSys.Interfaces
{
    public interface ISalaryRepository : IRepository<Salary>
    {
        Task<Salary?> GetByEmployeeIdAsync(int employeeId);
        Task<IEnumerable<Salary>> GetAllWithEmployeesAsync();
    }
}
