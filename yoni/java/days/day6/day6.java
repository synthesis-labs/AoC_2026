public class day6 {
    String[] input;

    public day6() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day6/TestInput.txt"
            : "days/day6/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 6 ("+(useTestInput?"Test Input":"Final Input")+")");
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
