package com.nexora.credit;

import java.math.BigDecimal;
import java.util.Objects;
import java.util.Optional;

public final class CreditRatingService {
    private final CreditScoreStrategy strategy;

    public CreditRatingService(CreditScoreStrategy strategy) {
        this.strategy = Objects.requireNonNull(strategy);
    }

    public CreditDecision assess(BigDecimal salary, int cards, Optional<Integer> storedScore) {
        return CreditDecision.fromScore(strategy.calculate(salary, cards, storedScore));
    }
}
