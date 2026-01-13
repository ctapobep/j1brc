package challenge;

import org.openjdk.jmh.annotations.*;

import java.nio.charset.StandardCharsets;
import java.util.concurrent.TimeUnit;

@Warmup(iterations = 2, time = 1, timeUnit = TimeUnit.SECONDS)
@Measurement(iterations = 2, time = 1, timeUnit = TimeUnit.SECONDS)
@Fork(1)
@BenchmarkMode(Mode.AverageTime)
@OutputTimeUnit(TimeUnit.NANOSECONDS)
@State(Scope.Benchmark)
public class CountLinesBenchmark {
    byte[] text = "hello\nworld\npam\nparam\nbam\nbam".getBytes(StandardCharsets.US_ASCII);

    static void main() throws Exception {
        org.openjdk.jmh.Main.main(new String[]{CountLinesBenchmark.class.getSimpleName(), "-prof", "dtraceasm"});
    }

    @Benchmark
    public void countNewLines2() {
        int i = 0;
        while(true) {
            if(i > 10)
                break;
            i++;
        }

        LineCounter.countNewLines2(text, text.length);
    }

}

