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
    /// Логика взаимодействия для WindowEditZakaz.xaml
    /// </summary>
    public partial class WindowEditZakaz : Window
    {
        Up02Context db = new Up02Context(); // подключение контекста бд
        private User _polzovat; // Пользователь
        private Order _order; // Заказ
        public WindowEditZakaz(User polzovat, int orderId)
        {
            InitializeComponent();
            _polzovat = polzovat;

            // Загружаем справочники в выпадающие списки
            cmb_status.ItemsSource = db.StatusOrders.ToList();
            cmb_tovar.ItemsSource = db.Tovars.ToList();

            // Формирование ФИО
            var usersList = new List<object>();
            foreach (var u in db.Users.ToList())
            {
                usersList.Add(new { Id = u.Id, FullName = $"{u.Surname} {u.Name} {u.Patronymic}" });
            }
            cmb_user.ItemsSource = usersList;

            // Адрес пункта выдачи
            var points = db.Points.Include(p => p.IdStreetNavigation).ThenInclude(s => s.IdCityNavigation).ToList();

            var pointsList = new List<object>();
            foreach (var p in points)
            {
                string addr = $"{p.PostalCode}, г. {p.IdStreetNavigation.IdCityNavigation.Name}, ул. {p.IdStreetNavigation.Name}, д. {p.HouseNumber}";
                pointsList.Add(new { Id = p.Id, FullAddress = addr });
            }
            cmb_point.ItemsSource = pointsList;

            // Находим заказ в БД
            _order = db.Orders.Include(o => o.OrderItems).FirstOrDefault(o => o.Id == orderId);
            if (_order != null)
            {
                txt_id.Text = _order.Id.ToString();
                txt_code.Text = _order.Code.ToString();
                cmb_status.SelectedValue = _order.IdStatusOrder;
                cmb_user.SelectedValue = _order.IdUser;
                cmb_point.SelectedValue = _order.IdPoint;
                dp_order_date.SelectedDate = _order.OrderDate.ToDateTime(TimeOnly.MinValue);
                dp_delivery_date.SelectedDate = _order.DeliveryDate.ToDateTime(TimeOnly.MinValue);

                var firstItem = _order.OrderItems.FirstOrDefault();
                if (firstItem != null)
                {
                    cmb_tovar.SelectedValue = firstItem.IdTovar;
                    txt_qty.Text = firstItem.Quantity.ToString();
                }
            }
        }

        private void Button_Click(object sender, RoutedEventArgs e) // Кнопка "Назад"
        {
            WindowZakaz zakaz = new WindowZakaz(_polzovat);
            zakaz.Show();
            this.Close();
        }

        private void Button_Click_1(object sender, RoutedEventArgs e) // Кнопка редактирования заказа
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
                _order.Code = code;
                _order.IdStatusOrder = (int)cmb_status.SelectedValue;
                _order.IdUser = (int)cmb_user.SelectedValue;
                _order.IdPoint = (int)cmb_point.SelectedValue;
                _order.OrderDate = DateOnly.FromDateTime(dp_order_date.SelectedDate.Value);
                _order.DeliveryDate = DateOnly.FromDateTime(dp_delivery_date.SelectedDate.Value);

                // Обновляем товар в заказе
                var oldItems = db.OrderItems.Where(oi => oi.IdOrder == _order.Id).ToList();
                db.OrderItems.RemoveRange(oldItems);
                db.SaveChanges();

                OrderItem newItem = new OrderItem
                {
                    IdOrder = _order.Id,
                    IdTovar = (int)cmb_tovar.SelectedValue,
                    Quantity = quantity
                };
                db.OrderItems.Add(newItem);
                db.SaveChanges();

                MessageBox.Show("Заказ успешно отредактирован!");

            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при редактировании заказа {ex}");
            }

        }
    }
}
