public class day3 {
    String[] input;

    public day3() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day3/TestInput.txt"
            : "days/day3/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 3 ("+(useTestInput?"Test Input":"Final Input")+")");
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
