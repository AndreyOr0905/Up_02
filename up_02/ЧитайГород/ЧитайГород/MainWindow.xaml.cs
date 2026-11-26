using System.Text;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;
using ЧитайГород.Models;

namespace ЧитайГород
{
    /// <summary>
    /// Interaction logic for MainWindow.xaml
    /// </summary>
    public partial class MainWindow : Window
    {
        Up02Context db = new Up02Context(); // Подключение контекста базы данных
        private User _user; // Текущий пользователь
        public MainWindow()
        {
            InitializeComponent();
        }

        private void Button_Click(object sender, RoutedEventArgs e) // Кнопка для перехода просмотра товаров (Гость)
        {
            WindowGuest guest = new WindowGuest();
            guest.Show();
            this.Close();
        }

        private void Button_Click_2(object sender, RoutedEventArgs e) // Кнопка для скрытия/раскрытия видимости пароля
        {
            if (Password_box.Visibility == Visibility.Visible)
            {
                textBox_avto_par.Text = Password_box.Password;
                Password_box.Visibility = Visibility.Hidden;
                textBox_avto_par.Visibility = Visibility.Visible;
            }
            else
            {
                Password_box.Password = textBox_avto_par.Text;
                Password_box.Visibility = Visibility.Visible;
                textBox_avto_par.Visibility = Visibility.Hidden;
            }
        }

        private void Button_Click_1(object sender, RoutedEventArgs e) // Кнопка для входа в систему
        {
            string login = log.Text; // Логин
            if (login == "")
            {
                MessageBox.Show("Введите логин для входа");
                return;
            }

            string password = Password_box.Visibility == Visibility.Visible? Password_box.Password: textBox_avto_par.Text; // Пароль
            if (password == "")
            {
                MessageBox.Show("Введите пароль для входа");
                return;
            }

            try
            {
                var polzovat = db.Users.FirstOrDefault(x => x.Login == login && x.Password == password); // Получение логина из бд
                if (polzovat != null)
                {
                    int role = polzovat.IdRole;
                    switch (role)
                    {
                        case 1:
                            MessageBox.Show($"Администратор: {login} вошел в систему");
                            WindowAdmin admin = new WindowAdmin(polzovat); // Окно администратора
                            admin.Show();
                            this.Close();
                            break;

                        case 2:
                            MessageBox.Show($"Менеджер: {login} вошел в систему");
                            WindowManager menager = new WindowManager(polzovat); // Окно менеджера
                            menager.Show();
                            this.Close();
                            break;

                        case 3:
                            MessageBox.Show($"Авторизованный пользователь: {login} вошел в систему");
                            WindowClient client = new WindowClient(polzovat); // Окно клиента
                            client.Show();
                            this.Close();
                            break;
                    }
                }
                else
                {
                    MessageBox.Show("Пользователь не найден");
                    log.Text = "";
                    Password_box.Password = "";
                    textBox_avto_par.Text = "";
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при входе в систему {ex}");
            }
        }
    }
}