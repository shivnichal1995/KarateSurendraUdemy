package examples;

import com.intuit.karate.junit5.Karate;

public class TestRunner {

    @Karate.Test
    Karate testSample() {
        /*
        Karate.run("sample")
        This says: “Run the .feature file”.
        But it does not yet know where to look for it.

        .relativeTo(getClass())
        This tells Karate: “Look for the feature file relative to the location of the current Java class.”
        This way, Karate knows the path to the feature file is relative to the Java class file’s package.
         */
        //return Karate.run("AssertGetAllBookingIdsApi").relativeTo(getClass());
        return Karate.run().tags("@matchExamples").relativeTo(getClass());

        /*
         * We can give absolute path of a feature file like below without relativeTo(getClass()
         */
        //return Karate.run("classpath:examples/GetRequests.feature");
    }

}
