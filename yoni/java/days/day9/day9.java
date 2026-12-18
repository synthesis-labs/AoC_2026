import java.util.ArrayDeque;

public class day9 {
    String[] input;

    public day9() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day9/TestInput.txt"
            : "days/day9/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 9 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    private enum Connection {
        BLOCKED,
        CONNECTED,
        UNKNOWN
    }

    public String task1() {
        Trace[][] map = new Trace[input.length][input[0].length()];

        for (int y = 0; y < input.length; y++) {
            for (int x = 0; x < input[y].length(); x++) {
                map[y][x] = new Trace(x, y, input[y].charAt(x));
            }
        }
        // printMap(map);

        boolean changed;

        do {
            changed = false;

            for (int y = 0; y < map.length; y++) {
                for (int x = 0; x < map[y].length; x++) {
                    char c = findObstructions(x, y, map);

                    if (c != map[y][x].toString().charAt(0)) {
                        map[y][x] = new Trace(x, y, c);
                        changed = true;
                    }
                }
            }
        } while (changed);

        // System.out.println("---------------------------");
        // printMap(map);

        long totalPrint = 0L;
        for (int y = 0; y < map.length; y++) {
            for (int x = 0; x < map[y].length; x++) {
                if (map[y][x].type != Trace.Type.OBSTRUCTION &&
                        map[y][x].type != Trace.Type.DAMAGED) {
                    totalPrint += map[y][x].printTime();
                }
            }
        }

        return "" + totalPrint;
    }

    // direction order is left, right, up, down.
    private static final int[] DX = {-1, 1, 0, 0};
    private static final int[] DY = {0, 0, -1, 1};
    private static final String[] OPENS = {"-7J", "-FL", "|LJ", "|F7"};
    private static final String TRACE_TYPES = "|-F7LJ";

    public String task2() {
        Trace[][] map = new Trace[input.length][input[0].length()];

        for (int y = 0; y < input.length; y++) {
            for (int x = 0; x < input[y].length(); x++) {
                map[y][x] = new Trace(x, y, input[y].charAt(x));
            }
        }

        Trace[][] solved = solveLoop(map);

        if (solved == null) {
            return "No single closed loop found";
        }

//        printMap(solved);

        long totalPrint = 0L;
        for (Trace[] row : solved) {
            for (Trace trace : row) {
                if (trace.type != Trace.Type.OBSTRUCTION) {
                    totalPrint += trace.printTime();
                }
            }
        }

        return "" + totalPrint;
    }

    private Trace[][] solveLoop(Trace[][] map) {
        int bestX = -1;
        int bestY = -1;
        String bestOptions;
        boolean changed;

        // Keep trying to fix forced cells and find most constrained damaged cell for backtrack
        do {
            changed = false;
            bestOptions = null;

            for (int y = 0; y < map.length; y++) {
                for (int x = 0; x < map[y].length; x++) {
                    Trace trace = map[y][x];

                    if (trace.type == Trace.Type.OBSTRUCTION) {
                        continue;
                    }

                    String options = getPossibleTraces(x, y, map);

                    // No options means branch cannot work.
                    if (options.isEmpty()) {
                        return null;
                    }

                    if (trace.type != Trace.Type.DAMAGED) {
                        continue;
                    }

                    if (options.length() == 1) {
                        map[y][x] = new Trace(x, y, options.charAt(0));
                        changed = true;
                    } else if (bestOptions == null ||
                            options.length() < bestOptions.length()) {
                        bestX = x;
                        bestY = y;
                        bestOptions = options;
                    }
                }
            }
        } while (changed);

        // Reject any closed loop that does not contain every usable cell.
        if (hasSeparateClosedLoop(map)) {
            return null;
        }

        // No damaged cells remain and all cells form a closed loop
        if (bestOptions == null) {
            return map;
        }

        // Try each valid trace. Failed guesses leave the original map intact
        for (int i = 0; i < bestOptions.length(); i++) {
            Trace[][] nextMap = copyMap(map);
            nextMap[bestY][bestX] =
                    new Trace(bestX, bestY, bestOptions.charAt(i));

            Trace[][] solved = solveLoop(nextMap);
            if (solved != null) {
                return solved;
            }
        }

        return null;
    }

    private String getPossibleTraces(int x, int y, Trace[][] map) {
        Trace trace = map[y][x];

        // Existing traces are fixed; only damaged cells have six options.
        String candidates = trace.type == Trace.Type.DAMAGED
                ? TRACE_TYPES : trace.toString();

        Connection[] neighbours = new Connection[4];

        for (int d = 0; d < 4; d++) {
            neighbours[d] = getConnection(
                    x + DX[d], y + DY[d], map, OPENS[d ^ 1]);
        }

        StringBuilder valid = new StringBuilder();

        for (int i = 0; i < candidates.length(); i++) {
            char candidate = candidates.charAt(i);
            boolean compatible = true;

            for (int d = 0; d < 4; d++) {
                boolean opens = OPENS[d].indexOf(candidate) >= 0;

                if ((opens && neighbours[d] == Connection.BLOCKED) ||
                        (!opens && neighbours[d] == Connection.CONNECTED)) {
                    compatible = false;
                    break;
                }
            }

            if (compatible) {
                valid.append(candidate);
            }
        }

        return valid.toString();
    }

    private Trace[][] copyMap(Trace[][] map) {
        Trace[][] copy = new Trace[map.length][];

        for (int y = 0; y < map.length; y++) {
            // Copy each row, solver does not mutate, rather new Trace objects replace cells.
            copy[y] = map[y].clone();
        }

        return copy;
    }

    private boolean hasSeparateClosedLoop(Trace[][] map) {
        int totalCells = 0;
        boolean[][] visited = new boolean[map.length][map[0].length];

        for (Trace[] row : map) {
            for (Trace trace : row) {
                if (trace.type != Trace.Type.OBSTRUCTION) {
                    totalCells++;
                }
            }
        }

        if (totalCells == 0) {
            return true;
        }

        // Examine every component of already found traces
        for (int y = 0; y < map.length; y++) {
            for (int x = 0; x < map[y].length; x++) {
                Trace start = map[y][x];

                if (visited[y][x] ||
                        start.type == Trace.Type.OBSTRUCTION ||
                        start.type == Trace.Type.DAMAGED) {
                    continue;
                }

                ArrayDeque<Trace> queue = new ArrayDeque<>();
                queue.add(start);
                visited[y][x] = true;

                int componentSize = 0;
                boolean closed = true;

                while (!queue.isEmpty()) {
                    Trace current = queue.removeFirst();
                    componentSize++;
                    char c = current.toString().charAt(0);

                    for (int d = 0; d < 4; d++) {
                        if (OPENS[d].indexOf(c) < 0) {
                            continue;
                        }

                        int nx = current.x + DX[d];
                        int ny = current.y + DY[d];

                        if (ny < 0 || ny >= map.length ||
                                nx < 0 || nx >= map[ny].length) {
                            return true; // Invalid open connection.
                        }

                        Trace neighbour = map[ny][nx];

                        if (neighbour.type == Trace.Type.DAMAGED) {
                            closed = false;
                            continue;
                        }

                        if (OPENS[d ^ 1].indexOf(
                                neighbour.toString().charAt(0)) < 0) {
                            return true; // Invalid unmatched connection.
                        }

                        if (!visited[ny][nx]) {
                            visited[ny][nx] = true;
                            queue.addLast(neighbour);
                        }
                    }
                }

                if (closed && componentSize < totalCells) {
                    return true; // Cannot extend smalled loops
                }
            }
        }

        return false;
    }

