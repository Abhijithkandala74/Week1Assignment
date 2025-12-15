public class SafetyValidator {
    private Board board;

    public SafetyValidator(Board board){
        this.board = board;
    }

    public boolean isKingSafe(Position p){

        int r = p.row;
        int c = p.col;

        if(!board.isEmpty(r,c)) return false;
        if(HelperMethod.kingAttack(board,r,c)) return false ;
        if (HelperMethod.pawnAttack(board,r,c)) return false;
        if(HelperMethod.bishopOrQueenAttack(board,r,c)) return false;
        if(HelperMethod.knightAttack(board,r,c)) return false;
        if(HelperMethod.rookOrQueenAttack(board,r,c)) return false;

        return true;
    }
}
