using System;
using System.Collections.Generic;

namespace ЧитайГород.Models;

public partial class Point
{
    public string PostalCode { get; set; } = null!;

    public int IdStreet { get; set; }

    public string? HouseNumber { get; set; }

    public int Id { get; set; }

    public virtual Street IdStreetNavigation { get; set; } = null!;

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
