public class HelperMethod {

     public static boolean kingAttack(Board board,int row,int col){
         int[] dr = {-1,-1,-1,0,0,1,1,1};
         int[] dc = {-1,0,1,-1,1,-1,0,1};

         for(int i = 0;i < dr.length;i++){
             int r = row + dr[i];
             int c = col + dc[i];
             if(board.inBounds(r,c) && board.getPiece(r,c) == 'K'){
                 return true;
             }
         }
         return false;
     }

     public static boolean pawnAttack(Board board,int r,int c){

         //left diagonal
         if(board.inBounds(r-1,c-1) && board.getPiece(r-1,c-1) == 'P' ){
             return true;
         }

         //right diagonal
         if(board.inBounds(r-1,c+1) && board.getPiece(r-1,c+1) == 'P' ){
             return true;
         }
         return false;
     }

    public static boolean knightAttack(Board board,int row,int col){
         int[] dr = {-2,-2,-1,-1,1,1,2,2};
         int[] dc = {-1,1,-2,2,-2,2,-1,1};

         for(int i = 0 ;i<dr.length;i++){
             int r = row + dr[i] ;
             int c = col + dc[i];

             if(board.inBounds(r,c) && board.getPiece(r,c) == 'N'){
                 return true;
             }
         }

         return false;
    }

    public static boolean rookOrQueenAttack(Board board,int row, int col){
         int[] dr = {0,0,-1,1};
         int[] dc = {-1,1,0,0};

         for(int i =0;i<dr.length;i++){
             int r = row + dr[i];
             int c = col + dc[i];

             while(board.inBounds(r,c)){
                 char piece = board.getPiece(r,c);

                 if(!(piece == '.')){
                     return (piece == 'R') || (piece == 'Q');
                 }

                 r += dr[i];
                 c += dc[i];


             }
         }
         return  false;
    }

    public static boolean bishopOrQueenAttack(Board board,int row, int col){
        int[] dr = {-1,-1,1,1};
        int[] dc = {-1,1,-1,1};

        for(int i =0;i<dr.length;i++){
            int r = row + dr[i];
            int c = col + dc[i];

            while(board.inBounds(r,c)){
                char piece = board.getPiece(r,c);

                if(!(piece == '.')){
                    return (piece == 'B') || (piece == 'Q');
                }

                r += dr[i];
                c += dc[i];


            }
        }
        return  false;
    }


}
