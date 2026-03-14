using HRManagementSys.Dtos;
using HRManagementSys.Interfaces;
using HRManagementSys.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;

namespace HRManagementSys.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class PayrollController : ControllerBase
    {
        private readonly ISalaryRepository _salaryRepository;
        private readonly IEmployeeRepository _employeeRepository;

        public PayrollController(ISalaryRepository salaryRepository, IEmployeeRepository employeeRepository)
        {
            _salaryRepository = salaryRepository;
            _employeeRepository = employeeRepository;
        }

        [HttpGet("salaries")]
        [Authorize(Policy = "view_payroll")]
        public async Task<IActionResult> GetSalaries()
        {
            try
            {
                var salaries = await _salaryRepository.GetAllWithEmployeesAsync();
                var salaryDtos = salaries.Select(s => new
                {
                    s.Id,
                    s.BaseSalary,
                    s.EffectiveDate,
                    Employee = new
                    {
                        s.Employee.Id,
                        s.Employee.FirstName,
                        s.Employee.LastName,
                        s.Employee.Email,
                        Username = s.Employee.User?.Username
                    }
                });

                return Ok(new { message = "Salaries retrieved successfully", data = salaryDtos });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving salaries", error = ex.Message });
            }
        }

        [HttpPost("set-salary")]
        [Authorize(Policy = "set_salary")]
        public async Task<IActionResult> SetSalary([FromBody] SetSalaryDto salaryDto)
        {
            try
            {
                var existingSalary = await _salaryRepository.GetByEmployeeIdAsync(salaryDto.EmployeeId);

                if (existingSalary != null)
                {
                    existingSalary.BaseSalary = salaryDto.BaseSalary;
                    existingSalary.EffectiveDate = salaryDto.EffectiveDate;
                    await _salaryRepository.UpdateAsync(existingSalary);
                }
                else
                {
                    var salary = new Salary
                    {
                        EmployeeId = salaryDto.EmployeeId,
                        BaseSalary = salaryDto.BaseSalary,
                        EffectiveDate = salaryDto.EffectiveDate
                    };
                    await _salaryRepository.AddAsync(salary);
                }

                await _salaryRepository.SaveChangesAsync();

                return Ok(new { message = "Salary set successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error setting salary", error = ex.Message });
            }
        }

        [HttpGet("my-salary")]
        public async Task<IActionResult> GetMySalary()
        {
            try
            {
                var userId = int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)?.Value ?? "0");
                
                var employee = await _employeeRepository.GetByUserIdAsync(userId);

                if (employee == null)
                {
                    return NotFound(new { message = "Employee record not found" });
                }

                if (employee.Salary == null)
                {
                    return NotFound(new { message = "Salary information not found" });
                }

                return Ok(new { 
                    message = "Salary information retrieved successfully", 
                    data = new {
                        employee.Salary.BaseSalary,
                        employee.Salary.EffectiveDate
                    }
                });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving salary", error = ex.Message });
            }
        }
    }
}
