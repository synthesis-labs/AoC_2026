public class day4 {
    String[] input;

    public day4() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day4/TestInput.txt"
            : "days/day4/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 4 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        int count=0;
        for(int i=0;i<input.length;i++) {
            count+=findRepeatedString(input[i]).length();
//            System.out.println(findRepeatedString(input[i]));
        }
        return ""+count;
    }

    public static String findRepeatedString(String input) {
        int length = input.length();

        for (int blockLength = 1; blockLength < length; blockLength++) {
            // Get our checking Block
            char[] block = input.substring(0, blockLength).toCharArray();
            boolean matches = true;

            //Start at pos of end of checking block, iterate to end of input
            for (int i = blockLength; i < length; i++) {
                char current = input.charAt(i);
                // Ignore '?'
                if (current == '?')
                    continue;

                // Check if block repeats, setting ? to what is needed (make the assumption)
                int position = i % blockLength;
                if (block[position] == '?') {
                    block[position] = current;
                } else if (block[position] != current) {
                    matches = false;
                    break;
                }
            }

            // If it repeats
            if (matches) {
                // build known
                StringBuilder known = new StringBuilder();
                for (char character : block) {
                    if (character != '?') {
                        known.append(character);
                    }
                }

                // If it is ? repeating set to a (single command)
                if (known.isEmpty())
                    known.append('a');

                int next = known.length() - 1;
                for (int i = 0; i < block.length; i++) {
                    if (block[i] == '?') {
                        block[i] = known.charAt(next);
                        next = (next + 1) % known.length();
                    }
                }

                return new String(block);
            }
        }

        return input.replace('?', 'r');
    }

    public String task2() {
        StringBuilder in = new StringBuilder();
        for (String s : input) {
            in.append(s);
        }
        int count = findRepeatedString(in.toString()).length();
        return ""+count;
    }
}
