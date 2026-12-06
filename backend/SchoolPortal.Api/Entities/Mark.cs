using System;
using System.Collections.Generic;

namespace SchoolPortal.Api.Entities;

public partial class Mark
{
    public int MarkId { get; set; }

    public int StudentId { get; set; }

    public int SubjectId { get; set; }

    public int Score { get; set; }

    public int EnteredBy { get; set; }

    public DateTime UpdatedAt { get; set; }

    public string? Remarks { get; set; }

    public virtual User EnteredByNavigation { get; set; } = null!;

    public virtual User Student { get; set; } = null!;

    public virtual Subject Subject { get; set; } = null!;
}
