using HRManagementSys.Dtos;
using HRManagementSys.Interfaces;
using HRManagementSys.Models;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace HRManagementSys.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RoleController : ControllerBase
    {
        private readonly IRoleRepository _roleRepository;
        private readonly IPermissionRepository _permissionRepository;

        public RoleController(IRoleRepository roleRepository, IPermissionRepository permissionRepository)
        {
            _roleRepository = roleRepository;
            _permissionRepository = permissionRepository;
        }

        [HttpGet]
        [Authorize(Policy = "manage_roles")]
        public async Task<IActionResult> GetRoles()
        {
            try
            {
                var roles = await _roleRepository.GetRolesWithPermissionsAsync();
                var roleDtos = roles.Select(r => new
                {
                    r.Id,
                    r.Name,
                    r.Description,
                    Permissions = r.RolePermissions.Select(rp => new
                    {
                        rp.Permission.Id,
                        rp.Permission.Name,
                        rp.Permission.Description
                    }).ToList()
                });

                return Ok(new { message = "Roles retrieved successfully", data = roleDtos });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving roles", error = ex.Message });
            }
        }

        [HttpGet("permissions")]
        [Authorize(Policy = "manage_roles")]
        public async Task<IActionResult> GetPermissions()
        {
            try
            {
                var permissions = await _permissionRepository.GetAllAsync();
                return Ok(new { message = "Permissions retrieved successfully", data = permissions });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error retrieving permissions", error = ex.Message });
            }
        }

        [HttpPost("{roleId}/permissions/{permissionId}")]
        [Authorize(Policy = "manage_roles")]
        public async Task<IActionResult> AddPermissionToRole(int roleId, int permissionId)
        {
            try
            {
                var role = await _roleRepository.GetWithPermissionsAsync(roleId);
                if (role == null)
                {
                    return NotFound(new { message = "Role not found" });
                }

                var permission = await _permissionRepository.GetByIdAsync(permissionId);
                if (permission == null)
                {
                    return NotFound(new { message = "Permission not found" });
                }

                
                if (role.RolePermissions.Any(rp => rp.PermissionId == permissionId))
                {
                    return BadRequest(new { message = "Role already has this permission" });
                }

                role.RolePermissions.Add(new RolePermission
                {
                    RoleId = roleId,
                    PermissionId = permissionId
                });

                await _roleRepository.SaveChangesAsync();
                return Ok(new { message = "Permission added to role successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error adding permission to role", error = ex.Message });
            }
        }

        [HttpDelete("{roleId}/permissions/{permissionId}")]
        [Authorize(Policy = "manage_roles")]
        public async Task<IActionResult> RemovePermissionFromRole(int roleId, int permissionId)
        {
            try
            {
                var role = await _roleRepository.GetWithPermissionsAsync(roleId);
                if (role == null)
                {
                    return NotFound(new { message = "Role not found" });
                }

                var rolePermission = role.RolePermissions.FirstOrDefault(rp => rp.PermissionId == permissionId);
                if (rolePermission == null)
                {
                    return NotFound(new { message = "Role does not have this permission" });
                }

                role.RolePermissions.Remove(rolePermission);
                await _roleRepository.SaveChangesAsync();
                return Ok(new { message = "Permission removed from role successfully" });
            }
            catch (Exception ex)
            {
                return StatusCode(500, new { message = "Error removing permission from role", error = ex.Message });
            }
        }
    }
}
