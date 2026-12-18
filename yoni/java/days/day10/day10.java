import java.util.*;

public class day10 {
    String[] input;

    public day10() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day10/TestInput.txt"
            : "days/day10/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 10 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        ArrayList<String> map=new ArrayList<>();
        ArrayList<Region>  regions=new ArrayList<>();
        for(int i = 0; i < input.length; i++){
            if(input[i].length()>0) {
                map.add(input[i]);
            } else {
                regions.add(new Region(map));
                map.clear();
            }
        }
        regions.add(new Region(map));

        long distances = 1;
        for(int i = 0; i < regions.size(); i++){
            int dist = 0;
            for(int d : regions.get(i).distances){
                dist += d;
            }
            distances*=dist;
        }

        return ""+distances;
    }

    public String task2() {
        ArrayList<String> map=new ArrayList<>();
        ArrayList<Region>  regions=new ArrayList<>();
        for(int i = 0; i < input.length; i++){
            if(input[i].length()>0) {
                map.add(input[i]);
            } else {
                regions.add(new Region(map));
                map.clear();
            }
        }
        regions.add(new Region(map));

        long distances = 1;

        for(int i = 0; i < regions.size(); i++){
            Region.InstructionResult result = regions.get(i).findSharedInstructionsAStar();
            distances*=result.steps();
        }

        return ""+distances;
    }

}
record Coordinate(int x, int y){}
class Region{
    char[][] map;
    ArrayList<Coordinate> robots = new ArrayList<>();
    ArrayList<Coordinate> shelters =  new ArrayList<>();
    ArrayList<Integer> distances = new ArrayList<Integer>();
    public Region(ArrayList<String> input){
        map=new char[input.size()][input.getFirst().length()];
        for(int y = 0; y < input.size(); y++){
            for(int x = 0; x < input.get(y).length(); x++){
                map[y][x] = input.get(y).charAt(x);
                if(input.get(y).charAt(x) == '@'){
                    robots.add(new Coordinate(x, y));
                }
                if(input.get(y).charAt(x) == 'S'){
                    shelters.add(new Coordinate(x, y));
                }
            }
        }

        for (int i=0;i<robots.size();i++){
            distances.add(findSheltersBFS(robots.get(i),shelters.get(i)));
        }
    }

    public void printMap() {
        for(int y = 0; y < map.length; y++){
            for(int x = 0; x < map[y].length; x++){
                System.out.print(map[y][x]);
            }
            System.out.println();
        }
        System.out.println("Robots at: ");
        for(Coordinate c: robots){
            System.out.println("Robot: "+c);
        }
        System.out.println("Shelters at: ");
        for(Coordinate c: shelters){
            System.out.println("Shelter: "+c);
        }
    }

    private final int[][] DIRS = {{-1,0},{1,0},{0,-1},{0,1}};

    private int findSheltersBFS(Coordinate start,Coordinate shelter) {
        int rows = map.length;
        int cols = map[0].length;

        if(map[start.y()][start.x()] == '#' || map[shelter.y()][shelter.x()] == '#') return -1;
        boolean[][] visited = new boolean[rows][cols];
        Queue<int[]> queue = new ArrayDeque<>();

        queue.offer(new int[]{start.y(), start.x(),0});
        visited[start.y()][start.x()] = true;

        while(!queue.isEmpty()){
            int[] current = queue.poll();
            int r = current[0],c=current[1],dist=current[2];

            if(r == shelter.y() && c == shelter.x()) return dist;

            for(int[] d : DIRS){
                int nr = r+d[0];
                int nc = c+d[1];

                if(nr>=0&&nr<rows&&nc>=0&&nc<cols&&map[nr][nc] != '#'&&!visited[nr][nc]){
                    visited[nr][nc] = true;
                    queue.offer(new int[]{nr,nc,dist+1});
                }
            }
        }
        return -1;
    }

    record InstructionResult(int steps,String instruction){}

    private record SearchNode(
            List<Integer> positions,
            int steps,
            int estimatedTotal,
            SearchNode parent,
            char instruction
    ) {}

    private final int[][] SHARED_DIRS = {{0,1},{1,0},{0,-1},{-1,0}};

    private final char[] INSTRUCTIONS = {'R','D','L','U'};

