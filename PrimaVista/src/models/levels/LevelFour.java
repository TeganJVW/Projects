package models.levels;

import javafx.scene.image.Image;
import models.ILevel;

/**
 * LevelFour class represents the fourth level and it's information in the 
 * app Prima Vista 
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class LevelFour implements ILevel{
    private int Q_VALUE;
    private String LEVEL_DESCRIPTION;
    private int[] maxTime;
    private int numberQuestions;
    private Image[] imageHints;

    /**
     * Constructor for LevelFour initalizes variables
     */
    public LevelFour(){
        Q_VALUE = 4;
        LEVEL_DESCRIPTION = "- Recognize and play three and four note chords with timer.\n- Recognize and play with two hands one note in treble clef and one note in bass clef at the same time."; 
        maxTime = new int[]{0,15};
        numberQuestions = 10;
        imageHints = null;
    }

    /**
     * The getQValue provides the point value of question
     * in this level.
     * @return  the point value per question
     */
    @Override
    public int getQValue() {
       return Q_VALUE;
    }
    
    /**
     * The getDescription method provides the description of a level
     * @return  the description of the level
     */
    @Override
    public String getDescription(){
        return LEVEL_DESCRIPTION;
    }

    /**
     * The getMaxTime provides the maximum time alloted to 
     * complete questions in this level.
     * @return  maximum time to complete a question
     */
    @Override
    public int[] getMaxTime(){
        return maxTime;
    }

    /**
     * The getNumQuestions provides the number of questions 
     * present in the level
     * @return  total number of questions in level
     */
    @Override
    public int getNumQuestions(){
        return numberQuestions;
    }

    /**
     * The getImageHints method will return an array of images
     * to be displayed to help users with reading music in
     * early levels.
     * 
     * @return an array of image hints for a level.
     */
    @Override
    public Image[] getImageHints(){
        return imageHints;
    }

}
