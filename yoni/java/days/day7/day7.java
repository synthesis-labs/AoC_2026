import java.util.*;

public class day7 {
    String[] input;

    public day7() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day7/TestInput.txt"
            : "days/day7/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 7 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        Map<String,Coords> known = new HashMap<>();
        Map<String,String> unknown = new HashMap<>();

        for(String s : input) {
            String name = s.split(" ")[0];
            unknown.put(name,s);
        }

        while(!unknown.isEmpty()){
            int unresolved = unknown.size();
            calculate(known,unknown);

            if(unresolved == unknown.size())
                break;
        }
//        System.out.println(known);
//        System.out.println(unknown);

        return ""+known.get("SHOVEL").x+","+known.get("SHOVEL").y;
    }

    public String task2() {
        String target = "X";
        double epsilon = 1e-9;
        List<String[]> rules = new ArrayList<>();
        Map<String, Integer> columns = new HashMap<>();

        for (String line : input) {
            String instruction = line.trim();
            if (instruction.isEmpty() || instruction.startsWith("```")) {
                continue;
            }

            String[] words = instruction.split("\\s+");
            rules.add(words);

            for (String word : words) {
                if (word.matches("[A-Z]+") && !word.equals(target)) {
                    columns.putIfAbsent(word, columns.size());
                }
            }
        }

        int targetColumn = columns.size();
        columns.put(target, targetColumn);

        int locationCount = columns.size();
        int xValue = locationCount;
        int yValue = locationCount + 1;
        double[][] pivots = new double[locationCount][];

        for (String[] words : rules) {
            double[] row = new double[locationCount + 2];
            int location = columns.get(words[0]);

            if (words[2].equals("between")) {
                // 2 * midpoint - first endpoint - second endpoint = 0
                row[location] += 2;
                row[columns.get(words[3])] -= 1;
                row[columns.get(words[5])] -= 1;
            } else {
                row[location] += 1;
                boolean absolute = words[2].equals("at");
                if (!absolute) {
                    // location - reference = offset
                    row[columns.get(words[4])] -= 1;
                }

                String[] coordinates = words[absolute ? 3 : 2].split(",");
                row[xValue] = Integer.parseInt(coordinates[0]);
                row[yValue] = Integer.parseInt(coordinates[1]);
            }

            for (int column = 0; column < locationCount; column++) {
                if (Math.abs(row[column]) < epsilon) {
                    continue;
                }

                double[] pivot = pivots[column];
                if (pivot == null) {
                    pivots[column] = row;
                    break;
                }

                double factor = row[column] / pivot[column];
                row[column] = 0;
                for (int j = column + 1; j < row.length; j++) {
                    row[j] -= factor * pivot[j];
                }
            }
        }

        double[] solution = pivots[targetColumn];
        if (solution == null) {
            throw new IllegalStateException(
                    "The instructions do not uniquely determine " + target);
        }

        double coefficient = solution[targetColumn];
        return Math.round(solution[xValue] / coefficient) + ","
                + Math.round(solution[yValue] / coefficient);
    }

    private void trace(String name, Map<String, Coords> known,
                       Set<String> expanded, String indent) {
        Coords location = known.get(name);
        System.out.println(indent + location.description
                + " => (" + location.x + ", " + location.y + ")");

        if (!expanded.add(name)) {
            return;
        }

        String description = location.description;
        String childIndent = indent + "  ";

        if (description.contains(" from ")) {
            String reference = description.split(" from ", 2)[1].trim();
            trace(reference, known, expanded, childIndent);
        } else if (description.contains(" between ")) {
            String[] references = description.split(" between ", 2)[1]
                    .split(" and ", 2);
            trace(references[0].trim(), known, expanded, childIndent);
            trace(references[1].trim(), known, expanded, childIndent);
        }
    }

    private void calculate(Map<String,Coords> known, Map<String,String> unknown) {
        Iterator<String> iterator = unknown.keySet().iterator();
        while (iterator.hasNext()) {
            String s = iterator.next();
            if (!known.containsKey(s)) {
                String desc = unknown.get(s);
                if (desc.contains(" is at ")) {
                    String[] coord = desc.split(" ")[3].split(",");
                    Coords coords = new Coords(s, desc, Integer.parseInt(coord[0]), Integer.parseInt(coord[1]));
                    known.put(s, coords);
                    iterator.remove();
                }
            }
        }

        iterator = unknown.keySet().iterator();
        while(iterator.hasNext()) {
            String s = iterator.next();
            if(!known.containsKey(s)) {
                String desc = unknown.get(s);
                if(desc.contains(" from ")) {
                    if(known.containsKey(desc.split(" from ")[1].trim())) {
                        String[] coord = desc.split(" ")[2].split(",");
                        int x = known.get(desc.split(" from ")[1]).x+Integer.parseInt(coord[0]);
                        int y = known.get(desc.split(" from ")[1]).y+Integer.parseInt(coord[1]);
                        Coords coords = new Coords(s,desc,x,y);
                        known.put(s,coords);
                        iterator.remove();
                    }
                }
            }
        }

        iterator = unknown.keySet().iterator();
        while(iterator.hasNext()) {
            String s = iterator.next();
            if(!known.containsKey(s)) {
                String desc = unknown.get(s);
                if(desc.contains(" between ")) {
                    String[] points = desc.split(" between ")[1].split(" and ");
                    if(known.containsKey(points[0])&&known.containsKey(points[1])) {
                        Coords coord1 = known.get(points[0]);
                        Coords coord2 = known.get(points[1]);
                        int x = (coord1.x+coord2.x)/2;
                        int y = (coord1.y+coord2.y)/2;
                        Coords coords = new Coords(s,desc,x,y);
                        known.put(s,coords);
                        iterator.remove();
                    }
                }
            }
        }
    }
}

class Coords{
    String name;
    String description;
    int x;
    int y;

    public Coords(String name, String description) {
        this.name = name;
        this.description = description;
    }
    public Coords(String name, String description, int x, int y) {
        this.name = name;
        this.description = description;
        this.x = x;
        this.y = y;
    }

    @Override
    public String toString() {
        return name+" at ("+x+","+y+")";
    }
}
