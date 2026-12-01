public class day5 {
    String[] input;

    public day5() {
        boolean useTestInput = true;
        String filename = useTestInput
            ? "days/day5/TestInput.txt"
            : "days/day5/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 5 ("+(useTestInput?"Test Input":"Final Input")+")");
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
