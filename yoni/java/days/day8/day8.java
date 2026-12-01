public class day8 {
    String[] input;

    public day8() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day8/TestInput.txt"
            : "days/day8/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 8 ("+(useTestInput?"Test Input":"Final Input")+")");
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
