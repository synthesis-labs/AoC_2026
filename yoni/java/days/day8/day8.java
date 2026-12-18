public class day8 {
    String[] input;

    public day8() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day8/TestInput.txt"
            : "days/day8/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 8 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        String seed = input[0].split(" ")[1];
        int startIndex = Integer.parseInt(input[1].split(": ")[1]);
        int length = Integer.parseInt(input[2].split(": ")[1]);

//        On each step N (starting with N=1),
//        find the N letters that start from the Nth letter in the string,
//        and copy those letters in the reverse order to the end of the string.
//        So, step 1 would use just the first letter of the string,
//        step 2 would use the 2 letters starting with the 2nd letter in the string,
//        step 3 would use the 3 letters starting with the 3rd letter in the string,
//        and so on.
        int i=1;
        while(seed.length()<startIndex+length) {
            seed = getNext(seed,i);
            i++;
        }

        return ""+seed.substring(startIndex-1,startIndex+length-1);
    }

    public String task2() {
        String seed = input[0].split(" ")[1];
        long startIndex = Math.addExact(Long.parseLong(input[1].split(": ")[1]),100_000_000_000_000L);
        int length = Integer.parseInt(input[2].split(": ")[1]);

        long firstPosition = startIndex-1;
        StringBuilder res = new StringBuilder(length);

        for(int i=0;i<length;i++) {
            res.append(expandedCharAt(seed,Math.addExact(firstPosition,i)));
        }

        return ""+res;
    }

    private char expandedCharAt(String seed, long position) {
        while(position>=seed.length()) {
            long appendedIndex = position - seed.length();

            long low = 1;
            long high = 1L << 32;

            while(low<high) {
                long mid = low + (high - low) / 2;

                if (triangular(mid) <= appendedIndex) {
                    low = mid + 1;
                } else {
                    high = mid;
                }
            }
            long step = low;
            long offset = appendedIndex-triangular(step-1);

            position = 2*step-2-offset;
        }
        return seed.charAt((int)position);
    }

    private long triangular(long n) {
        return n%2==0?(n/2)*(n+1):n*((n+1)/2);
    }
    private String getNext(String seed, int n) {
        StringBuilder out = new StringBuilder(seed);
        String o = out.substring(n-1, n+n-1);
        for(int i=o.length()-1; i>=0; i--) {
            out.append(o.charAt(i));
        }
        return out.toString();
    }

}
