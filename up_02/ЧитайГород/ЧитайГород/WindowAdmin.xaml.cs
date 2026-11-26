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
    /// Логика взаимодействия для WindowAdmin.xaml
    /// </summary>
    public partial class WindowAdmin : Window
    {
        Up02Context db = new Up02Context(); // Подключение контекста базы данных
        private User _polzovat; // Данные пользователя вошедший в систему
        public WindowAdmin(User polzovat)
        {
            InitializeComponent();
            _polzovat = polzovat; // Сохранение переданного пользователя

            string surname = _polzovat.Surname;
            string name = _polzovat.Name;
            string patronym = _polzovat.Patronymic;

            string fio = $"{surname} {name} {patronym}"; // Объединение в фио
            fio_polzovat.Content = fio;
            LoadData();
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

                // Сортировка цены (с учетом скидки)
                if (sort_price != null)
                {
                    if (sort_price.SelectedIndex == 0) // По возрастанию
                    {
                        tovarAll = tovarAll.OrderBy(x => x.Price * (100 - x.Discount) / 100m).ToList();
                    }
                    else if (sort_price.SelectedIndex == 1) // По убыванию
                    {
                        tovarAll = tovarAll.OrderByDescending(x => x.Price * (100 - x.Discount) / 100m).ToList();
                    }
                }

                // Сортировка количества на складе
                if (sort_quantity != null)
                {
                    if (sort_quantity.SelectedIndex == 0) // По возрастанию
                    {
                        tovarAll = tovarAll.OrderBy(x => x.QuantityInStock).ToList();
                    }
                    else if (sort_quantity.SelectedIndex == 1) // По убыванию 
                    {
                        tovarAll = tovarAll.OrderByDescending(x => x.QuantityInStock).ToList();
                    }
                }

                // Фильтрация процента скидки
                if (filtr_discount != null)
                {
                    if (filtr_discount.SelectedIndex == 0) // Все диапазоны
                    {
                        // Сброс фильтра
                    }
                    else if (filtr_discount.SelectedIndex == 1) // 0 - 12.99%
                    {
                        tovarAll = tovarAll.Where(x => x.Discount >= 0 && x.Discount < 13).ToList();
                    }
                    else if (filtr_discount.SelectedIndex == 2) // 13 - 16,99%
                    {
                        tovarAll = tovarAll.Where(x => x.Discount >= 13 && x.Discount < 17).ToList();
                    }
                    else if (filtr_discount.SelectedIndex == 3) // 17% и более
                    {
                        tovarAll = tovarAll.Where(t => t.Discount >= 17).ToList();
                    }
                }

                // Поиск по всем текстовым полям
                if (poisk_tovar != null && !string.IsNullOrWhiteSpace(poisk_tovar.Text))
                {
                    string search = poisk_tovar.Text.Trim().ToLower(); // Поиск
                    var foundList = new List<Tovar>(); // Сохранение найденных товаров

                    foreach (var t in tovarAll) // Перебор всех товаров
                    {
                        // Получаем значения всех текстовых полей
                        string name = t.Name != null ? t.Name.ToLower() : "";
                        string desc = t.Description != null ? t.Description.ToLower() : "";
                        string article = t.Article != null ? t.Article.ToLower() : "";
                        string category = t.IdCategoryNavigation != null ? t.IdCategoryNavigation.Name.ToLower() : "";
                        string manuf = t.IdManufacturerNavigation != null ? t.IdManufacturerNavigation.Name.ToLower() : "";
                        string unit = t.IdUnitNavigation != null ? t.IdUnitNavigation.Name.ToLower() : "";

                        // Собираем имена всех поставщиков книги
                        string suppliers = "";
                        foreach (var s in t.IdSuppliers)
                        {
                            suppliers += s.Name.ToLower() + " ";
                        }

                        // Если введенный текст встречается хотя бы в одном поле — добавляем товар
                        if (name.Contains(search) || desc.Contains(search) || article.Contains(search) || category.Contains(search) || manuf.Contains(search) || unit.Contains(search) || suppliers.Contains(search))
                        {
                            foundList.Add(t);
                        }
                    }
                    tovarAll = foundList; // Заменяем общий список
                }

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
                            img = localPath; // Берем новое фото из папки рядом с exe
                        }
                        else
                        {
                            img = "pack://application:,,,/Images/" + prod.Image.Trim(); // Берем старое фото из ресурсов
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
        private void sort_price_SelectionChanged(object sender, SelectionChangedEventArgs e) // Метод сортировки товаров по цене
        {
            LoadData();
        }

        private void sort_quantity_SelectionChanged(object sender, SelectionChangedEventArgs e) // Метод сортировки товаров по количеству на складе
        {
            LoadData();
        }

        private void filtr_discount_SelectionChanged(object sender, SelectionChangedEventArgs e) // Метод фильтрации процента скидки
        {
            LoadData();
        }

        private void poisk_tovar_TextChanged(object sender, TextChangedEventArgs e) // Метод для поиска по всем текстовым полям
        {
            LoadData();
        }

        private void Button_Click(object sender, RoutedEventArgs e) // Кнопка "Назад"
        {
            MainWindow main = new MainWindow();
            main.Show();
            this.Close();
        }

        private void Button_Click_1(object sender, RoutedEventArgs e) // Окно для добавления товара
        {
            WindowAddTovar addTovar = new WindowAddTovar(_polzovat);
            addTovar.Show();
            this.Close();
        }

        // Двойной клик по товару — переход на форму редактирования
        private void MyListView_MouseDoubleClick(object sender, MouseButtonEventArgs e) // Переход на форму редактирования
        {
            dynamic selected = MyListView.SelectedItem;
            if (selected != null)
            {
                int tovarId = selected.id; // Получаем ID выбранной книги
                WindowEditTovar editWin = new WindowEditTovar(_polzovat, tovarId);
                editWin.Show();
                this.Close();
            }
        }

        private void Button_Click_2(object sender, RoutedEventArgs e) // Кнопка удаления товара
        {
            dynamic selected = MyListView.SelectedItem;
            if (selected == null)
            {
                MessageBox.Show("Выберите товар для удаления");
                return;
            }

            int tovarId = selected.id;
            // Проверка, есть ли товар в заказах
            if (db.OrderItems.Any(x => x.IdTovar == tovarId))
            {
                MessageBox.Show("Нельзя удалить товар, так как он есть в заказе");
                return;
            }

            var tovar = db.Tovars.Include(t => t.IdSuppliers).FirstOrDefault(t => t.Id == tovarId); // Находим выбранный товар
            if (tovar != null)
            {
                tovar.IdSuppliers.Clear();
                db.Tovars.Remove(tovar); // Удаления товара
                db.SaveChanges(); // Сохранение изенений

                MessageBox.Show("Товар удален");
                LoadData(); // Обновление списка
            }
        }

        private void Button_Click_3(object sender, RoutedEventArgs e) // Окно заказы
        {
            WindowZakaz zakaz = new WindowZakaz(_polzovat);
            zakaz.Show();
            this.Close();
        }
    }
}
