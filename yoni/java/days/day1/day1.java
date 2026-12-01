import java.util.*;
import java.util.stream.Collectors;

public class day1 {
    String[] input;

    public day1() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day1/TestInput.txt"
            : "days/day1/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 1 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        Map<String,Integer> map = new HashMap<>();
        for(String s : input) {
            if(map.get(s) == null) {map.put(s,0);}
            else map.put(s,map.get(s)+1);
        }
        Map<String,Integer> sortedMap = map.entrySet()
                .stream()
                .sorted(Map.Entry.comparingByValue())
                .collect(Collectors.toMap(
                        Map.Entry::getKey,
                        Map.Entry::getValue,
                        (oldValue, newValue) -> oldValue,
                        LinkedHashMap::new
                ));
        List<String> lastThreeValues = sortedMap.keySet().stream()
                .skip(Math.max(0,sortedMap.size()-3))
                .toList();
        int out = Integer.parseInt(lastThreeValues.get(0))*Integer.parseInt(lastThreeValues.get(1))*Integer.parseInt(lastThreeValues.get(2));
        return ""+out;
    }

    public String task2() {
        Map<String,Integer> map = new HashMap<>();
        for(String s : input) {
            if(map.get(s) == null) {map.put(s,0);}
            else map.put(s,map.get(s)+1);
        }
        Map<String,Integer> sortedMap = map.entrySet()
                .stream()
                .sorted(Map.Entry.comparingByValue(Comparator.reverseOrder()))
                .collect(Collectors.toMap(
                        Map.Entry::getKey,
                        Map.Entry::getValue,
                        (oldValue, newValue) -> oldValue,
                        LinkedHashMap::new
                ));

        List<String> lastThreeValues = sortedMap.keySet().stream()
                .skip(Math.max(0,sortedMap.size()-3))
                .toList();
        int out = Integer.parseInt(lastThreeValues.get(0))*Integer.parseInt(lastThreeValues.get(1))*Integer.parseInt(lastThreeValues.get(2));
        return ""+out;
    }
}
