package com.nexora.credit;

import java.math.BigDecimal;
import java.util.Optional;
import java.util.Set;

public final class HackathonCreditScoreStrategy implements CreditScoreStrategy {
    private static final BigDecimal HIGH = new BigDecimal("200000");
    private static final BigDecimal LOW = new BigDecimal("50000");
    private static final Set<Integer> SUPPORTED = Set.of(50, 150, 300, 500);

    @Override
    public int calculate(BigDecimal annualSalary, int existingCreditCards,
                         Optional<Integer> existingScore) {
        if (annualSalary == null || annualSalary.signum() < 0 || existingCreditCards < 0
                || existingScore == null) {
            throw new IllegalArgumentException("Invalid credit assessment input");
        }
        if (existingScore.isPresent()) {
            int score = existingScore.get();
            if (!SUPPORTED.contains(score)) {
                throw new IllegalArgumentException("Unsupported stored credit score");
            }
            return score;
        }
        if (existingCreditCards >= 2) return 300;
        if (annualSalary.compareTo(HIGH) > 0) return 500;
        if (annualSalary.compareTo(LOW) >= 0) return 150;
        return 50;
    }
}
