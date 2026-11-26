using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Shapes;
using ЧитайГород.Models;

namespace ЧитайГород
{
    /// <summary>
    /// Логика взаимодействия для WindowAddZakaz.xaml
    /// </summary>
    public partial class WindowAddZakaz : Window
    {
        Up02Context db = new Up02Context();
        private User _polzovat;
        public WindowAddZakaz(User polzovat)
        {
            InitializeComponent();
            _polzovat = polzovat;

            // Загружаем справочники в выпадающие списки
            cmb_status.ItemsSource = db.StatusOrders.ToList();
            cmb_tovar.ItemsSource = db.Tovars.ToList();

            // Формируем список клиентов с полным ФИО
            var usersList = new List<object>();
            foreach (var u in db.Users.ToList())
            {
                usersList.Add(new { Id = u.Id, FullName = $"{u.Surname} {u.Name} {u.Patronymic}" });
            }
            cmb_user.ItemsSource = usersList;

            // Формируем список пунктов выдачи с полным адресом
            var points = db.Points.Include(p => p.IdStreetNavigation).ThenInclude(s => s.IdCityNavigation).ToList();

            var pointsList = new List<object>();
            foreach (var p in points)
            {
                string addr = $"{p.PostalCode}, г. {p.IdStreetNavigation.IdCityNavigation.Name}, ул. {p.IdStreetNavigation.Name}, д. {p.HouseNumber}";
                pointsList.Add(new { Id = p.Id, FullAddress = addr });
            }
            cmb_point.ItemsSource = pointsList;

            int nextCode = db.Orders.Any() ? db.Orders.Max(o => o.Code) + 1 : 901;
            txt_code.Text = nextCode.ToString();
            // Формирование даты доставки и даты заказа
            dp_order_date.SelectedDate = DateTime.Today;
            dp_delivery_date.SelectedDate = DateTime.Today.AddDays(3);
        }

        private void Button_Click(object sender, RoutedEventArgs e)
        {
            WindowZakaz zakaz = new WindowZakaz(_polzovat);
            zakaz.Show();
            this.Close();
        }

        private void Button_Click_1(object sender, RoutedEventArgs e) // Кнопка добавления заказа
        {
            int code = int.Parse(txt_code.Text);
            if (txt_code.Text == "")
            {
                MessageBox.Show("Введите код получения");
                return;
            }
            if (code < 0)
            {
                MessageBox.Show("Введите код получения повторно");
                return;
            }

            if (cmb_status.SelectedValue == null)
            {
                MessageBox.Show("Выберите статус заказа");
                return;
            }

            if (cmb_user.SelectedValue == null)
            {
                MessageBox.Show("Выберите пользователя");
                return;
            }

            if (dp_order_date.SelectedDate == null)
            {
                MessageBox.Show("Введите дату заказа");
                return;
            }

            if (dp_delivery_date.SelectedDate == null)
            {
                MessageBox.Show("Введите дату доставки");
                return;
            }

            if (cmb_point.SelectedValue == null)
            {
                MessageBox.Show("Выберите адрес пункта выдачи");
                return;
            }

            if (cmb_tovar.SelectedValue == null)
            {
                MessageBox.Show("Выберите товар");
                return;
            }

            if (!int.TryParse(txt_qty.Text, out int quantity) || quantity <= 0)
            {
                MessageBox.Show("Количество должно быть больше 0");
                return;
            }

            try
            {
                int newId = db.Orders.Any() ? db.Orders.Max(o => o.Id) + 1 : 1;
                // Создаем заказ в таблице
                Order newOrder = new Order
                {
                    Id = newId,
                    Code = code,
                    IdStatusOrder = (int)cmb_status.SelectedValue,
                    IdUser = (int)cmb_user.SelectedValue,
                    IdPoint = (int)cmb_point.SelectedValue,
                    OrderDate = DateOnly.FromDateTime(dp_order_date.SelectedDate.Value),
                    DeliveryDate = DateOnly.FromDateTime(dp_delivery_date.SelectedDate.Value)
                };

                db.Orders.Add(newOrder);
                db.SaveChanges();

                // Добавляем выбранный товар в таблицу order_item
                OrderItem item = new OrderItem
                {
                    IdOrder = newId,
                    IdTovar = (int)cmb_tovar.SelectedValue,
                    Quantity = quantity
                };

                db.OrderItems.Add(item);
                db.SaveChanges();

                MessageBox.Show("Заказ успешно добавлен!");

                WindowZakaz zakazWin = new WindowZakaz(_polzovat);
                zakazWin.Show();
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при добавлении заказа: {ex}");
            }
        }
    }
}
