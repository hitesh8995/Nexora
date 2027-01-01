package com.nexora.credit;

import java.math.BigDecimal;
import java.util.Optional;

public interface CreditScoreStrategy {
    int calculate(BigDecimal annualSalary, int existingCreditCards,
                  Optional<Integer> existingScore);
}
