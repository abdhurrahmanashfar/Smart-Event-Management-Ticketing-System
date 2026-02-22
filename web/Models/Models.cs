using System.ComponentModel.DataAnnotations;
using Microsoft.EntityFrameworkCore;

namespace SEMTS.Models
{
    public class Category
    {
        public int CategoryID { get; set; }
        [Required, StringLength(50)]
        public string Name { get; set; }
        [StringLength(255)]
        public string Description { get; set; }
    }

    public class Venue
    {
        public int VenueID { get; set; }
        [Required, StringLength(100)]
        public string Name { get; set; }
        [Required, StringLength(255)]
        public string Address { get; set; }
        [Range(1, int.MaxValue)]
        public int Capacity { get; set; }
    }

    public class Event
    {
        public int EventID { get; set; }
        [Required]
        public int CategoryID { get; set; }
        [Required]
        public int VenueID { get; set; }
        [Required, StringLength(100)]
        public string Title { get; set; }
        public string Description { get; set; }
        [Required]
        public DateTime EventDate { get; set; }
        [Required, Range(0, 10000)]
        public decimal BasePrice { get; set; }
        [StringLength(20)]
        public string Status { get; set; } = "Available";

        // Navigation properties
        public Category Category { get; set; }
        public Venue Venue { get; set; }
    }

    public class Member
    {
        public int MemberID { get; set; }
        [Required, StringLength(50)]
        public string FirstName { get; set; }
        [Required, StringLength(50)]
        public string LastName { get; set; }
        [Required, EmailAddress]
        public string Email { get; set; }
        [Required]
        public string Password { get; set; } // Note: Use hashing in production
        public string Phone { get; set; }
        public DateTime JoinDate { get; set; } = DateTime.Now;
    }

    public class Booking
    {
        public int BookingID { get; set; }
        public int MemberID { get; set; }
        public DateTime BookingDate { get; set; } = DateTime.Now;
        public decimal TotalAmount { get; set; }
    }

    public class BookingLine
    {
        public int LineID { get; set; }
        public int BookingID { get; set; }
        public int EventID { get; set; }
        public int SeatTypeID { get; set; }
        [Range(1, 10)]
        public int Quantity { get; set; }
        public decimal LineTotal { get; set; }

        // Navigation properties
        public Event Event { get; set; }
    }

    public class SeatType
    {
        public int SeatTypeID { get; set; }
        public string Name { get; set; }
        public decimal Multiplier { get; set; }
    }

    public class Review
    {
        public int ReviewID { get; set; }
        public int MemberID { get; set; }
        public int EventID { get; set; }
        [Range(1, 5)]
        public int Rating { get; set; }
        public string Comment { get; set; }
        public DateTime ReviewDate { get; set; } = DateTime.Now;

        // Navigation properties
        public Member Member { get; set; }
        public Event Event { get; set; }
    }

    public class Inquiry
    {
        public int InquiryID { get; set; }
        [Required, StringLength(100)]
        public string GuestName { get; set; }
        [Required, EmailAddress]
        public string GuestEmail { get; set; }
        [Required, StringLength(100)]
        public string Subject { get; set; }
        [Required]
        public string Message { get; set; }
        public DateTime InquiryDate { get; set; } = DateTime.Now;
    }

    public class SemtsDbContext : Microsoft.EntityFrameworkCore.DbContext
    {
        public SemtsDbContext(Microsoft.EntityFrameworkCore.DbContextOptions<SemtsDbContext> options) : base(options) { }

        public DbSet<Category> Categories { get; set; }
        public DbSet<Venue> Venues { get; set; }
        public DbSet<Event> Events { get; set; }
        public DbSet<Member> Members { get; set; }
        public DbSet<Booking> Bookings { get; set; }
        public DbSet<BookingLine> BookingLines { get; set; }
        public DbSet<SeatType> SeatTypes { get; set; }
        public DbSet<Review> Reviews { get; set; }
        public DbSet<Inquiry> Inquiries { get; set; }
        public DbSet<MemberPreference> MemberPreferences { get; set; }

        protected override void OnModelCreating(Microsoft.EntityFrameworkCore.ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<BookingLine>().ToTable("Booking_Lines").HasKey(bl => bl.LineID);
            modelBuilder.Entity<SeatType>().ToTable("Seat_Types");
            modelBuilder.Entity<MemberPreference>().ToTable("Member_Preferences").HasKey(mp => mp.PreferenceID);
        }
    }

    public class MemberPreference
    {
        public int PreferenceID { get; set; }
        public int MemberID { get; set; }
        public int CategoryID { get; set; }
    }
}
