package models;

import javafx.scene.image.Image;

/**
 * ILevel interface for a single level.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */

public interface ILevel {

    /**
     * The getQValue method will return the point value of questions
     * in the level.
     * 
     * @return  the value of the question
     */
    public int getQValue();

    /**
     * The getDescription method will return the level's description.
     * 
     * @return  the description of the level
     */
    public String getDescription();

    /**
     * The getMaxTime method will return the maximum time allowed
     * to complete a question.
     * 
     * @return  maximum time to complete a question
     */
    public int[] getMaxTime();

    /**
     * The getNumQuestions method will return the total number of questions
     * that appear in the level.
     * 
     * @return  total number of questions in level
     */
    public int getNumQuestions();

    /**
     * The getImageHints method will return an array of images
     * to be displayed to help users with reading music in
     * early levels.
     * 
     * @return an array of image hints for a level.
     */
    public Image[] getImageHints();

}
