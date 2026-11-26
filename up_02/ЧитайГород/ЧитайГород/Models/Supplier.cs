using System;
using System.Collections.Generic;

namespace ЧитайГород.Models;

public partial class Supplier
{
    public string Name { get; set; } = null!;

    public int Id { get; set; }

    public virtual ICollection<Tovar> IdTovars { get; set; } = new List<Tovar>();
}
