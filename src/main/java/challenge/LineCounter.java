package challenge;

import java.nio.charset.StandardCharsets;
import java.util.Random;

import static java.lang.System.out;

class LineCounter {
    void main2() {
        String text = "hello\nworld\npam\nparam\nbam\nbam";// + RandomShortApi.alphanumeric(8000);
        out.println(countNewLinesUnrolled(text.getBytes(StandardCharsets.US_ASCII), text.length()));
    }
    void main() {
        Random r = new Random();
        String text = "hello\nworld\npam\nparam\nbam\nbam";// + RandomShortApi.alphanumeric(8000);
        String[] suffix = new String[]{"", "1", "12", "123"};
        int result = 0;
        for (int i = 0; i < 120_000; i++) {
            String actualTxt = text; //suffix[0] + text;
            result += countNewLines2(actualTxt.getBytes(StandardCharsets.UTF_8), actualTxt.length());
        }
        out.println(result);
    }

    static int countNewLines2(byte[] array, int limit) {
        int newLines = 0;
        for (int i = 0; i < limit; i++)
            if (array[i] == '\n')
                newLines++;
        return newLines;
    }
    static int countNewLinesUnrolled(byte[] array, int limit) {
        int newLines = 0;
        int limitPremature = limit - 3;
        int i = 0;
        // abcd efgh ijk
        for (; i < limitPremature; i+=4) {
            if(array[i] == '\n')
                newLines++;
            if (array[i+1] == '\n')
                newLines++;
            if (array[i+2] == '\n')
                newLines++;
            if (array[i+3] == '\n')
                newLines++;
        }
        if(++i < limit && array[i] == '\n')
            newLines++;
        if(++i < limit && array[i] == '\n')
            newLines++;
        if(++i < limit && array[i] == '\n')
            newLines++;
        return newLines;
    }
}