using System;
using System.Collections.Generic;

namespace ЧитайГород.Models;

public partial class Street
{
    public string Name { get; set; } = null!;

    public int IdCity { get; set; }

    public int Id { get; set; }

    public virtual City IdCityNavigation { get; set; } = null!;

    public virtual ICollection<Point> Points { get; set; } = new List<Point>();
}
