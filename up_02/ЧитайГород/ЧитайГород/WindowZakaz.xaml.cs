using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Controls.Primitives;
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
    /// Логика взаимодействия для WindowZakaz.xaml
    /// </summary>
    public partial class WindowZakaz : Window
    {
        Up02Context db = new Up02Context(); // Подключение контекста бд
        private User _polzovat;
        public WindowZakaz(User polzovat)
        {
            InitializeComponent();
            _polzovat = polzovat;
            if (_polzovat.IdRole != 1) // Проверка на пользователя (отключение возможностей менеджера)
            {
                btn_add_order.Visibility = Visibility.Collapsed;
                btn_del_order.Visibility = Visibility.Collapsed;
            }
            LoadOrders();
        }

        private void LoadOrders() // Метод для отображения заказов
        {
            try
            {
                var orders = db.Orders
                    .Include(o => o.IdStatusOrderNavigation)
                    .Include(o => o.IdPointNavigation)
                    .ThenInclude(p => p.IdStreetNavigation)
                    .ThenInclude(s => s.IdCityNavigation)
                    .Include(o => o.OrderItems)
                    .ThenInclude(oi => oi.IdTovarNavigation).ToList();

                var list = new List<object>();

                foreach (var ord in orders)
                {
                    // Собираем артикулы и количество товаров
                    string sostav = "";
                    foreach (var item in ord.OrderItems)
                    {
                        sostav += $"{item.IdTovarNavigation.Article} ({item.Quantity} шт.), ";
                    }

                    // Собираем адрес пункта выдачи
                    var p = ord.IdPointNavigation;
                    string address = $"{p.PostalCode}, г. {p.IdStreetNavigation.IdCityNavigation.Name}, ул. {p.IdStreetNavigation.Name}, д. {p.HouseNumber}";

                    // Добавляем карточку в список
                    list.Add(new
                    {
                        id = ord.Id,
                        orderArticle = sostav,
                        statusName = ord.IdStatusOrderNavigation.Name,
                        pointAddress = address,
                        orderDate = ord.OrderDate.ToString("dd.MM.yyyy"),
                        deliveryDate = ord.DeliveryDate.ToString("dd.MM.yyyy")
                    });
                }

                OrdersListView.ItemsSource = list;
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при формировании заказов: {ex}");
            }
        }

        private void Button_Click(object sender, RoutedEventArgs e) // Кнопка назад
        {
            if (_polzovat.IdRole == 1)
            {
                WindowAdmin admin = new WindowAdmin(_polzovat);
                admin.Show();
            }
            else
            {
                WindowManager manager = new WindowManager(_polzovat);
                manager.Show();
            }
            this.Close();
        }

        private void Button_Click_1(object sender, RoutedEventArgs e)
        {
            WindowAddZakaz addZakaz = new WindowAddZakaz(_polzovat);
            addZakaz.Show();
            this.Close();
        }

        private void OrdersListView_MouseDoubleClick(object sender, MouseButtonEventArgs e) // Редактирования заказа
        {
            if (_polzovat.IdRole != 1) return; // Редактирование только для администратора

            dynamic selected = OrdersListView.SelectedItem;
            if (selected != null)
            {
                WindowEditZakaz editOrder = new WindowEditZakaz(_polzovat, selected.id); // Переход в окно редактирования заказа
                editOrder.Show();
                this.Close();
            }
        }

        private void Button_Click_2(object sender, RoutedEventArgs e) // Кнопка удаления заказа
        {
            dynamic selected = OrdersListView.SelectedItem;
            if (selected == null)
            {
                MessageBox.Show("Выберите заказ для удаления");
                return;
            }

            int orderId = selected.id;

            var order = db.Orders.Include(o => o.OrderItems).FirstOrDefault(o => o.Id == orderId);
            if (order != null)
            {
                db.OrderItems.RemoveRange(order.OrderItems); // Удаляем товары из состава заказа
                db.Orders.Remove(order); // Удаляем сам заказ
                db.SaveChanges();

                MessageBox.Show("Заказ удален");
                LoadOrders(); // Обновляем список заказов на экране
            }
        }
    }
}
