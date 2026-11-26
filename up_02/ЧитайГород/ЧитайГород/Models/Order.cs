using System;
using System.Collections.Generic;

namespace ЧитайГород.Models;

public partial class Order
{
    public DateOnly OrderDate { get; set; }

    public DateOnly DeliveryDate { get; set; }

    public int IdPoint { get; set; }

    public int IdUser { get; set; }

    public int Code { get; set; }

    public int IdStatusOrder { get; set; }

    public int Id { get; set; }

    public virtual Point IdPointNavigation { get; set; } = null!;

    public virtual StatusOrder IdStatusOrderNavigation { get; set; } = null!;

    public virtual User IdUserNavigation { get; set; } = null!;

    public virtual ICollection<OrderItem> OrderItems { get; set; } = new List<OrderItem>();
}
