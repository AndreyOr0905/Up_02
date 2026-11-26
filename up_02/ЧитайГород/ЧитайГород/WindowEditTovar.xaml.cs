using Microsoft.EntityFrameworkCore;
using Microsoft.Win32;
using System;
using System.Collections.Generic;
using System.IO;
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
using System.Linq;

namespace ЧитайГород
{
    /// <summary>
    /// Логика взаимодействия для WindowEditTovar.xaml
    /// </summary>
    public partial class WindowEditTovar : Window
    {
        Up02Context db = new Up02Context(); // Подключение контекста базы данных
        private User _polzovat; // Пользователь
        private Tovar _tovar; // Выбранный товар
        private string _newPhotoPath = null;
        public WindowEditTovar(User polzovat, int tovarId)
        {
            InitializeComponent();
            _polzovat = polzovat;

            // Загружаем выпадающие списки
            cmb_unit.ItemsSource = db.Units.ToList();
            cmb_category.ItemsSource = db.Categories.ToList();
            cmb_manufacturer.ItemsSource = db.Manufacturers.ToList();
            cmb_supplier.ItemsSource = db.Suppliers.ToList();

            // Находим товар в базе по ID и заполняем форму
            _tovar = db.Tovars.Include(t => t.IdSuppliers).FirstOrDefault(t => t.Id == tovarId);
            if (_tovar != null)
            {
                txt_id.Text = _tovar.Id.ToString();
                txt_article.Text = _tovar.Article;
                txt_name.Text = _tovar.Name;
                cmb_unit.SelectedValue = _tovar.IdUnit;
                cmb_category.SelectedValue = _tovar.IdCategory;
                cmb_manufacturer.SelectedValue = _tovar.IdManufacturer;
                txt_price.Text = _tovar.Price.ToString();
                txt_quantity.Text = _tovar.QuantityInStock.ToString();
                txt_discount.Text = _tovar.Discount.ToString();
                txt_description.Text = _tovar.Description;

                // Подставляем поставщика
                var supplier = _tovar.IdSuppliers.FirstOrDefault();
                if (supplier != null)
                    cmb_supplier.SelectedValue = supplier.Id;

                // Подставляем картинку товара
                if (!string.IsNullOrWhiteSpace(_tovar.Image))
                {
                    string localPath = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images", _tovar.Image);
                    if (File.Exists(localPath))
                        img_tovar.Source = new BitmapImage(new Uri(localPath));
                    else
                        img_tovar.Source = new BitmapImage(new Uri("pack://application:,,,/Images/" + _tovar.Image));
                }
            }
        }

        private void Button_Click_1(object sender, RoutedEventArgs e) // Кнопка выбора фото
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
                _newPhotoPath = openFileDialog.FileName;
                img_tovar.Source = bmp;
            }
        }

        private void Button_Click(object sender, RoutedEventArgs e) // Кнопка "Назад"
        {
            WindowAdmin admin = new WindowAdmin(_polzovat);
            admin.Show();
            this.Close();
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
                // Записываем обновленные данные в объект _tovar
                _tovar.Article = txt_article.Text.Trim();
                _tovar.Name = txt_name.Text.Trim();
                _tovar.IdUnit = (int)cmb_unit.SelectedValue;
                _tovar.IdCategory = (int)cmb_category.SelectedValue;
                _tovar.IdManufacturer = (int)cmb_manufacturer.SelectedValue;
                _tovar.Price = price;
                _tovar.QuantityInStock = quantity;
                _tovar.Discount = discount;
                _tovar.Description = txt_description.Text.Trim();

                // Если выбранно новое фото, копируем его в папку Images
                if (_newPhotoPath != null)
                {
                    string folder = System.IO.Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Images");
                    Directory.CreateDirectory(folder); 

                    if (!string.IsNullOrWhiteSpace(_tovar.Image)) // Добавления товара в папку Images
                    {
                        string oldFile = System.IO.Path.Combine(folder, _tovar.Image); // Удаление старой фотки
                        if (File.Exists(oldFile))
                            File.Delete(oldFile);
                    }
                    string fileName = Guid.NewGuid().ToString().Substring(0, 8) + System.IO.Path.GetExtension(_newPhotoPath);
                    File.Copy(_newPhotoPath, System.IO.Path.Combine(folder, fileName), true);
                    _tovar.Image = fileName;
                }

                // Обновление поставщика
                _tovar.IdSuppliers.Clear();
                var supplier = db.Suppliers.Find((int)cmb_supplier.SelectedValue);
                if (supplier != null)
                {
                    _tovar.IdSuppliers.Add(supplier);
                }

                db.SaveChanges();
                MessageBox.Show("Товар успешно отредактирован!");

                // Возвращаемся в окно администратора
                WindowAdmin admin = new WindowAdmin(_polzovat);
                admin.Show();
                this.Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при редактировании товара: {ex}");
            }
        }
    }
}
