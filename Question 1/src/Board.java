public class Board {
    private char[][] board;
    private int cols;
    private int rows;

    public Board(char[][] board){
        this.board = board;
        this.rows = board.length;
        this.cols = board[0].length;
    }

    public boolean isEmpty(int r, int c){
        return board[r][c] == '.';
    }

    public boolean inBounds(int r,int c){
        return r >= 0 && r <rows &&
                c>=0 && c < cols;
    }

    public char getPiece(int r,int c){
        return board[r][c];
    }
}
