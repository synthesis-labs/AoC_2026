public class day10 {
    String[] input;

    public day10() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day10/TestInput.txt"
            : "days/day10/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 10 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        return "";
    }

    public String task2() {
        return "";
    }
}
