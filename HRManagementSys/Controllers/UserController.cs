using HRManagementSys.Dtos;
using HRManagementSys.Interfaces;
using HRManagementSys.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace HRManagementSys.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class UserController : ControllerBase
    {
        private readonly IUserRepository _userRepository;
        private readonly IRoleRepository _roleRepository;

        public UserController(IUserRepository userRepository, IRoleRepository roleRepository)
        {
            _userRepository = userRepository;
            _roleRepository = roleRepository;
        }

        [HttpGet]
        [Authorize(Policy = "manage_users")]
        public async Task<IActionResult> GetUsers()
        {
            try
            {
                var users = await _userRepository.GetActiveUsersAsync();
                var userDtos = users.Select(u => new
                {
                    u.Id,
                    u.Username,
                    u.Email,
                    u.FirstName,
                    u.LastName,
                    u.IsActive,
                    Roles = u.UserRoles.Select(ur => new
                    {
                        ur.Role.Id,
                        ur.Role.Name,
                        ur.Role.Description
                    }).ToList()
                });

                return Ok(new { message = "Users retrieved successfully", data = userDtos });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving users", error = ex.Message });
            }
        }

        [HttpGet("{id}")]
        [Authorize(Policy = "manage_users")]
        public async Task<IActionResult> GetUser(int id)
        {
            try
            {
                var user = await _userRepository.GetByIdAsync(id);
                if (user == null)
                {
                    return NotFound(new { message = "User not found" });
                }

                var userDto = new
                {
                    user.Id,
                    user.Username,
                    user.Email,
                    user.FirstName,
                    user.LastName,
                    user.IsActive,
                    Roles = user.UserRoles.Select(ur => new
                    {
                        ur.Role.Id,
                        ur.Role.Name,
                        ur.Role.Description,
                        Permissions = ur.Role.RolePermissions.Select(rp => new
                        {
                            rp.Permission.Id,
                            rp.Permission.Name,
                            rp.Permission.Description
                        }).ToList()
                    }).ToList()
                };

                return Ok(new { message = "User retrieved successfully", data = userDto });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving user", error = ex.Message });
            }
        }

        [HttpPost]
        [Authorize(Policy = "manage_users")]
        public async Task<IActionResult> CreateUser([FromBody] CreateUserDto userDto)
        {
            try
            {
                if (await _userRepository.UsernameExistsAsync(userDto.Username))
                {
                    return BadRequest(new { message = "Username already exists" });
                }

                if (await _userRepository.EmailExistsAsync(userDto.Email))
                {
                    return BadRequest(new { message = "Email already exists" });
                }

                var user = new User
                {
                    Username = userDto.Username,
                    Email = userDto.Email,
                    PasswordHash = userDto.PasswordHash, 
                    FirstName = userDto.FirstName,
                    LastName = userDto.LastName,
                    IsActive = true
                };

                await _userRepository.AddAsync(user);
                await _userRepository.SaveChangesAsync();

                if (userDto.RoleIds != null && userDto.RoleIds.Any())
                {
                    foreach (var roleId in userDto.RoleIds)
                    {
                        var role = await _roleRepository.GetByIdAsync(roleId);
                        if (role != null)
                        {
                            user.UserRoles.Add(new UserRole
                            {
                                UserId = user.Id,
                                RoleId = roleId
                            });
                        }
                    }
                    await _userRepository.SaveChangesAsync();
                }

                return CreatedAtAction(nameof(GetUser), new { id = user.Id }, 
                    new { message = "User created successfully", data = new { user.Id, user.Username, user.Email } });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error creating user", error = ex.Message });
            }
        }

        [HttpPut("{id}")]
        [Authorize(Policy = "manage_users")]
        public async Task<IActionResult> UpdateUser(int id, [FromBody] UpdateUserDto userDto)
        {
            try
            {
                var user = await _userRepository.GetByIdAsync(id);
                if (user == null)
                {
                    return NotFound(new { message = "User not found" });
                }

                if (userDto.Username != user.Username && await _userRepository.UsernameExistsAsync(userDto.Username))
                {
                    return BadRequest(new { message = "Username already exists" });
                }

                if (userDto.Email != user.Email && await _userRepository.EmailExistsAsync(userDto.Email))
                {
                    return BadRequest(new { message = "Email already exists" });
                }

                user.Username = userDto.Username;
                user.Email = userDto.Email;
                user.FirstName = userDto.FirstName;
                user.LastName = userDto.LastName;
                user.IsActive = userDto.IsActive;

                if (!string.IsNullOrEmpty(userDto.PasswordHash))
                {
                    user.PasswordHash = userDto.PasswordHash; 
                }

                await _userRepository.UpdateAsync(user);
                await _userRepository.SaveChangesAsync();

                return Ok(new { message = "User updated successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error updating user", error = ex.Message });
            }
        }

        [HttpDelete("{id}")]
        [Authorize(Policy = "manage_users")]
        public async Task<IActionResult> DeleteUser(int id)
        {
            try
            {
                var success = await _userRepository.DeleteAsync(id);
                if (!success)
                {
                    return NotFound(new { message = "User not found" });
                }

                await _userRepository.SaveChangesAsync();
                return Ok(new { message = "User deleted successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error deleting user", error = ex.Message });
            }
        }
    }
}
