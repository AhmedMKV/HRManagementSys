using HRManagementSys.Models;
using System.Threading.Tasks;

namespace HRManagementSys.Interfaces
{
    public interface IEmployeeRepository : IRepository<Employee>
    {
        Task<Employee?> GetByUserIdAsync(int userId);
        Task<IEnumerable<Employee>> GetActiveEmployeesAsync();
        Task<IEnumerable<Employee>> GetEmployeesByDepartmentAsync(string department);
    }
}
