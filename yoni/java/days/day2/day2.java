import java.util.*;

public class day2 {
    String[] input;

    public day2() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day2/TestInput.txt"
            : "days/day2/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 2 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        char[] waypoints = ("r"+input[0]).toCharArray();
        int count=0;
//        System.out.println("r to "+waypoints[0]+"="+returnDistance('r',waypoints[0]));
        for(int i=1;i<waypoints.length;i++) {
//            System.out.println(waypoints[i]+" to "+waypoints[i-1]+"="+returnDistance(waypoints[i-1],waypoints[i]));
            count=count+returnDistance(waypoints[i-1],waypoints[i]);
        }
        return ""+count;
    }

    public String task2() {
        char[] waypoints = ("r"+input[0]).toCharArray();
//        System.out.println(waypoints);
//        System.out.println(sortByDistance(waypoints));
        waypoints = sortByDistance(waypoints);
        int count=0;
        for(int i=1;i<waypoints.length;i++) {
            count=count+returnDistance(waypoints[i-1],waypoints[i]);
        }
        return ""+count;
    }

    private int returnDistance(char start, char end) {
        if (start == end) {return 6;}
        ArrayList<Character> waypointList = new ArrayList<>();
        waypointList.add('r');
        waypointList.add('o');
        waypointList.add('y');
        waypointList.add('g');
        waypointList.add('b');
        waypointList.add('v');
        int s = waypointList.indexOf(start);
        int e = waypointList.indexOf(end);
        if(s<e) return e-s;
        else return 6-(s-e);
    }

    private char[] sortByDistance(char[] waypoints) {
        final String order = "roygbv";
        int[] counts = new int[6];
        for (char c : waypoints) counts[order.indexOf(c)]++;

        char[] sorted = new char[waypoints.length];
        char current = 'r';
        for (int i = 0; i < waypoints.length; i++) {
            int bestIndex = -1;
            int bestDist = -1;
            for (int j = 0; j < 6; j++) {
                if (counts[j] == 0) continue;
                int d = returnDistance(current, order.charAt(j));
                if (d > bestDist) { bestDist = d; bestIndex = j; }
            }
            sorted[i] = order.charAt(bestIndex);
            counts[bestIndex]--;
            current = sorted[i];
        }
        return sorted;
    }
}
