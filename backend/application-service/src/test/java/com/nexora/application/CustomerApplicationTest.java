package com.nexora.application;

import java.math.BigDecimal;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

class CustomerApplicationTest {
    private CustomerApplication sample(String name, String email, String salary, String doc, int cards) {
        return new CustomerApplication(name, email, "Demo Company", new BigDecimal(salary), DocumentType.PASSPORT, doc, cards);
    }
    @Test void validInput() {
        var app = sample(" Alex Demo ", "alex@example.test", "250000.00", "DEMO-10001", 1);
        assertEquals("Alex Demo", app.fullName());
        assertFalse(app.toString().contains("DEMO-10001"));
    }
    @Test void blankName() { assertThrows(IllegalArgumentException.class, () -> sample(" ", "alex@example.test", "0", "DEMO-10001", 0)); }
    @Test void badEmail() { assertThrows(IllegalArgumentException.class, () -> sample("Alex", "bad", "0", "DEMO-10001", 0)); }
    @Test void negativeSalary() { assertThrows(IllegalArgumentException.class, () -> sample("Alex", "alex@example.test", "-1", "DEMO-10001", 0)); }
    @Test void fractionalCent() { assertThrows(IllegalArgumentException.class, () -> sample("Alex", "alex@example.test", "1.001", "DEMO-10001", 0)); }
    @Test void badDocument() { assertThrows(IllegalArgumentException.class, () -> sample("Alex", "alex@example.test", "0", "!", 0)); }
    @Test void negativeCards() { assertThrows(IllegalArgumentException.class, () -> sample("Alex", "alex@example.test", "0", "DEMO-10001", -1)); }
}
