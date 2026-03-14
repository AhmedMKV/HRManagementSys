using HRManagementSys.Models;
using System.Threading.Tasks;

namespace HRManagementSys.Interfaces
{
    public interface IRoleRepository : IRepository<Role>
    {
        Task<Role?> GetByNameAsync(string name);
        Task<Role?> GetWithPermissionsAsync(int roleId);
        Task<IEnumerable<Role>> GetRolesWithPermissionsAsync();
    }
}
