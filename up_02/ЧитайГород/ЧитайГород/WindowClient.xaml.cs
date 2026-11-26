using Microsoft.EntityFrameworkCore;
using System;
using System.Collections.Generic;
using System.Linq;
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
    /// Логика взаимодействия для WindowClient.xaml
    /// </summary>
    public partial class WindowClient : Window
    {
        Up02Context db = new Up02Context(); // Подключение контекста бд
        private User _polzovat; // Данные пользователя вошедший в систему
        public WindowClient(User polzovat)
        {
            InitializeComponent();
            _polzovat = polzovat; // Сохранение переданного пользователя

            string surname = _polzovat.Surname; // Вывод фамилии
            string name = _polzovat.Name; // Вывод имя
            string patronym = _polzovat.Patronymic; // Вывод отчество

            string fio = $"{surname} {name} {patronym}"; // Объединение в фио
            fio_polzovat.Content = fio;

            LoadData(); // Отображения списка товаров
        }

        private void LoadData()
        {
            try
            {
                // Загрузка всех товаров (записей)
                var tovarAll = db.Tovars
                    .Include(t => t.IdCategoryNavigation)
                    .Include(t => t.IdManufacturerNavigation)
                    .Include(t => t.IdUnitNavigation)
                    .Include(t => t.IdSuppliers).ToList();

                // Итоговой список товаров
                var result_view = new List<object>();

                // Перебор товаров
                foreach (var prod in tovarAll)
                {
                    // Итоговая цена со скидкой
                    decimal itog_price = Math.Round(prod.Price * (100 - prod.Discount) / 100m, 2);

                    // Формирование цвета фона карточки
                    Brush backColor = Brushes.White;
                    if (prod.QuantityInStock == 0)
                    {
                        backColor = Brushes.Gray;
                    }
                    else if (prod.Discount > 25) // Скидка
                    {
                        backColor = (SolidColorBrush)new BrushConverter().ConvertFrom("#23E1EF");
                    }

                    // Формирование картинки и заглушки
                    string img = "pack://application:,,,/Images/picture.png";
                    if (!string.IsNullOrWhiteSpace(prod.Image))
                    {
                        string localPath = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", prod.Image.Trim());
                        if (System.IO.File.Exists(localPath))
                        {
                            img = localPath;
                        }
                        else
                        {
                            img = "pack://application:,,,/Images/" + prod.Image.Trim();
                        }
                    }
                    // Добавление информации в список
                    result_view.Add(new
                    {
                        id = prod.Id,
                        categories = prod.IdCategoryNavigation?.Name,
                        name = prod.Name,
                        description = prod.Description ?? "Нет описания",
                        manafacturer = prod.IdManufacturerNavigation?.Name,
                        supplier = string.Join(", ", prod.IdSuppliers.Select(s => s.Name)),
                        base_price = prod.Price,
                        itog_price = itog_price,
                        Скидки = prod.Discount > 0 ? Visibility.Visible : Visibility.Collapsed,
                        unit = prod.IdUnitNavigation?.Name,
                        quantity = prod.QuantityInStock,
                        discount = prod.Discount,
                        back_Color = backColor,
                        displayImage = img
                    });
                }
                // Передача информации о товаре в List
                MyListView.ItemsSource = result_view;
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки товаров в список: {ex}");
            }
        }

        private void Button_Click(object sender, RoutedEventArgs e) // Кнопка "Назад"
        {
            MainWindow main = new MainWindow();
            main.Show();
            this.Close();
        }
    }
}
