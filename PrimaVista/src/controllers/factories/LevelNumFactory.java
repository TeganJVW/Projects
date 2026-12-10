package controllers.factories;

/**
 * LevelNumFactory is responsible for taking the button ID from the MainMenu FXML
 * and converting it to a value to be displayed on DisplayLevelInfo before
 * a level begins.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class LevelNumFactory {
    
    /**
     * The getLevelNum method will return the string version of a level
     * number given its numerical ID.
     * 
     * @param levelID the numerical level ID associated to a level
     * @return the associated level number in string format
     */
    public static String getLevelNum(String levelID){
        if (levelID.equals("levelOne")){
            return "1";
        } else if (levelID.equals("levelTwo")){
            return "2";
        } else if (levelID.equals("levelThree")){
            return "3";
        } else {
            return "4";
        }
    }
}
