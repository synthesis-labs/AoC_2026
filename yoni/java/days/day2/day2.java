public class day2 {
    String[] input;

    public day2() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day2/TestInput.txt"
            : "days/day2/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 2 ("+(useTestInput?"Test Input":"Final Input")+")");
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
