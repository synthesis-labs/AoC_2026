public class day11 {
    String[] input;

    public day11() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day11/TestInput.txt"
            : "days/day11/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 11 ("+(useTestInput?"Test Input":"Final Input")+")");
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
