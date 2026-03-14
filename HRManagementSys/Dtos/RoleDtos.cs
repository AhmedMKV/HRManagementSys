namespace HRManagementSys.Dtos
{
    public class CreateRoleDto
    {
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
        public List<int>? PermissionIds { get; set; }
    }

    public class UpdateRoleDto
    {
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
    }

    public class UpdateRolePermissionsDto
    {
        public List<int> PermissionIds { get; set; } = new List<int>();
    }
}
