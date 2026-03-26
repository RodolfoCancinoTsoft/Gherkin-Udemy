package examples.outline;

import com.intuit.karate.junit5.Karate;

public class OutLineRunner {

    @Karate.Test
    Karate testOutLine() {
        return Karate.run("outline").relativeTo(getClass());
    }
}
