package controllers.factories;

/** 
 * RankNumFactory is a factory for deciding what rank the user is an based on current level and points.
 * 
 * The plus symbols are rewarded to users with more accumulated points.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
*/
public class RankFactory {

    /**
     * The getRank method takes in points and the level and returns
     * the appropriate ranking associated with those scores.
     * 
     * @param points the points of a user
     * @param level the numerical level of a user
     * @return a string indicating the rank of the user
     */
    public static String getRank(int points, int level){
        if (level==1){
            if (points < 16)
                return "Beginner";
            else
                return "Beginner +";
        }
        else if (level == 2){
            if (points < 48)
                return "Prodigy";
            else
                return "Prodigy +";
        }
        else if (level == 3){
            if (points < 96)
                return "Virtuoso";
            else
                return "Virtuoso +";
        }
        else {
            if (points < 140)
                return "Maestro";
            else
                return "Maestro +";
        }
    }
}

