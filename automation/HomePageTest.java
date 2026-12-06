import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;

public class HomePageTest {

    public static void main(String[] args) {

        WebDriver driver = new ChromeDriver();

        driver.get("https://automationintesting.online/");

        System.out.println("Title: " + driver.getTitle());

        driver.quit();
    }
}
