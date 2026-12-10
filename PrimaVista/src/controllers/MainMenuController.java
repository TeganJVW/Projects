package controllers;

import java.io.IOException;

import controllers.factories.LevelNumFactory;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.scene.control.Button;
import javafx.scene.control.Label;
import javafx.scene.image.ImageView;
import javafx.scene.layout.AnchorPane;

/**
 * MainMenuController is responsible for controlling the Main Menu displays
 * 
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class MainMenuController {

    //FXML Variables
    @FXML
    private AnchorPane mainMenuPane;
    @FXML
    private ImageView background;
    @FXML
    private Label points, streak, rank, username, name;
    @FXML
    private Button levelOne, levelTwo, levelThree, levelFour;

    //Other Variables
    private NavigationController navigationController = new NavigationController();
    public static String levelSelected;

    /**
     * The initialize method will initialize the background images needed for the main menu to
     * fit the size of the stage. If setting the main menu page, it will also stop any running 
     * threads or timers from the QuestionController if the user quit mid-quiz.
     * 
     * It also works with the profile page, setting the text accordingly.
     */
    @FXML
    private void initialize() {
        background.fitWidthProperty().bind(NavigationController.stg.widthProperty());
        background.fitHeightProperty().bind(NavigationController.stg.heightProperty());
        streak.setText("Streak: " + Integer.toString(AccountController.user.getStreak()) + " Days");
        points.setText("Points: " + Integer.toString(AccountController.user.getPoints()));
        rank.setText("Rank: " + AccountController.user.getRank());

        if (mainMenuPane != null){
            Button[] levels = {levelOne, levelTwo, levelThree, levelFour};
            for (int i=0; i < AccountController.user.getMaxLevel(); i++){
                if (i < 4){
                    levels[i].setStyle("-fx-background-radius: 150; -fx-background-color: White; -fx-border-color: orange; -fx-border-radius: 150; -fx-border-width: 3;");
                }
            }
            if (QuestionController.executorService != null){
                if (NavigationController.timerView != null){
                    NavigationController.timerView.stop();
                }
                QuestionController.executorService.shutdownNow();
            }
        } else {
            name.setText(AccountController.user.getName());
            username.setText("@" + AccountController.user.getUsername());
        }
    }

    /**
     * The logout method closes the application.
     */
    public void logout(){
        navigationController.closeApplication();
    }

    /**
     * The takePlacement method will switch the screens to the placement test.
     * 
     * @throws IOException
     */
    public void takePlacement() throws IOException{
        navigationController.switchScreens("/views/fxml/PlacementView.fxml");
    }

    /**
     * The home method switches the screen back to the main menu.
     * 
     * @throws IOException
     */
    public void home() throws IOException{
        navigationController.switchScreens("/views/fxml/MainMenu.fxml");
    }

    /**
     * The profile method switches the screen to the user's profile view.
     * 
     * @throws IOException
     */
    public void profile() throws IOException{
        navigationController.switchScreens("/views/fxml/Profile.fxml");
    }

    /**
     * The levelSelect method switches the display from the Main Menu to level selected
     * 
     * @param event the event information that tells us which level the user clicked on.
     * @throws IOException
     */
    public void levelSelect(ActionEvent event) throws IOException{
        Button buttonClicked = (Button) event.getSource(); // Gets the button that was pressed
        levelSelected = LevelNumFactory.getLevelNum(buttonClicked.getId()); //Gets the id
        //Cheks to make sure they've unlocked the level
        if (AccountController.user.getMaxLevel() < Integer.valueOf(levelSelected)) {
            return;
        } else {
            navigationController.switchScreens("/views/fxml/DisplayLevelInfo.fxml");
        }
    }

}
