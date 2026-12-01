public class day4 {
    String[] input;

    public day4() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day4/TestInput.txt"
            : "days/day4/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 4 ("+(useTestInput?"Test Input":"Final Input")+")");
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
