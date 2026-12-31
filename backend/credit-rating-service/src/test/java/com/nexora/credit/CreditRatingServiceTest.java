package com.nexora.credit;

import java.math.BigDecimal;
import java.util.Optional;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import static org.junit.jupiter.api.Assertions.*;

class CreditRatingServiceTest {
    private final CreditRatingService service = new CreditRatingService(new HackathonCreditScoreStrategy());

    @ParameterizedTest
    @CsvSource({"250000,1,500,40000", "250000,2,300,20000", "100000,0,150,10000",
                "50000,0,150,10000", "200000,0,150,10000", "200000.01,0,500,40000",
                "49999.99,0,50,", "0,0,50,"})
    void boundaries(String salary, int cards, int score, String limit) {
        var decision = service.assess(new BigDecimal(salary), cards, Optional.empty());
        assertEquals(score, decision.score());
        assertEquals(limit == null ? null : new BigDecimal(limit), decision.creditLimit());
        assertEquals(score == 50 ? CreditDecision.Status.ADDITIONAL_DOCUMENTS_REQUIRED : CreditDecision.Status.APPROVED, decision.status());
        assertEquals(switch(score) { case 500 -> "PLATINUM"; case 300 -> "GOLD"; case 150 -> "VISA"; default -> null; }, decision.cardType());
    }

    @Test void existingScoreWins() {
        assertEquals(150, service.assess(new BigDecimal("250000"), 3, Optional.of(150)).score());
    }
    @Test void negativeSalaryRejected() {
        assertThrows(IllegalArgumentException.class, () -> service.assess(new BigDecimal("-1"), 0, Optional.empty()));
    }
    @Test void negativeCardCountRejected() {
        assertThrows(IllegalArgumentException.class, () -> service.assess(BigDecimal.ZERO, -1, Optional.empty()));
    }
    @Test void unsupportedScoreRejected() {
        assertThrows(IllegalArgumentException.class, () -> service.assess(BigDecimal.ZERO, 0, Optional.of(700)));
    }
}
