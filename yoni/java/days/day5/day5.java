import java.util.*;

public class day5 {
    String[] input;

    public day5() {
        boolean useTestInput = false;
        String filename = useTestInput
            ? "days/day5/TestInput.txt"
            : "days/day5/Input.txt";
        input = Utilities.readLines(filename);

        System.out.println("Day 5 ("+(useTestInput?"Test Input":"Final Input")+")");
        System.out.println("Task1: " + task1());
        System.out.println("Task2: " + task2());
    }

    public String task1() {
        ArrayList<String> commands = new ArrayList<>();
        for(int i = 0; i < input.length; i++){
            String out = "0";
            for(String s1 : input[i].split("]")) {
                commands.add(s1.replace("[",""));
                out=getOutput(out,s1.replace("[",""));
            }
        }
        ArrayList<String> list = pressThree(commands);
        ArrayList<String> outputs = new ArrayList<>();
        for(int i = 0; i < list.size(); i++){
            String out = "";
            for(String s1 : list.get(i).split("]")) {
                out=getOutput(out,s1.replace("[","")).replace(" ","");
                if(out.equals("19")) System.out.println("HEREEEEE: "+list.get(i));
            }
            outputs.add(out);
        }

        Set<String> uniqueItems = new TreeSet<>(outputs);
        int sum = 0;
        for(String s : uniqueItems){
            sum+=Integer.parseInt(s.replace(" ",""));
        }

        return ""+sum;
    }

    public String task2() {
        Set<String> buttons = new LinkedHashSet<>();

        for(String line : input){
            for(String token: line.split("]")) {
                String button = token.replace("[","").trim();
                if(!button.isEmpty()){
                    buttons.add(button);
                }
            }
        }

        Set<String> seen = new HashSet<>();
        ArrayDeque<String> pending = new ArrayDeque<>();

        seen.add("0");
        pending.addLast("0");

        while (!pending.isEmpty()){
            String current = pending.removeFirst();

            for(String button : buttons){
                String next = getOutput(current,button);

                if(next.length() <=4 &&seen.add(next)){
                    pending.addLast(next);
                }
            }
        }
        int sum = seen.stream()
                .mapToInt(Integer::parseInt)
                .distinct()
                .sum();
        return Integer.toString(sum);
    }

    private String getOutput(String input, String pressed) {
        pressed = pressed.trim();
        if(input.isEmpty())input = "0";
        input=input.replace(" ","");
        if(pressed.contains("*")) {
            int A = Integer.parseInt(pressed.split("\\*")[1]);
            int B = Integer.parseInt(input);

            return ""+(B*A);
        } else if(pressed.contains("/")) {
            int A = Integer.parseInt(pressed.split("/")[1]);
            int B = Integer.parseInt(input);

            return ""+(B/A);
        } else if(pressed.contains("->")) {
            char A = pressed.split("->")[0].toCharArray()[0];
            char B = pressed.split("->")[1].toCharArray()[0];

            StringBuilder out = new StringBuilder();
            for(int i = 0; i < input.length(); i++){
                if(input.charAt(i)==A){
                    out.append(B);
                } else out.append(input.charAt(i));
            }
            return out.toString();
        } else if(pressed.contains("oct")) {
            int A = Integer.parseInt(input);
            return Integer.toOctalString(A);
        } else if(pressed.contains("bksp")) {
            if (input.length()==1) return "0";
            return input.substring(0,input.length()-1);
        } else {
            if(input.equals("0")) return pressed;
            else return (input+pressed).replace(" ","");
        }
    }

    private ArrayList<String> pressThree(ArrayList<String> commands) {
        ArrayList<String> commandsFull = new ArrayList<>();
        String first,second,third;
        for(int one=0;one<commands.size();one++) {
            for(int two=0;two<commands.size();two++) {
                for(int three=0;three<commands.size();three++) {
                    first = commands.get(one).replace(" ","");
                    second = commands.get(two).replace(" ","");
                    third = commands.get(three).replace(" ","");
                    commandsFull.add("["+first+"] ["+second+"] ["+third+"]");
                }
            }
        }
        return commandsFull;
    }
}
