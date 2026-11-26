using Microsoft.Win32;
using System;
using System.Collections.Generic;
using System.IO;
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
    /// Логика взаимодействия для WindowAddTovar.xaml
    /// </summary>
    public partial class WindowAddTovar : Window
    {
        Up02Context db = new Up02Context(); // Подключение контекста базы данных
        private User _polzovat; // Вошедший пользователь
        private string _photoPath = null; // Путь к выбранному фото
        public WindowAddTovar(User polzovat)
        {
            InitializeComponent();
            _polzovat = polzovat;
            // Загрузка таблиц в выпадающие списки
            cmb_unit.ItemsSource = db.Units.ToList();
            cmb_category.ItemsSource = db.Categories.ToList();
            cmb_manufacturer.ItemsSource = db.Manufacturers.ToList();
            cmb_supplier.ItemsSource = db.Suppliers.ToList();
        }

        private void Button_Click(object sender, RoutedEventArgs e) // Кнопка "Назад"
        {
            WindowAdmin admin = new WindowAdmin(_polzovat);
            admin.Show();
            this.Close();
        }

        private void Button_Click_1(object sender, RoutedEventArgs e) // Кнопка выбрать фото
        {
            OpenFileDialog openFileDialog = new OpenFileDialog();
            openFileDialog.Filter = "Картинки (*.png;*.jpg;*.jpeg)|*.png;*.jpg;*.jpeg"; // Формат загружаемых фото

            if (openFileDialog.ShowDialog() == true)
            {
                BitmapImage bmp = new BitmapImage(new Uri(openFileDialog.FileName));

                // Ограничение размера фото: 300x200 пикселей
                if (bmp.PixelWidth > 300 || bmp.PixelHeight > 200) // Ограничение добавляемого фото
                {
                    MessageBox.Show("Размер изображения не должен превышать 300x200 пикселей!");
                    return;
                }
                // Отображение выбранного фото
                _photoPath = openFileDialog.FileName;
                img_tovar.Source = bmp;
            }
        }

        private void Button_Click_2(object sender, RoutedEventArgs e)
        {
            string articul = txt_article.Text;
            if (articul == "")
            {
                MessageBox.Show("Введите артикул");
                return;
            }

            if (cmb_unit.SelectedValue == null)
            {
                MessageBox.Show("Выберите единицу измерения");
                return;
            }

            string name = txt_name.Text;
            if (name == "")
            {
                MessageBox.Show("Введите наименование товара");
                return;
            }

            if (cmb_category.SelectedValue == null)
            {
                MessageBox.Show("Выберите категорию");
                return;
            }

            if (cmb_manufacturer.SelectedValue == null)
            {
                MessageBox.Show("Выберите производителя");
                return;
            }

            if (cmb_supplier.SelectedValue == null)
            {
                MessageBox.Show("Выберите поставщика");
                return;
            }

            if (txt_price.Text == "")
            {
                MessageBox.Show("Введите цену товара");
                return;
            }

            decimal price = decimal.Parse(txt_price.Text);
            if (price < 0)
            {
                MessageBox.Show("Цена не может быть отрицательной");
                return;
            }

            if (txt_quantity.Text == "")
            {
                MessageBox.Show("Введите количество товара на складе");
                return;
            }

            int quantity = int.Parse(txt_quantity.Text);
            if (quantity < 0)
            {
                MessageBox.Show("Количество не может быть отрицательной");
                return;
            }

            int discount = 0;
            if (txt_discount.Text != "")
            {
                if (!int.TryParse(txt_discount.Text, out discount) || discount < 0 || discount > 100)
                {
                    MessageBox.Show("Скидка должна быть целым число");
                    return;
                }
            }

            string description = txt_description.Text;

            try
            {
                string savedFileName = null;
                if (_photoPath != null)
                {
                    string folder = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images");
                    Directory.CreateDirectory(folder);
                    savedFileName = Guid.NewGuid().ToString().Substring(0, 8) + System.IO.Path.GetExtension(_photoPath);
                    File.Copy(_photoPath, System.IO.Path.Combine(folder, savedFileName), true);
                }

                // Вычисляем ID нового товара
                int newId = db.Tovars.Any() ? db.Tovars.Max(t => t.Id) + 1 : 1;

                // Создание нового товара
                Tovar tovar = new Tovar
                {
                    Id = newId,
                    Article = articul,
                    Name = name,
                    IdUnit = (int)cmb_unit.SelectedValue,
                    Price = price,
                    IdManufacturer = (int)cmb_manufacturer.SelectedValue,
                    IdCategory = (int)cmb_category.SelectedValue,
                    Discount = discount,
                    QuantityInStock = quantity,
                    Description = description,
                    Image = savedFileName ?? ""
                };

                // Добавляем выбранного поставщика в связующую таблицу
                var supplier = db.Suppliers.Find((int)cmb_supplier.SelectedValue);
                if (supplier != null)
                {
                    tovar.IdSuppliers.Add(supplier);
                }
                // Создание записи в таблице
                db.Tovars.Add(tovar);
                // Сохранение изменений
                db.SaveChanges();
                MessageBox.Show("Товар успешно создан");

                WindowAdmin admin = new WindowAdmin(_polzovat);
                admin.Show();
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при создании нового товара {ex}");
            }
        }
    }
}
