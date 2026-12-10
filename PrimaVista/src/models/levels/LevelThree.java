package models.levels;

import javafx.scene.image.Image;
import models.ILevel;

/**
 * LevelThree class represents the third level and it's information in the 
 * app Prima Vista 
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class LevelThree implements ILevel{
    private int Q_VALUE;
    private String LEVEL_DESCRIPTION;
    private int[] maxTime;
    private int numberQuestions;
    private Image[] imageHints;

    /**
     * Constructor for LevelThree initalizes variables
     */
    public LevelThree(){
        Q_VALUE = 3;
        LEVEL_DESCRIPTION = "- Recognize and play two notes at the same time in treble clef.\n- Recognize and play two notes at the same time in treble clef with accidentals."; 
        maxTime = new int[]{0,30};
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
