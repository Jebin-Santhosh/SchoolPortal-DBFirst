using System.ComponentModel.DataAnnotations;
using SchoolPortal.Api.Dtos;

namespace SchoolPortal.Tests;

public class DtoValidationTests
{
    private static List<ValidationResult> Validate(object o)
    {
        var res = new List<ValidationResult>();
        Validator.TryValidateObject(o, new ValidationContext(o), res, validateAllProperties: true);
        return res;
    }

    [Fact]
    public void MarkRequest_Remarks_Over200Characters_FailsValidation()
    {
        var r = new MarkRequest { StudentId = 1, SubjectId = 1, Score = 50, Remarks = new string('x', 201) };

        var res = Validate(r);

        Assert.Contains(res, v => v.MemberNames.Contains(nameof(MarkRequest.Remarks)));
    }

    [Fact]
    public void MarkRequest_WithoutRemarks_PassesValidation()
    {
        var r = new MarkRequest { StudentId = 1, SubjectId = 1, Score = 50 };

        Assert.Empty(Validate(r));
    }
}