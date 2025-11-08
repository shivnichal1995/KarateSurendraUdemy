package examples;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

public class TestRunnerParallel {
    @Test
    public void testParallel() {
        // Run all features with @smoke tag in parallel
        Results results = Runner.path("classpath:examples")
                .tags("@parallel")   // only run scenarios/features with @smoke
                .parallel(2);     // 5 threads in parallel

        // Print summary
        System.out.println("Total scenarios: " + results.getScenariosTotal());
        System.out.println("Failed scenarios: " + results.getScenariosFailed());

        // Fail if any scenario failed
        assertEquals(0, results.getScenariosFailed(), results.getErrorMessages());
    }
}

