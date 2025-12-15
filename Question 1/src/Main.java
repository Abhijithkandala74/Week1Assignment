//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
void main() {


    Board board = BoardGenerator.generate(1);
    BoardGenerator.printBoard(board);
    SafetyValidator solver = new SafetyValidator(board);
    System.out.println("Enter Target position (row and column): ");
    Scanner in = new Scanner(System.in);
    Position target = new Position(in.nextInt(), in.nextInt());

    if(solver.isKingSafe(target)){
        System.out.println("King is Safe");
    }else {
        System.out.println("King is unsafe");
    }
}
