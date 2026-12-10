package controllers;

import java.io.IOException;

//Javafx Imports
import javafx.stage.Stage;
import javafx.scene.Scene;
import javafx.scene.control.Button;
import javafx.scene.control.ProgressBar;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.scene.layout.Pane;
import javafx.scene.paint.Color;
import javafx.scene.shape.Rectangle;
import javafx.scene.text.Font;
import javafx.scene.text.Text;
import javafx.scene.text.TextFlow;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.application.Application;
import javafx.scene.control.Label;
import javafx.animation.AnimationTimer;


import java.time.LocalTime;
import java.time.Duration;


/**
 * NavigationController is responsible for overseeing the running of our PrimaVista App as our main stage.
 * JavaFX Scene edits are done here during threads.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class NavigationController extends Application {

    private static String login_fxml = "/views/fxml/LoginView.fxml";
    private Label timer;
    public static AnimationTimer timerView;
    public Parent pane;
    public static Stage stg;
    
    /**
     * The main method begins the execuition of the PrimaVista app.
     * 
     * @throws IOException
     * @param args
     */
    public static void main(String[] args){
        launch(args);
        NavigationController nav_control = new NavigationController();
        try {
            Stage primaryStage = new Stage();
            nav_control.start(primaryStage);
        }
        catch (IOException e) {
            System.out.println("We're sorry; we encountered an error while trying to run Prima Vista! \n Error Type: IOException");
        } 
    }

    /**
     * The start method starts the app by displaying the login page
     * 
     * @param primaryStage a Stage object that is to be used as the main stage
     * @throws IOException 
     */
    public void start(Stage primaryStage) throws IOException{
        stg = primaryStage;
        Parent login_root = FXMLLoader.load(getClass().getResource(login_fxml));
        primaryStage.setResizable(true);
        primaryStage.setTitle("PrimaVista");
        primaryStage.setScene(new Scene(login_root, 900, 400));
        primaryStage.setFullScreen(true);
        primaryStage.show();
    }


    /**
     * The closeApplication method closes the stage portion of 
     * the application.
     */
    public void closeApplication(){
        stg.close();
    }

    /**
     * The switchScreen method switches the scene showing on 
     * the stage to a new page.
     * 
     * @param desiredScreen the file path to the screen we want to switch to 
     * @throws IOException
     */
    public void switchScreens(String desiredScreen) throws IOException{
        pane = FXMLLoader.load(getClass().getResource(desiredScreen));
        stg.getScene().setRoot(pane);
    }

    /**
     * The switchScreensWithProgress method will display the desired screen with a 
     * progress bar for tracking how far into the quiz a user is.  It also displays
     * a timer based on the time allotted for a question.
     * 
     * @param desiredScreen a file path to the desired screen
     * @param progress denotes how much progress has been made
     * @param qTime how much time a user has to answer a question
     * @throws IOException
     */
    public void switchScreensWithProgress(String desiredScreen, int progress, int[] qTime) throws IOException{
        pane = FXMLLoader.load(getClass().getResource(desiredScreen));
        
        ProgressBar progressBar = setUpProgressBar(progress);
        Pane newPane = (Pane) pane;
        ImageView imageView = checkMute();
        Button muted = (Button) newPane.lookup("#muted");
        muted.setGraphic(imageView);

        //If level questions are timed
        int minutes = qTime[0];
        int seconds = qTime[1];

        if(minutes != 0 || seconds != 0){
            timer = new Label();
            timer.setFont(new Font("Impact", 40));
            timer.setLayoutX(1200);
            timer.setLayoutY(35);
            timerView = startTime(minutes, seconds);
            timerView.start();
            newPane.getChildren().addAll(progressBar, timer);
        }
        else{
            newPane.getChildren().add(progressBar);
        }

        stg.getScene().setRoot(newPane);
    }

    /**
     * The switchScreensMultiFeedback method is responsible for switching the screens when
     * a user is playing levels that require multiple inputs and therefore multiple pieces of
     * feedback.
     * 
     * @param userInput list of inputs the user has provided
     * @param desiredScreen the screen we desire to switch to
     * @param progress the progess made thus far
     * @param keyInfo information about the keys pressed
     * @throws IOException
     */
    public void switchScreensMultiFeedback(Object[] userInput, String desiredScreen, int progress, int[] keyInfo) throws IOException{
        pane = FXMLLoader.load(getClass().getResource(desiredScreen));        
        ProgressBar progressBar = setUpProgressBar(progress);
        Pane newPane = (Pane) pane;
        ImageView imageView = checkMute();
        Button muted = (Button) newPane.lookup("#muted");
        muted.setGraphic(imageView);
        TextFlow textFlowTop = getTopTextFlow(newPane);
        TextFlow textFlowBottom = getBottomTextFlow(newPane);
        newPane.getChildren().addAll(textFlowTop, textFlowBottom, progressBar);
        String feedback = "";
        int noteIndex = 0;

        //Iterate through each incorrect note
        for(Object input : userInput){

            if((LevelController.currLevel == 3 || LevelController.currLevel == 1) && Integer.parseInt((String) input) < 12){ //Treble Clef
                if (feedback.equals("")){ //Check that this feedback hasn't been added (only want it once)
                    feedback = "That note is on the bass clef staff!";
                    TextFlow feedbackFlow = getFeedbackFlow(feedback);

                    newPane.getChildren().add(feedbackFlow);
                }
                Rectangle incorrectKey;
                if (QuestionController.flatIndices.contains(Integer.parseInt((String) input))){
                    incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-2], keyInfo[keyInfo.length-1]);

                } else {
                    incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-4], keyInfo[keyInfo.length-3]);
                }
                newPane.getChildren().add(incorrectKey);

            } else if (LevelController.currLevel == 2 && Integer.parseInt((String) input) > 13){ //Bass Clef
                if (feedback.equals("")){ //Check that this feedback hasn't been added (only want it once)
                    feedback = "That note is on the treble clef staff!";
                    TextFlow feedbackFlow = getFeedbackFlow(feedback);

                    newPane.getChildren().add(feedbackFlow);
                }
                Rectangle incorrectKey;
                if (QuestionController.flatIndices.contains(Integer.parseInt((String) input))){
                    incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-2], keyInfo[keyInfo.length-1]);

                } else {
                    incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-4], keyInfo[keyInfo.length-3]);
                }
                newPane.getChildren().add(incorrectKey);

            } else if (QuestionController.flatIndices.contains(Integer.parseInt((String) input))){ //Is a black key
                Image incorrectImage;
                ImageView incorrectNote;
                ImageView incorrectFlat = new ImageView();
                Image flat = new Image(getClass().getResource("/images/FeedbackImages/incorrect_flat.png").toExternalForm());
                incorrectFlat.setImage(flat);
                incorrectFlat.setFitWidth(51);
                incorrectFlat.setFitHeight(58);
                incorrectFlat.setPreserveRatio(true);
                incorrectFlat.setLayoutX(641);

                if (LevelController.currLevel == 1 || LevelController.currLevel == 3){ //Treble Clef
                    if (Integer.parseInt((String) input) % 12 == 11 || Integer.parseInt((String) input) % 12 == 10 || Integer.parseInt((String) input) == 24){ //Is a B or C so needs to be flipped
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/flipped_incorrect_quarter.png").toExternalForm());
                    } else {
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/incorrect_quarter_note.png").toExternalForm());
                    }
                    incorrectNote =  getIncorrectNote(incorrectImage, QuestionController.yCoordinatesTreble[((Integer.parseInt((String) input))%12)+1]);
                    incorrectFlat.setLayoutY(QuestionController.yCoordinatesTreble[(Integer.parseInt((String)input))%12]);

                } else if (LevelController.currLevel == 2){ //Bass Clef
                    if (Integer.parseInt((String) input) == 0){ //Is C so no flip
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/incorrect_quarter_note.png").toExternalForm());
                    } else {
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/flipped_incorrect_quarter.png").toExternalForm());
                    }
                    incorrectNote =  getIncorrectNote(incorrectImage, QuestionController.yCoordinatesBass[((Integer.parseInt((String) input))%12)+1]);
                    incorrectFlat.setLayoutY(QuestionController.yCoordinatesBass[(Integer.parseInt((String)input))%12]);

                } else { //Grand staff
                    if (QuestionController.flippedIndices.contains(Integer.parseInt((String) input))){ 
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/flipped_incorrect_quarter.png").toExternalForm());
                    } else {
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/incorrect_quarter_note.png").toExternalForm());
                    } 
                    incorrectNote = getIncorrectNote(incorrectImage, QuestionController.yCoordinatesGrandStaff[((Integer.parseInt((String) input))+1)]);
                    incorrectFlat.setLayoutY(QuestionController.yCoordinatesGrandStaff[(Integer.parseInt((String)input))]);

                }

                Rectangle incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-2], keyInfo[keyInfo.length-1]);

                newPane.getChildren().addAll(incorrectNote, incorrectFlat, incorrectKey);

            } else if ((LevelController.currLevel == 1 || LevelController.currLevel == 3) && Integer.parseInt((String) input) == 24){
                Image incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/flipped_incorrect_quarter.png").toExternalForm());
                ImageView incorrectNote = getIncorrectNote(incorrectImage, QuestionController.yCoordinatesTreble[QuestionController.yCoordinatesTreble.length-1]);
                Rectangle incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-4], keyInfo[keyInfo.length-3]);
                newPane.getChildren().addAll(incorrectNote, incorrectKey);

            } else if (LevelController.currLevel == 2 && Integer.parseInt((String) input) == 12) {
                Image incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/mid_c_bass.png").toExternalForm());
                ImageView incorrectNote = getIncorrectNote(incorrectImage, QuestionController.yCoordinatesBass[QuestionController.yCoordinatesBass.length-1]);
                Rectangle incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-4], keyInfo[keyInfo.length-3]);
                newPane.getChildren().addAll(incorrectNote, incorrectKey);

            } else { //Is a white note
                Image incorrectImage;
                ImageView incorrectNote;

                if (LevelController.currLevel == 1 || LevelController.currLevel == 3){
                    if (Integer.parseInt((String) input) == 12){ //is middle C
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/mid_c_treble.png").toExternalForm());
                    } else if (Integer.parseInt((String) input) % 12 == 11 || Integer.parseInt((String) input) % 12 == 10 || Integer.parseInt((String) input) == 24){ //Is a B or C so needs to be flipped
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/flipped_incorrect_quarter.png").toExternalForm());
                    } else {
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/incorrect_quarter_note.png").toExternalForm());
                    }
                    incorrectNote = getIncorrectNote(incorrectImage, QuestionController.yCoordinatesTreble[(Integer.parseInt((String) input))%12]);

                } else if (LevelController.currLevel == 2) { //Bass Clef

                    if (Integer.parseInt((String) input) == 0){ //Is C so no flip
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/incorrect_quarter_note.png").toExternalForm());
                    } else {
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/flipped_incorrect_quarter.png").toExternalForm());
                    }
                    incorrectNote = getIncorrectNote(incorrectImage, QuestionController.yCoordinatesBass[(Integer.parseInt((String) input))%12]);

                } else { //Grand Staff

                    if (QuestionController.flippedIndices.contains(Integer.parseInt((String) input))){ 
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/flipped_incorrect_quarter.png").toExternalForm());
                    } else if (Integer.parseInt((String) input) == 12) { //Is middle C
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/mid_c_treble.png").toExternalForm());

                    } else {
                        incorrectImage = new Image(getClass().getResource("/images/FeedbackImages/incorrect_quarter_note.png").toExternalForm());
                    }
                    incorrectNote = getIncorrectNote(incorrectImage, QuestionController.yCoordinatesGrandStaff[(Integer.parseInt((String) input))]);
                } 
                Rectangle incorrectKey = getIncorrectNote(keyInfo[noteIndex], keyInfo[keyInfo.length-4], keyInfo[keyInfo.length-3]);
                newPane.getChildren().addAll(incorrectNote, incorrectKey);            
            }
            noteIndex++;
        }
        
        stg.getScene().setRoot(newPane);
    }

    /**
     * The getFeedbackFlow method handles formating the feedback
     * that will be displayed to users.
     * 
     * @param feedback the feedback desired to be displayed to users
     * @return a TextFlow that includes the formatted feedback and its desired onscreen coorodinates
     */
    private TextFlow getFeedbackFlow(String feedback){
        Text feedbackText = new Text();
        feedbackText.setText(feedback);
        feedbackText.setFont(new Font("Impact", 30));
        feedbackText.setFill(Color.web("#f01b05"));
        TextFlow feedbackFlow = new TextFlow();
        feedbackFlow.getChildren().add(feedbackText);
        feedbackFlow.setLayoutX(533);
        feedbackFlow.setLayoutY(270);
        return feedbackFlow;
    }

    /**
     * The checkMute method checks to see if the the user has muted the sound
     * and will displace the muted icon.
     * 
     * @return the appropriate (un)muted icon
     */
    private ImageView checkMute(){
        ImageView imageView;
        if (QuestionController.isMuted){
            imageView = new ImageView(new Image(getClass().getResource("/images/muted_icon.png").toExternalForm()));
        } else {
            imageView = new ImageView(new Image(getClass().getResource("/images/unmuted_icon.png").toExternalForm()));
        }
        imageView.setLayoutX(1300);
        imageView.setLayoutY(7);
        imageView.setFitHeight(50);
        imageView.setFitWidth(50);
        return imageView;
    }

    /**
     * The setUpProgressBar method configures the progress bar to be displayed to users.
     * 
     * @param progress the current progress made by the user in numerical form
     * @return a progressBar with appropraite onscreen coordinates
     */
    private ProgressBar setUpProgressBar(int progress){
        ProgressBar progressBar = new ProgressBar((double) progress/LevelController.currLevelQNum);
        progressBar.setLayoutX(565);
        progressBar.setLayoutY(14);
        progressBar.setPrefWidth(300);
        progressBar.setStyle("-fx-accent: #ff6347; -fx-background-color: #ffefd5;");
        return progressBar;
    }

    /**
     * The getIncorrectNote method will coordinate finding the correct image of
     * an incorrect note a user played and setting the appropriate coordinates
     * for where to display it.
     * 
     * @param newImage the image of the note that the user incorrectly played
     * @param yPlacementNote the vertical placement of the incorrect note
     * @return the view that includes that newly configured incorrect note image
     */
    private ImageView getIncorrectNote(Image newImage, int yPlacementNote){
        ImageView incorrectNote =  new ImageView();
        incorrectNote.setImage(newImage);
        incorrectNote.setFitWidth(51);
        incorrectNote.setFitHeight(58);
        incorrectNote.setPreserveRatio(true);
        incorrectNote.setLayoutX(678);
        incorrectNote.setLayoutY(yPlacementNote);
        return incorrectNote;
    }

    /**
     * The getTopTextFlow method will set text desired to be shown
     * above other text.
     * 
     * @param newPane a pane on which to display the text
     * @return the text flow with the properly formatted text to be displayed on top
     */
    private TextFlow getTopTextFlow(Pane newPane){
        Text topText = (Text) newPane.lookup("#topText");
        TextFlow textFlowTop = new TextFlow();
        newPane.getChildren().remove(topText);

        topText.setText("Not quite!");
        Font topFont = Font.font("Impact", 50);
        topText.setFont(topFont);
        textFlowTop.getChildren().add(topText);
        textFlowTop.setLayoutX(578);
        textFlowTop.setLayoutY(87);

        textFlowTop.setMaxWidth(300);
        return textFlowTop;
    }

    /**
     * The getBottomTextFlow method will set text desired to be shown
     * below other text.
     * 
     * @param newPane a pane on which to display the text
     * @return the text flow with the properly formatted text to be displayed on the bottom
     */
    private TextFlow getBottomTextFlow(Pane newPane){
        Text bottomText = (Text) newPane.lookup("#bottomText");
        TextFlow textFlowBottom = new TextFlow();

        newPane.getChildren().remove(bottomText);

        bottomText.setText("Try again next time!");
        Font bottomFont = Font.font("Impact", 30);
        bottomText.setFont(bottomFont);
        textFlowBottom.getChildren().add(bottomText);
        textFlowBottom.setLayoutX(563);
        textFlowBottom.setLayoutY(153);

        textFlowBottom.setMaxWidth(300);
        return textFlowBottom;
    }

    /**
     * The getIncorrectNote method will configure the display needed to 
     * highlight the incorrect key pressed on the keyboard.
     * 
     * @param x the x corrdinate of where the display needs to be shown
     * @param y the y coordinate of where the display needs to be shown
     * @param height the value of how tall the display should be
     * @return the Rectangle object with the appropriate configuration
     */
    private Rectangle getIncorrectNote(int x, int y, int height){
        Rectangle incorrectKey = new Rectangle();
        incorrectKey.setArcHeight(5.0);
        incorrectKey.setArcWidth(5.0);
        incorrectKey.setFill(Color.web("#f01b05"));
        incorrectKey.setHeight(height);
        incorrectKey.setWidth(16.0);
        incorrectKey.setLayoutX(x);
        incorrectKey.setLayoutY(y);
        return incorrectKey;
    }

    /**
     * The startTime method will start the timer on a question.
     * It also handles displaying the FXML display for time running out.
     * 
     * @param minutes how many minutes in the timer
     * @param seconds how many seconds in the timer
     * @return the timerView containing the animated timer
     */
    private AnimationTimer startTime(int minutes, int seconds) {
        LocalTime end = LocalTime.now().plusMinutes(minutes).plusSeconds(seconds);
        AnimationTimer timerView = new AnimationTimer() {
            @Override
            public void handle(long l){
                Duration remaining = Duration.between(LocalTime.now(), end);
                if (!(remaining.isNegative())){
                    timer.setText(clock(remaining));
                } else{
                    stop();
                    //Swap screen here, timer ran out
                    try {
                        switchScreens("/views/fxml/TimeRanOut.fxml");
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            }
            private String clock(Duration remaining){
                return String.format("%02d:%02d", remaining.toMinutesPart(), remaining.toSecondsPart());
            }
        };
        return timerView;
    }

}