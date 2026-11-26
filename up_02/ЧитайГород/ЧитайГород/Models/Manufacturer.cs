using System;
using System.Collections.Generic;

namespace ЧитайГород.Models;

public partial class Manufacturer
{
    public string Name { get; set; } = null!;

    public int Id { get; set; }

    public virtual ICollection<Tovar> Tovars { get; set; } = new List<Tovar>();
}
