public class day12 {
    String[] input;

    public day12() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day12/TestInput.txt"
            : "days/day12/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 12 ("+(useTestInput?"Test Input":"Final Input")+")");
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
