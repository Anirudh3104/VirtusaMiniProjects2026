import java.util.Scanner;

public class PasswordValidator {

    // Checks the password and returns feedback messages
    static String checkPassword(String password) {
        boolean hasUpper = false;
        boolean hasDigit = false;

        // Loop through each character to check requirements
        for (int i = 0; i < password.length(); i++) {
            char ch = password.charAt(i);
            if (Character.isUpperCase(ch)) {
                hasUpper = true;
            }
            if (Character.isDigit(ch)) {
                hasDigit = true;
            }
        }

        // Collect specific failure reasons
        String feedback = "";

        if (password.length() < 8) {
            feedback += "  - Too short (minimum 8 characters)\n";
        }
        if (!hasUpper) {
            feedback += "  - Missing an uppercase letter\n";
        }
        if (!hasDigit) {
            feedback += "  - Missing a digit\n";
        }

        return feedback; // Empty string means password is valid
    }

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        String password;

        System.out.println("=== SafeLog Password Validator ===");
        System.out.println("Password must have:");
        System.out.println("  - At least 8 characters");
        System.out.println("  - At least one uppercase letter");
        System.out.println("  - At least one digit (0-9)");
        System.out.println("==================================\n");

        // Keep asking until a valid password is entered
        while (true) {
            System.out.print("Enter a password: ");
            password = scanner.nextLine();

            String feedback = checkPassword(password);

            if (feedback.isEmpty()) {
                // No issues found — password is valid
                System.out.println("\n[ACCEPTED] Strong password set successfully.");
                break;
            } else {
                System.out.println("\n[REJECTED] Password rejected. Please fix the following:\n" + feedback);
            }
        }

        scanner.close();
    }
}