//    private void printMap(Trace[][] map) {
//        for (int y = 0; y < map.length; y++) {
//            for (int x = 0; x < map[y].length; x++) {
//                System.out.print(map[y][x]);
//            }
//            System.out.println();
//        }
//    }

    private Connection getConnection(int x, int y, Trace[][] map,
                                     String validConnections) {
        // Outside map is blocked
        if (y < 0 || y >= map.length ||
                x < 0 || x >= map[y].length) {
            return Connection.BLOCKED;
        }

        char c = map[y][x].toString().charAt(0);

        // Damaged neighbours have unknown connections
        if (c == '.') {
            return Connection.UNKNOWN;
        }

        if (validConnections.indexOf(c) >= 0) {
            return Connection.CONNECTED;
        }

        // Obstructions and traces not facing this cell are blocked
        return Connection.BLOCKED;
    }

    private char findObstructions(int x, int y, Trace[][] map) {
        if (map[y][x].type != Trace.Type.DAMAGED) {
            return map[y][x].toString().charAt(0);
        }

        Connection left = getConnection(x - 1, y, map, "-FL");
        Connection right = getConnection(x + 1, y, map, "-7J");
        Connection up = getConnection(x, y - 1, map, "|F7");
        Connection down = getConnection(x, y + 1, map, "|LJ");

        Connection[] directions = {left, right, up, down};

        int blocked = 0;
        int connected = 0;

        for (Connection direction : directions) {
            if (direction == Connection.BLOCKED) {
                blocked++;
            }
            if (direction == Connection.CONNECTED) {
                connected++;
            }
        }

        if (blocked > 2 || connected > 2) {
            return '.';
        }

        if (blocked == 2) {
            return getChar(
                    left == Connection.BLOCKED,
                    right == Connection.BLOCKED,
                    up == Connection.BLOCKED,
                    down == Connection.BLOCKED
            );
        }

        if (connected == 2) {
            return getChar(
                    left != Connection.CONNECTED,
                    right != Connection.CONNECTED,
                    up != Connection.CONNECTED,
                    down != Connection.CONNECTED
            );
        }

        return '.';
    }

    // The booleans represent blocked directions
    private char getChar(boolean left, boolean right,
                         boolean up, boolean down) {
        if (left && right && !up && !down) return '|';
        if (!left && !right && up && down) return '-';
        if (left && !right && up && !down) return 'F';
        if (!left && right && up && !down) return '7';
        if (left && !right && !up && down) return 'L';
        if (!left && right && !up && down) return 'J';
        return '.';
    }
}

