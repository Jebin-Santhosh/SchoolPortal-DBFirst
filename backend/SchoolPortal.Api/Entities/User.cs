using System;
using System.Collections.Generic;

namespace SchoolPortal.Api.Entities;

public partial class User
{
    public int UserId { get; set; }

    public string FullName { get; set; } = null!;

    public DateOnly DateOfBirth { get; set; }

    public string Designation { get; set; } = null!;

    public string Email { get; set; } = null!;

    public string PasswordHash { get; set; } = null!;

    public string Status { get; set; } = null!;

    public DateTime CreatedAt { get; set; }

    public int? ReviewedBy { get; set; }

    public DateTime? ReviewedAt { get; set; }

    public virtual ICollection<User> InverseReviewedByNavigation { get; set; } = new List<User>();

    public virtual ICollection<Mark> MarkEnteredByNavigations { get; set; } = new List<Mark>();

    public virtual ICollection<Mark> MarkStudents { get; set; } = new List<Mark>();

    public virtual ICollection<RefreshToken> RefreshTokens { get; set; } = new List<RefreshToken>();

    public virtual User? ReviewedByNavigation { get; set; }
}
