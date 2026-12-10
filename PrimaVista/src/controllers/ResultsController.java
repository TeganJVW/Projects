package controllers;

import java.io.IOException;

import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.image.ImageView;
import javafx.scene.layout.AnchorPane;


/**
 * ResultsController is responsible for facilitating the presenation and calculation of a user's
 * results on a level.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class ResultsController {


    @FXML
    private AnchorPane results;
    @FXML
    private ImageView background;
    @FXML
    private Label pointScore, accuracyRate, numCorrectLabel, newLevel;

    private NavigationController navigationController = new NavigationController();
    
    /**
     * The initialize method will initialize the background images needed for the results screen to
     * fit the size of the stage.
     * It will also display results for the end of the placement test and change the text
     * accordingly.
     */
    @FXML
    private void initialize(){
        background.fitWidthProperty().bind(NavigationController.stg.widthProperty());
        background.fitHeightProperty().bind(NavigationController.stg.heightProperty());
        if (results != null){
            numCorrectLabel.setText("You got "+ QuestionController.totalNumCorrect + " out of " + LevelController.currLevelQNum + " right!");
            pointScore.setText("Earned "+ Integer.toString(QuestionController.totalNumCorrect*LevelController.questionValue) + " points.");

            accuracyRate.setText((int) (((double) QuestionController.totalNumCorrect / (double) LevelController.currLevelQNum) * 100) + "% accuracy");
        } else {
            newLevel.setText("You have unlocked all levels up to " + AccountController.user.getMaxLevel() + "!");
        }
    }

    /**
     * The goToMenu method will switch the screen back to the main menu.
     * 
     * @throws IOException
     */
    public void goToMenu() throws IOException{
        navigationController.switchScreens("/views/fxml/MainMenu.fxml");
    }

    /**
     * The retryQuiz method will switch the screen back to the beginning of the level
     * (i.e., displaying the information about the level).
     * 
     * @throws IOException
     */
    public void retryQuiz() throws IOException{
        navigationController.switchScreens("/views/fxml/DisplayLevelInfo.fxml");

    }

    /**
     * The retryPlacement method will switch the screens back to the placement test.
     * @throws IOException
     */
    public void retryPlacement() throws IOException{
        navigationController.switchScreens("/views/fxml/PlacementView.fxml");
    }
    
}
