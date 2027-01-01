package com.nexora.credit;

import java.math.BigDecimal;

public record CreditDecision(int score, String cardType, BigDecimal creditLimit,
                             Status status) {
    public enum Status { APPROVED, ADDITIONAL_DOCUMENTS_REQUIRED }

    public static CreditDecision fromScore(int score) {
        return switch (score) {
            case 500 -> approved(score, "PLATINUM", "40000");
            case 300 -> approved(score, "GOLD", "20000");
            case 150 -> approved(score, "VISA", "10000");
            case 50 -> new CreditDecision(score, null, null,
                    Status.ADDITIONAL_DOCUMENTS_REQUIRED);
            default -> throw new IllegalArgumentException("Unsupported score");
        };
    }

    private static CreditDecision approved(int score, String type, String limit) {
        return new CreditDecision(score, type, new BigDecimal(limit), Status.APPROVED);
    }
}
