import java.util.*;

public class day6 {
    String[] input;

    public day6() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day6/TestInput.txt"
            : "days/day6/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 6 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        Map<Integer, Set<Integer>> map = new TreeMap<>();
        for (int i = 0; i < input.length; i++) {
            int light = Integer.parseInt(input[i].split("-")[0]);
            Set<Integer> n =  map.computeIfAbsent(light, id -> new HashSet<>());
            for (String s : input[i].split("-")[1].split(",")) {
                int neighbour = Integer.parseInt(s);
                n.add(neighbour);
                map.computeIfAbsent(neighbour, id -> new HashSet<>()).add(light);
            }
        }

        return ""+findCenter(map);
    }

    public String task2() {
        Map<Integer, Set<Integer>> map = new TreeMap<>();
        for (int i = 0; i < input.length; i++) {
            int light = Integer.parseInt(input[i].split("-")[0]);
            Set<Integer> n =  map.computeIfAbsent(light, id -> new HashSet<>());
            for (String s : input[i].split("-")[1].split(",")) {
                int neighbour = Integer.parseInt(s);
                n.add(neighbour);
                map.computeIfAbsent(neighbour, id -> new HashSet<>()).add(light);
            }
        }
        Map<Integer, Coordinates> coordinates = findCoordinates(map);

        return ""+coordinates.get(2026);
    }

    private int findCenter(Map<Integer, Set<Integer>> map) {
        int center = 0;
        int bestDistance = Integer.MAX_VALUE;
        boolean tied = false;

        for (int start : map.keySet()) {
            Map<Integer, Integer> distances = new HashMap<>();
            Queue<Integer> queue = new ArrayDeque<>();
            distances.put(start, 0);
            queue.add(start);
            int farthestDistance = 0;

            while (!queue.isEmpty()) {
                int node = queue.remove();
                int distance = distances.get(node);
                farthestDistance = Math.max(farthestDistance, distance);

                for (int neighbour : map.get(node)) {
                    if(!distances.containsKey(neighbour)) {
                        distances.put(neighbour, farthestDistance + 1);
                        queue.add(neighbour);
                    }
                }
            }
            if(distances.size() != map.size()) {
                throw new IllegalArgumentException("Graph disconnected");
            }

            if(farthestDistance < bestDistance) {
                bestDistance = farthestDistance;
                center=start;
                tied=false;
            } else if(farthestDistance == bestDistance) {
                tied=true;
            }
        }
        if(tied){
            throw new IllegalArgumentException("Graph has no unique center");
        }
        return center;
    }

    private Map<Integer, Coordinates> findCoordinates(Map<Integer, Set<Integer>> map) {
        Map<Integer, Integer> distancesFrom112 = distancesFrom(map, 112);
        Map<Integer, Integer> distancesFrom451 = distancesFrom(map, 451);
        Map<Integer, Coordinates> coordinates = new HashMap<>();

        for (int id : map.keySet()) {
            int from112 = distancesFrom112.get(id);
            int from451 = distancesFrom451.get(id);

            int stepsLeft = (from112 - from451 + 40) / 2;
            int stepsUp = (from112 + from451 - 40) / 2;

            coordinates.put(id, new Coordinates(60 - stepsLeft, 66 - stepsUp));
        }

        return coordinates;
    }

    private Map<Integer, Integer> distancesFrom(
            Map<Integer, Set<Integer>> map, int start) {
        Map<Integer, Integer> distances = new HashMap<>();
        Queue<Integer> queue = new ArrayDeque<>();

        distances.put(start, 0);
        queue.add(start);

        while (!queue.isEmpty()) {
            int node = queue.remove();
            int nextDistance = distances.get(node) + 1;

            for (int neighbour : map.get(node)) {
                if (distances.putIfAbsent(neighbour, nextDistance) == null) {
                    queue.add(neighbour);
                }
            }
        }

        return distances;
    }

    private final class Coordinates {
        final int x;
        final int y;

        Coordinates(int x, int y) {
            this.x = x;
            this.y = y;
        }

        @Override
        public String toString() {
            return x + "," + y;
        }
    }
}
