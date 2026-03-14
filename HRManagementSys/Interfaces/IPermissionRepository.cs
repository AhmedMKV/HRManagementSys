using HRManagementSys.Models;
using System.Threading.Tasks;

namespace HRManagementSys.Interfaces
{
    public interface IPermissionRepository : IRepository<Permission>
    {
        Task<Permission?> GetByNameAsync(string name);
        Task<IEnumerable<Permission>> GetPermissionsByRoleAsync(int roleId);
    }
}
