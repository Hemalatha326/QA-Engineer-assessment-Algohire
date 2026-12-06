import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;

public class RoomDisplayTest {

    public static void main(String[] args) {

        WebDriver driver = new ChromeDriver();

        driver.get("https://automationintesting.online/");

        String pageSource = driver.getPageSource();

        if (pageSource.contains("Rooms")) {
            System.out.println("Room Section Displayed - Test Passed");
        } else {
            System.out.println("Test Failed");
        }

        driver.quit();
    }
}
