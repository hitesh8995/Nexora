package com.nexora.application;

import java.math.BigDecimal;

public record CustomerApplication(String fullName, String email, String employer,
        BigDecimal annualSalary, DocumentType documentType, String documentNumber,
        int existingCreditCards) {

    public CustomerApplication {
        fullName = required(fullName, "Full name", 120);
        email = required(email, "Email", 254);
        employer = required(employer, "Employer or employment description", 120);
        documentNumber = required(documentNumber, "Document number", 40);
        if (!email.matches("[^\\s@]+@[^\\s@]+\\.[^\\s@]+")) {
            throw new IllegalArgumentException("Invalid email");
        }
        if (documentType == null || !documentNumber.matches("[A-Za-z0-9-]{3,40}")) {
            throw new IllegalArgumentException("Invalid demo identity document");
        }
        if (annualSalary == null || annualSalary.signum() < 0 || annualSalary.stripTrailingZeros().scale() > 2) {
            throw new IllegalArgumentException("Salary must be non-negative with at most two decimal places");
        }
        if (existingCreditCards < 0) throw new IllegalArgumentException("Card count cannot be negative");
    }

    private static String required(String value, String field, int maxLength) {
        if (value == null || value.isBlank() || value.strip().length() > maxLength) {
            throw new IllegalArgumentException(field + " is required and must be within the length limit");
        }
        return value.strip();
    }

    // Avoid accidental disclosure of identity information in logs.
    @Override public String toString() { return "CustomerApplication[redacted]"; }
}
