package models.levels;

import javafx.scene.image.Image;
import models.ILevel;

/**
 * LevelOne class represents the first level and it's information in the 
 * app Prima Vista 
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class LevelOne implements ILevel{
    private int Q_VALUE;
    private String LEVEL_DESCRIPTION;
    private int[] maxTime;
    private int numberQuestions;
    private Image[] imageHints;

    /**
     * Constructor for LevelOne initalizes variables
     */
    public LevelOne(){
        Q_VALUE = 1;
        LEVEL_DESCRIPTION = "- Recognize and play single notes in treble clef.\n- Recognize and play single notes with accidentals in treble clef."; 
        maxTime = new int[]{0, 0};
        numberQuestions = 10;
        imageHints = new Image[]{new Image(getClass().getResource("/images/treble_info1.png").toExternalForm()), new Image(getClass().getResource("/images/treble_info2.png").toExternalForm()), new Image(getClass().getResource("/images/piano_with_letters.png").toExternalForm())};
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
