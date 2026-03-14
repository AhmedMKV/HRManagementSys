using HRManagementSys.Data;
using HRManagementSys.Interfaces;
using HRManagementSys.Models;
using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace HRManagementSys.Repositories
{
    public class SalaryRepository : Repository<Salary>, ISalaryRepository
    {
        public SalaryRepository(ApplicationDbContext context) : base(context)
        {
        }

        public async Task<Salary?> GetByEmployeeIdAsync(int employeeId)
        {
            return await _context.Salaries
                .Include(s => s.Employee)
                .ThenInclude(e => e.User)
                .FirstOrDefaultAsync(s => s.EmployeeId == employeeId);
        }

        public async Task<IEnumerable<Salary>> GetAllWithEmployeesAsync()
        {
            return await _context.Salaries
                .Include(s => s.Employee)
                .ThenInclude(e => e.User)
                .ToListAsync();
        }

        public override async Task<Salary?> GetByIdAsync(int id)
        {
            return await _context.Salaries
                .Include(s => s.Employee)
                .ThenInclude(e => e.User)
                .FirstOrDefaultAsync(s => s.Id == id);
        }
    }
}
