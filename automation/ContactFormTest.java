import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;

public class ContactFormTest {

    public static void main(String[] args) {

        WebDriver driver = new ChromeDriver();

        driver.get("https://automationintesting.online/");

        driver.findElement(By.id("name")).sendKeys("Test User");
        driver.findElement(By.id("email")).sendKeys("test@test.com");
        driver.findElement(By.id("phone")).sendKeys("1234567890");
        driver.findElement(By.id("subject")).sendKeys("Test Subject");
        driver.findElement(By.id("description")).sendKeys("Testing Contact Form");

        System.out.println("Contact Form Fields Entered Successfully");

        driver.quit();
    }
}
