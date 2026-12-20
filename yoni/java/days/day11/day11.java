import java.math.BigInteger;
import java.util.Map;
import java.util.TreeMap;

public class day11 {
    String[] input;
//    private final BigInteger SIZE = BigInteger.valueOf(Long.MAX_VALUE).add(BigInteger.ONE).subtract(BigInteger.valueOf(Long.MIN_VALUE));

    public day11() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day11/TestInput.txt"
            : "days/day11/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 11 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        long accumulator = calculate(2026L);
        return ""+accumulator;
    }

    // Admission: For Task 2 I did get some help for the logic for how to figure it out from AI, but the coding I did myself. I first tried to brute force it, but realised there were over 9.22 Quintillion iterations
    public String task2() {
        TreeMap<BigInteger, Long> counts = new TreeMap<>();

//        addRange(counts,BigInteger.ZERO,BigInteger.valueOf(Long.MAX_VALUE),1L); // This give Non-Negative Integers Only
        addRange(counts,BigInteger.valueOf(Long.MIN_VALUE),BigInteger.valueOf(Long.MAX_VALUE).add(BigInteger.ONE),1L); // This includes all negative and non-negative integers.

        for(String line : input) {
            String[] p = line.trim().split("\\s+");

            boolean addition = p[3].equals("+");

            BigInteger k = new BigInteger(addition ? p[4] : p[2]);

            BigInteger boundary = p.length>5?new BigInteger(p[8]): BigInteger.ZERO;

            if((p.length > 5 ? p[7] : "").equals(">")) boundary=boundary.add(BigInteger.ONE);

            TreeMap<BigInteger, Long> next = new TreeMap<>();

            BigInteger lo = null;
            long weight = 0;

            for(Map.Entry<BigInteger, Long> e : counts.entrySet()) {
                BigInteger hi = e.getKey();

                if(lo!=null && weight >0) {
                    if((p.length > 5 ? p[7] : "").isEmpty()) transform(next,lo,hi,weight,addition,k);
                    else {
                        BigInteger cut = boundary.max(lo).min(hi);
                        if((p.length > 5 ? p[7] : "").equals("<")) {
                            transform(next, lo, cut, weight, addition, k);
                            addRange(next, cut, hi, weight);
                        } else {
                            addRange(next, lo, cut, weight);
                            transform(next, cut, hi, weight, addition, k);
                        }
                    }
                }
                weight +=e.getValue();
                lo=hi;
            }
            next.values().removeIf(v->v==0L);
            counts=next;
        }
        long ans = 0;

        for(Long d: counts.headMap(BigInteger.valueOf(2026),true).values()) ans+=d;
        return ""+ans;
    }

    private void addRange(TreeMap<BigInteger, Long> out, BigInteger lo, BigInteger hi, long weight) {
        if(lo.compareTo(hi) >= 0) return;

        out.merge(lo, weight, Long::sum);
        out.merge(hi, -weight, Long::sum);
    }

    private void transform(TreeMap<BigInteger, Long> out, BigInteger lo, BigInteger hi, long weight, boolean addition, BigInteger k) {
        BigInteger SIZE = BigInteger.valueOf(Long.MAX_VALUE).add(BigInteger.ONE).subtract(BigInteger.valueOf(Long.MIN_VALUE));
        if(lo.compareTo(hi) >= 0) return;

        BigInteger start = addition ? lo.add(k) : k.subtract(hi).add(BigInteger.ONE);

        start = start.subtract(BigInteger.valueOf(Long.MIN_VALUE)).mod(SIZE).add(BigInteger.valueOf(Long.MIN_VALUE));

        BigInteger end = start.add(hi.subtract(lo));

        if(end.compareTo(BigInteger.valueOf(Long.MAX_VALUE).add(BigInteger.ONE))<=0) {
            addRange(out, start, end, weight);
        } else {
            addRange(out, start, BigInteger.valueOf(Long.MAX_VALUE).add(BigInteger.ONE), weight);
            addRange(out, BigInteger.valueOf(Long.MIN_VALUE), end.subtract(SIZE), weight);
        }
    }

    private Long calculate(long accumulator) {
        for (String s : input) {
            if (s.contains(" acc < ")) {
                if (accumulator >= Long.parseLong(s.split(" acc < ")[1])) {
                    continue;
                }
            }
            if (s.contains(" acc > ")) {
                if (accumulator <= Long.parseLong(s.split(" acc > ")[1])) {
                    continue;
                }
            }
            String[] calc = s.split(" ");
            if (calc[3].equals("+")) {
                accumulator += Long.parseLong(calc[4]);
            } else if (calc[3].equals("-")) {
                accumulator = Long.parseLong(calc[2]) - accumulator;
            }
        }
        return accumulator;
    }
}
