using System.ComponentModel.DataAnnotations;
using Microsoft.EntityFrameworkCore;

namespace JobTrack.Api.Data;

// Episode 8: the jobs page sorts by AppliedOn,
// and filters by Status (= first, then the sort column)
[Index(nameof(AppliedOn))]
[Index(nameof(Status), nameof(AppliedOn))]
public class JobApplication
{
    public int Id { get; set; }

    [Required, MaxLength(100)]
    public required string Company { get; set; }

    [Required, MaxLength(100)]
    public required string Role { get; set; }

    [MaxLength(20)]
    [AllowedValues("Applied", "Interview", "Offer", "Rejected",
        ErrorMessage = "Use Applied, Interview, Offer or Rejected.")]
    public required string Status { get; set; }

    public DateOnly? AppliedOn { get; set; }
}