class Trace {
    int x;
    int y;

    enum Type {
        OBSTRUCTION,
        DAMAGED,
        VERTICAL,
        HORIZONTAL,
        CORNER_DOWN_RIGHT,
        CORNER_DOWN_LEFT,
        CORNER_UP_RIGHT,
        CORNER_UP_LEFT
    }

    Type type;

    Trace(int x, int y, char type) {
        this.x = x;
        this.y = y;

        switch (type) {
            case '#':
                this.type = Type.OBSTRUCTION;
                break;
            case '.':
                this.type = Type.DAMAGED;
                break;
            case '|':
                this.type = Type.VERTICAL;
                break;
            case '-':
                this.type = Type.HORIZONTAL;
                break;
            case 'F':
                this.type = Type.CORNER_DOWN_RIGHT;
                break;
            case '7':
                this.type = Type.CORNER_DOWN_LEFT;
                break;
            case 'L':
                this.type = Type.CORNER_UP_RIGHT;
                break;
            case 'J':
                this.type = Type.CORNER_UP_LEFT;
                break;
            default:
                throw new IllegalArgumentException("Unknown trace: " + type);
        }
    }

    public long printTime() {
        long positionFactor = 1 + y + (x * 1000L);

        switch (type) {
            case VERTICAL: return 2 * positionFactor;
            case HORIZONTAL: return 3 * positionFactor;
            case CORNER_DOWN_RIGHT: return 5 * positionFactor;
            case CORNER_DOWN_LEFT: return 7 * positionFactor;
            case CORNER_UP_RIGHT: return 11 * positionFactor;
            case CORNER_UP_LEFT: return 13 * positionFactor;
            default: throw new IllegalArgumentException("Unknown trace: " + type);
        }
    }

    @Override
    public String toString() {
        return switch (type) {
            case OBSTRUCTION -> "#";
            case DAMAGED -> ".";
            case VERTICAL -> "|";
            case HORIZONTAL -> "-";
            case CORNER_DOWN_RIGHT -> "F";
            case CORNER_DOWN_LEFT -> "7";
            case CORNER_UP_RIGHT -> "L";
            case CORNER_UP_LEFT -> "J";
            default -> throw new IllegalStateException("Unknown trace type: " + type);
        };
    }
}
