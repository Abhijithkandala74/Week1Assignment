import java.util.Random;

public class BoardGenerator {
    private static final int size = 8;
    private static final char empty = '.';
    private static final char[] white_pieces = {'P','K','N','B','Q','R'};
    
    private static final Random random = new Random();
    
    static Board generate(int pieceCount){

        char[][] grid = new char[size][size];

        for (int i = 0; i < size; i++) {
            for (int j = 0; j < 8; j++) {
                grid[i][j] = '.';
            }
        }

        int placed = 0;

        while(placed < pieceCount){
            int r = random.nextInt(size);
            int c = random.nextInt(size);

            if(grid[r][c] == empty){
                char piece = white_pieces[random.nextInt(white_pieces.length)];
                grid[r][c] = piece;
                placed++;
            }
        }
        return new Board(grid);
        
    }

    static void printBoard(Board board){
        for(int r = 0; r<size;r++){
            for (int c = 0; c < size; c++) {
                System.out.print(board.getPiece(r,c) + " ");
            }
            System.out.println();
        }
    }
}
