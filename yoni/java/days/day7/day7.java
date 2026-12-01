public class day7 {
    String[] input;

    public day7() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day7/TestInput.txt"
            : "days/day7/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 7 ("+(useTestInput?"Test Input":"Final Input")+")");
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
