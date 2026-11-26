using System;
using System.Collections.Generic;

namespace ЧитайГород.Models;

public partial class StatusOrder
{
    public string Name { get; set; } = null!;

    public int Id { get; set; }

    public virtual ICollection<Order> Orders { get; set; } = new List<Order>();
}
