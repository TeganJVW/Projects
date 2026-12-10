package controllers;

import java.io.IOException;

import javafx.fxml.FXML;
import javafx.scene.image.ImageView;

/**
 * TimeUpController is responsible for displaying what happens when a user runs out of time 
 * to complete a level.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class TimeUpController {

    @FXML
    private ImageView background;

    NavigationController navigationController = new NavigationController();

    /**
     * The initialize method will initialize the background images needed for questions to
     * fit the size of the stage.
     * It also stops any running threads from QuestionController, mutes any audio, and stops any
     * running timers.
     */
    @FXML
    private void initialize() {
        background.fitWidthProperty().bind(NavigationController.stg.widthProperty());
        background.fitHeightProperty().bind(NavigationController.stg.heightProperty());

        if (QuestionController.executorService != null){
            QuestionController.isMuted = true;
            NavigationController.timerView.stop();
            QuestionController.executorService.shutdownNow();
        }
    }
    
    /**
     * The backToMenu method will switch the screens back to the main menu.
     * 
     * @throws IOException
     */
    public void backToMenu() throws IOException{
        navigationController.switchScreens("/views/fxml/MainMenu.fxml");
    }

    /**
     * The retry method will switch the screens back to the level information screen,
     * or to the placement test beginning screen if taking a placement test.
     * 
     * @throws IOException
     */
    public void retry() throws IOException{
        if(LevelController.currLevel != 0){
            navigationController.switchScreens("/views/fxml/DisplayLevelInfo.fxml");
        } else {
            navigationController.switchScreens("/views/fxml/PlacementView.fxml");
        }
    }
}
