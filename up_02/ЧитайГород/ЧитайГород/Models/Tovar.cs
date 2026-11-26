using System;
using System.Collections.Generic;

namespace ЧитайГород.Models;

public partial class Tovar
{
    public string Article { get; set; } = null!;

    public string Name { get; set; } = null!;

    public int IdUnit { get; set; }

    public decimal Price { get; set; }

    public int IdManufacturer { get; set; }

    public int IdCategory { get; set; }

    public int Discount { get; set; }

    public int QuantityInStock { get; set; }

    public string? Description { get; set; }

    public string Image { get; set; } = null!;

    public int Id { get; set; }

    public virtual Category IdCategoryNavigation { get; set; } = null!;

    public virtual Manufacturer IdManufacturerNavigation { get; set; } = null!;

    public virtual Unit IdUnitNavigation { get; set; } = null!;

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();

    public virtual ICollection<Supplier> IdSuppliers { get; set; } = new List<Supplier>();
}