    // Need A* Search
    public InstructionResult findSharedInstructionsAStar() {
        int rows = map.length;
        int cols = map[0].length;

        int[][]moves = buildMoves();

        int[][] remaining = new int[robots.size()][];

        ArrayList<Integer> start = new ArrayList<>();

        for(int i = 0; i < robots.size(); i++){
            Coordinate robot = robots.get(i);
            Coordinate shelter = shelters.get(i);

            int robotPosition = robot.y()*cols+robot.x();
            start.add(robotPosition);

            remaining[i] = calculateShelterDistances(shelter);

            if(remaining[i][robotPosition] == -1){
                throw new IllegalStateException("Robot "+i+" cannot reach its shelter");
            }
        }
        List<Integer> initialState = List.copyOf(start);

        PriorityQueue<SearchNode> queue = new PriorityQueue<>(
                Comparator.comparingInt(SearchNode::estimatedTotal)
                        .thenComparing(Comparator.comparingInt(SearchNode::steps).reversed())
        );

        HashMap<List<Integer>, Integer> visited = new HashMap<>();

        queue.offer(new SearchNode(initialState,0,heuristic(initialState,remaining),null,'\0'));

        visited.put(initialState,0);
        while(!queue.isEmpty()){
            SearchNode current = queue.poll();
            if(current.steps>visited.get(current.positions())) continue;

            if(heuristic(current.positions(),remaining) == 0) {
                return new InstructionResult(current.steps, reconstructInstructions(current));
            }

            for(int direction=0; direction<4; direction++){
                ArrayList<Integer> nextPositions = new ArrayList<>();
                for(int position: current.positions()){
                    nextPositions.add(moves[position][direction]);
                }

                List<Integer> nextState = List.copyOf(nextPositions);
                int nextSteps = current.steps+1;

                if(visited.getOrDefault(nextState,Integer.MAX_VALUE) <= nextSteps) continue;

                visited.put(nextState,nextSteps);

                int estimatedTotal = nextSteps + heuristic(nextState,remaining);

                queue.offer(new SearchNode(nextState,nextSteps,estimatedTotal,current,INSTRUCTIONS[direction]));
            }
        }
        throw new IllegalStateException("No shared instruction sequence found");
    }

    private int[][] buildMoves() {
        int rows = map.length;
        int cols = map[0].length;

        int[][] moves = new int[rows*cols][4];

        for(int r = 0; r < rows; r++){
            for(int c = 0; c < cols; c++){
                int position = r*cols+c;

                for(int d = 0; d < 4; d++){
                    int nr = r+SHARED_DIRS[d][0];
                    int nc = c+SHARED_DIRS[d][1];

                    if(map[r][c] != '#' && nr>=0&&nr<rows&&nc>=0&&nc<cols&&map[nr][nc] != '#'){
                        moves[position][d] = nr*cols+nc;
                    } else {
                        moves[position][d] = position;
                    }
                }
            }
        }
        return moves;
    }

    private int[] calculateShelterDistances(Coordinate shelter){
        int rows = map.length;
        int cols = map[0].length;

        int[] distances = new int[rows*cols];

        Arrays.fill(distances, -1);

        Queue<Integer> queue = new ArrayDeque<>();

        int start = shelter.y()*cols+shelter.x();

        distances[start] = 0;
        queue.offer(start);

        while(!queue.isEmpty()){
            int position = queue.poll();

            int r = position/cols;
            int c = position%cols;

            for(int[] d: SHARED_DIRS) {
                int nr = r+d[0];
                int nc = c+d[1];

                if(nr>=0&&nr<rows&&nc>=0&&nc<cols&&map[nr][nc] != '#'){
                    int nextPosition = nr*cols+nc;
                    if(distances[nextPosition] == -1){
                        distances[nextPosition] = distances[position]+1;

                        queue.offer(nextPosition);
                    }
                }
            }
        }
        return distances;
    }

    private int heuristic(List<Integer> positions, int[][] remaining){
        int maxDistance = 0;
        for(int i = 0; i < positions.size(); i++){
            int distance = remaining[i][positions.get(i)];
            maxDistance = Math.max(maxDistance, distance);
        }
        return maxDistance;
    }

    private String reconstructInstructions(SearchNode node){
        StringBuilder instructions = new StringBuilder();

        while(node.parent!=null){
            instructions.append(node.instruction());
            node = node.parent;
        }
        return instructions.reverse().toString();
    }
}
