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
    public class EmployeeController : ControllerBase
    {
        private readonly IEmployeeRepository _employeeRepository;

        public EmployeeController(IEmployeeRepository employeeRepository)
        {
            _employeeRepository = employeeRepository;
        }

        [HttpGet]
        [Authorize(Policy = "view_employees")]
        public async Task<IActionResult> GetEmployees()
        {
            try
            {
                var employees = await _employeeRepository.GetAllAsync();
                var employeeDtos = employees.Select(e => new
                {
                    e.Id,
                    e.FirstName,
                    e.LastName,
                    e.Email,
                    e.PhoneNumber,
                    e.Department,
                    e.JobTitle,
                    e.HireDate,
                    e.IsActive,
                    Username = e.User?.Username
                });

                return Ok(new { message = "Employees retrieved successfully", data = employeeDtos });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving employees", error = ex.Message });
            }
        }

        [HttpPost]
        [Authorize(Policy = "create_employee")]
        public async Task<IActionResult> CreateEmployee([FromBody] CreateEmployeeDto employeeDto)
        {
            try
            {
                var employee = new Employee
                {
                    UserId = employeeDto.UserId,
                    FirstName = employeeDto.FirstName,
                    LastName = employeeDto.LastName,
                    Email = employeeDto.Email,
                    PhoneNumber = employeeDto.PhoneNumber,
                    Department = employeeDto.Department,
                    JobTitle = employeeDto.JobTitle,
                    HireDate = employeeDto.HireDate,
                    IsActive = true
                };

                await _employeeRepository.AddAsync(employee);
                await _employeeRepository.SaveChangesAsync();

                return CreatedAtAction(nameof(GetEmployees), new { id = employee.Id }, 
                    new { message = "Employee created successfully", data = employee });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error creating employee", error = ex.Message });
            }
        }

        [HttpPut("{id}")]
        [Authorize(Policy = "edit_employee")]
        public async Task<IActionResult> UpdateEmployee(int id, [FromBody] UpdateEmployeeDto employeeDto)
        {
            try
            {
                var employee = await _employeeRepository.GetByIdAsync(id);
                if (employee == null)
                {
                    return NotFound(new { message = "Employee not found" });
                }

                employee.FirstName = employeeDto.FirstName;
                employee.LastName = employeeDto.LastName;
                employee.Email = employeeDto.Email;
                employee.PhoneNumber = employeeDto.PhoneNumber;
                employee.Department = employeeDto.Department;
                employee.JobTitle = employeeDto.JobTitle;
                employee.IsActive = employeeDto.IsActive;

                await _employeeRepository.UpdateAsync(employee);
                await _employeeRepository.SaveChangesAsync();

                return Ok(new { message = "Employee updated successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error updating employee", error = ex.Message });
            }
        }

        [HttpDelete("{id}")]
        [Authorize(Policy = "edit_employee")]
        public async Task<IActionResult> DeleteEmployee(int id)
        {
            try
            {
                var success = await _employeeRepository.DeleteAsync(id);
                if (!success)
                {
                    return NotFound(new { message = "Employee not found" });
                }

                await _employeeRepository.SaveChangesAsync();
                return Ok(new { message = "Employee deleted successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error deleting employee", error = ex.Message });
            }
        }

        [HttpGet("my-info")]
        public async Task<IActionResult> GetMyEmployeeInfo()
        {
            try
            {
                var userId = int.Parse(User.FindFirst(ClaimTypes.NameIdentifier)?.Value ?? "0");
                
                var employee = await _employeeRepository.GetByUserIdAsync(userId);

                if (employee == null)
                {
                    return NotFound(new { message = "Employee record not found" });
                }

                var permissions = User.Claims.Where(c => c.Type == "permission").Select(c => c.Value).ToList();

                return Ok(new { 
                    message = "Employee info retrieved successfully", 
                    data = new {
                        employee.Id,
                        employee.FirstName,
                        employee.LastName,
                        employee.Email,
                        employee.PhoneNumber,
                        employee.Department,
                        employee.JobTitle,
                        employee.HireDate,
                        employee.IsActive,
                        Username = employee.User?.Username,
                        Salary = employee.Salary?.BaseSalary,
                        Permissions = permissions
                    }
                });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving employee info", error = ex.Message });
            }
        }
    }
}
