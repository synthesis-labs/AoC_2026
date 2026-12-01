public class day9 {
    String[] input;

    public day9() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day9/TestInput.txt"
            : "days/day9/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 9 ("+(useTestInput?"Test Input":"Final Input")+")");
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
