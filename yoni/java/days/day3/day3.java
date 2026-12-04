import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

public class day3 {
    String[] input;

    public day3() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day3/TestInput.txt"
            : "days/day3/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 3 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        ArrayList<Point> listHash = new ArrayList<>();
        for (int y=0;y<input.length;y++) {
            for (int x = 0; x < input[y].length(); x++) {
                if(input[y].charAt(x)=='#') {
                    listHash.add(new Point(x,y));
                }
            }
        }
//        System.out.println(listHash.toString());
        int squares = 0;
        for(int x=0;x<listHash.size();x++) {
            squares+=checkAround(listHash,listHash.get(x));
        }
        return ""+squares;
    }

    public String task2() {
        ArrayList<Point> listHash = new ArrayList<>();
        for (int y=0;y<input.length;y++) {
            for (int x = 0; x < input[y].length(); x++) {
                if(input[y].charAt(x)=='#') {
                    listHash.add(new Point(x,y));
                }
            }
        }
        int squares=checkAroundDiamond(listHash);
        return ""+squares;
    }

    private int checkAround(ArrayList<Point> listHash, Point p1) {
        int square=0;
        for(int i=0;i<listHash.size();i++) {
            if(listHash.get(i)!=p1){
                int dist=0;
                if(listHash.get(i).y==p1.y&&listHash.get(i).x>p1.x) {
                    dist = listHash.get(i).x-p1.x;
                    if (listHash.contains(new Point(p1.x+dist,p1.y))&&listHash.contains(new Point(p1.x,p1.y+dist))&&listHash.contains(new Point(p1.x+dist,p1.y+dist))) {
//                        System.out.println("SQUARE");
                        square++;
                    }
                }
            }
        }
        return square;
    }

    private int checkAroundDiamond(ArrayList<Point> points) {
        int squares=0;
        for(int i=0;i<points.size();i++) {
            for(int j=i+1;j<points.size();j++) {
                Point p1 = points.get(i);
                Point p2 = points.get(j);

                int dx = p2.x-p1.x;
                int dy = p2.y-p1.y;

                //Rotate
                Point p3 = new Point(p1.x-dy, p1.y+dx);
                Point p4 = new Point(p2.x-dy, p2.y+dx);
                if(points.contains(p3)&&points.contains(p4)) {
                    squares++;
                }

                //Rotate
                p3 = new Point(p1.x+dy, p1.y-dx);
                p4 = new Point(p2.x+dy, p2.y-dx);
                if(points.contains(p3)&&points.contains(p4)) {
                    squares++;
                }
            }
        }
        return squares/4;
    }
}
class Point{
    int x,y;
    Point(int x,int y){
        this.x=x;
        this.y=y;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Point other)) return false;
        return this.x == other.x && this.y == other.y;
    }

    @Override
    public int hashCode() {
        return Objects.hash(x, y);
    }

    @Override
    public String toString() {
        return "Point("+x+","+y+")";
    }
}