package controllers;

import javax.sound.midi.*;

import controllers.factories.RankFactory;
import javafx.application.Platform;
import javafx.event.ActionEvent;
import javafx.fxml.FXML;
import javafx.scene.control.Button;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.scene.paint.Color;
import javafx.scene.shape.Rectangle;
import views.MidiReceiver;

import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * QuestionView is responsible for displaying questions to users, as well as taking in their answers and displaying whether
 * they're correct or incorrect (and displaying the proper answer if wrong). It also keeps track of how many questions the user
 * has gotten correct and returns it to the LevelController.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class QuestionController {

    @FXML
    private Button muted;

    @FXML
    private ImageView background, feedbackNote;

    private MidiDevice device;
    private MidiDevice.Info[] infos = MidiSystem.getMidiDeviceInfo(); //Gets all midi objects from the system
    
    private static Set<String> outputMulti = new HashSet<>();
    private int totalQuestionsProcessed;
    private int newMaxLevel = 1;
    public static int totalNumCorrect;
    public static boolean isMuted = false;
    public static ExecutorService executorService;

    private NavigationController navigationController = new NavigationController();

    //For feedback
    private String[] possibleAnswersSharp = {"C3", "C3#", "D3", "D3#", "E3", "F3", "F3#", "G3", "G3#", "A4", "A4#", "B4", "C4", "C4#", "D4", "D4#", "E4", "F4", "F4#", "G4", "G4#", "A5", "A5#", "B5", "C5"};
    private String[] possibleAnswersFlat = {"C3", "D3b", "D3", "E3b","E3", "F3", "G3b", "G3", "A4b", "A4", "B4b", "B4", "C4", "D4b", "D4", "E4b","E4", "F4", "G4b", "G4", "A5b", "A5", "B5b", "B5", "C5"};
    public static int[] yCoordinatesTreble =  {390, 378, 365, 373, 360, 353, 359, 342, 350, 332, 341, 366, 358}; //Has flat y-coordinates on odd indices
    public static int[] yCoordinatesBass =  {334, 339, 366, 333, 358, 346, 310, 337, 298, 325, 295, 317, 305}; 
    public static int[] yCoordinatesGrandStaff = {445, 447, 475, 440, 467, 456, 420, 447, 413, 440, 410, 432, 265, 258, 243, 253, 238, 229, 235, 220, 227, 212, 210, 244, 235}; //For level 4, 2 staffs on screen, y coordinates changed
    private int[] xKeyPlacement = {463, 480, 498, 516, 537, 565, 582, 600, 616, 634, 650, 671, 700, 718, 736, 751, 769, 796, 816, 833, 851, 868, 885, 900, 932};

    public static Set<Integer> flatIndices = Set.of(1, 3, 6, 8, 10, 13, 15, 18, 20, 22, 25, 27, 30, 32, 34);
    public static Set<Integer> flippedIndices = Set.of(1,2,3,4,5,6,7,8,9,10,11, 22, 23, 24);

    /**
     * The initialize method will initialize the background images needed for questions and
     * sizes them to fit the stage size.
     */
    @FXML
    private void initialize() {
        background.fitWidthProperty().bind(NavigationController.stg.widthProperty());
        background.fitHeightProperty().bind(NavigationController.stg.heightProperty());
    }

    /**
     * The randomizeOrder method will randomize the order of the questions
     * being shown for a level.
     * 
     * @return an array of numbers from 0-number of questions, in randomized order
     */
    private Integer[] randomizeOrder(){
        Integer[] randomOrdering = new Integer[LevelController.currLevelQNum];
        for (int i=0; i < randomOrdering.length; i++){
            randomOrdering[i] = i;
        }
        List<Integer> shuffleNumbers = Arrays.asList(randomOrdering);
        Collections.shuffle(shuffleNumbers); //randomizes the ordering
        Integer[] randomizedOrderForLoop = shuffleNumbers.toArray(new Integer[randomOrdering.length]);
        return randomizedOrderForLoop;
    }

    /**
     * The startQuiz method begins displaying a quiz (consisting of a number of questions).
     * 
     * @param maxTime maximum alotted time (minutes and seconds) for each question.
     * @param questions questions from the database to be asked.
     * @param answerImages images of the answers
     * @param answers Strings that supply the correct answers to the questions
     * @throws IOException 
    */
    public void startQuiz(int[] maxTime, File[] questions, File[] answerImages, String[][] answers) throws IOException{
        isMuted = false;
        totalNumCorrect = 0;
        totalQuestionsProcessed = 0;
        Integer[] randomizedOrderForLoop = randomizeOrder();
        executorService = Executors.newSingleThreadExecutor();
        midiAttached();

        //for loop to iterate through number of questions
        for (int i=0; i < questions.length; i++){
            //Switch screens to the question to be asked
            String[] answerI = answers[randomizedOrderForLoop[i]];
            String answerFXML = answerImages[randomizedOrderForLoop[i]].toString().replace("src", "").replace("\\", "/");
            String questionFXML = questions[randomizedOrderForLoop[i]].toString().replace("src", "").replace("\\", "/");

            executorService.submit( () -> {
                //Display the question & update progress of quiz
                try{
                    Platform.runLater(() -> {
                        try {
                            navigationController.switchScreensWithProgress(questionFXML, totalQuestionsProcessed, maxTime);
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                    });
                } catch (Exception e){
                    e.printStackTrace();
                }

            });

            executorService.submit( () -> {
                askQuestion(answerI);
            });

            executorService.submit( () -> {
                try {
                    Platform.runLater(() -> {
                        //Reveal the answer and increment how many they have correct
                        try {
                            if(LevelController.currLevel != 0){
                                totalNumCorrect += revealAnswer(outputMulti.toArray(), answerI, answerFXML);
                            } else {//Placement test no feedback
                                totalNumCorrect += placementTracking(outputMulti.toArray(), answerI);
                            }
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    });
                } catch (Exception e){
                    e.printStackTrace();
                }

            });

            executorService.submit( () -> {
                //Wait 3 seconds before next question so they can see feedback
                try {
                    totalQuestionsProcessed++;
                    if (LevelController.currLevel != 0){
                        Thread.sleep(3000);
                    }
                } catch (InterruptedException e) {
                    e.printStackTrace();
                } 

            });

        }

        executorService.submit(() -> {
            if (totalQuestionsProcessed == questions.length){
                //All questions have been run through, call results
                try {
                    if (LevelController.currLevel == 0){
                        displayPlacementResults(questions.length);
                    } else {
                        displayQuizResults();
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        });
    }

    /**
     * The midiAttached method will check to see if a midi keyboard
     * is attached to the user's device and assign it to the device variable,
     * opening a connection to MidiReceiver.
     */
    private void midiAttached(){
        for (int i = 0; i < infos.length; i++) {
            try {

                if(MidiSystem.getMidiDevice(infos[i]).getMaxTransmitters() == -1 && MidiSystem.getMidiDevice(infos[i]).getMaxReceivers() == 0){
                    device = MidiSystem.getMidiDevice(infos[i]); //Try a midi device from the list
                    device.getTransmitter().setReceiver(new MidiReceiver()); //Set the midi keyboard as the receiver
                    device.open(); //Open the device so that it's awaiting input
                    i = infos.length; //Make for loop end
                }

            } catch (Exception e){
                e.printStackTrace();
            }
        }
    }

    /**
     * The askQuestion method will clear previous output and waits for
     * the user to provide the required amount of input before continuing
     * to the next question.
     * 
     * @param answers the array of answers for the current question
     */
    private void askQuestion(String[] answers){
        outputMulti.clear();

        while(answers.length != outputMulti.size()){
            try {
                Thread.sleep(500);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        NavigationController.timerView.stop();
    }

    /**
     * The addToTotalPressed method will add what the user is  
     * currently pressing where the previous inputs are being stored.
     * 
     * @param newInput the input we wish to add
     */
    public static void addToTotalPressed(String newInput){
        outputMulti.add(newInput);
    }

    /**
     * The removeFromTotalPressed method will remove an input that
     * was pressed, but no longer is, from where all inputs pressed are
     * being stored.
     * 
     * @param newInput the input that is no longer being pressed
     */
    public static void removeFromTotalPressed(String newInput){
        outputMulti.remove(newInput);
    }

    /**
     * The updateUserInputNoMidiMulti method will facilitate adding or removing
     * a users input dependent on if they have previously selected this note or not.
     * 
     * @param event the event telling us where the user has clicked
     * @throws MidiUnavailableException
     * @throws InterruptedException
     */
    public void updateUserInputNoMidiMulti(ActionEvent event) throws MidiUnavailableException, InterruptedException{
        MidiChannel midiChannel;
        Synthesizer synthesizer;
        boolean hasHints;
        synthesizer = MidiSystem.getSynthesizer();
        synthesizer.open();
        midiChannel = synthesizer.getChannels()[0];
        Button buttonClicked = (Button) event.getSource();

        if (LevelController.currLevel == 1 || LevelController.currLevel == 2){
            hasHints = true;
        } else {
            hasHints = false;
        }

        if(outputMulti.contains(buttonClicked.getId())){
            removeFromTotalPressed(buttonClicked.getId());
            if (!hasHints){
                Rectangle graphic = (Rectangle) buttonClicked.getGraphic();
                graphic.setFill(Color.web("#f2b8e3"));
                graphic.setOpacity(0.4);
            }
           
        } else {
            addToTotalPressed(buttonClicked.getId());
            if (!hasHints){
                Rectangle graphic = (Rectangle) buttonClicked.getGraphic();
                graphic.setFill(Color.web("#fa9d02"));
                graphic.setOpacity(1.0);
            }
        }

        if(!isMuted){
            midiChannel.noteOn(Integer.parseInt(buttonClicked.getId())+48, 100);
            Thread.sleep(500);
            midiChannel.noteOff(Integer.parseInt(buttonClicked.getId())+48);
        }
    }

    /**
     * The revealAnswer method will coordinate showing the user if the notes they selected
     * where correct or incorrect by displaying appropriate images.
     * 
     * @param userInput list of inputs provided by the user
     * @param answers list of correct answers to the question
     * @param answerFXML file path to the associated FXML file
     * @return 1 if the user got the question correct, 0 otherwise.
     * @throws IOException
     */
    private int revealAnswer(Object[] userInput, String[] answers, String answerFXML) throws IOException{
        int[] noTime = new int[]{0,0};
        boolean isCorrect = true;
        Set<Object> incorrectNotes = new HashSet<>();

        for(Object input : userInput){
            String userAnswerSharp = possibleAnswersSharp[Integer.parseInt((String) input)];
            String userAnswerFlat = possibleAnswersFlat[Integer.parseInt((String) input)];
            boolean matchesAnswer = false;

            if (LevelController.currLevel == 1 || LevelController.currLevel == 3){ //Treble only
                if (Integer.parseInt((String) input) < 12){ //Octave sensitive 
                    isCorrect = false;
                    incorrectNotes.add(input);
                } 
            } else if (LevelController.currLevel == 2){  //Bass clef
                if (Integer.parseInt((String) input) > 13){ //Octave sensitive 
                    isCorrect = false;
                    incorrectNotes.add(input);
                }
            }
            for (String answer : answers){
                if (userAnswerFlat.equals(answer)|| userAnswerSharp.equals(answer)){
                    matchesAnswer = true;
                    break;
                }
            }
            //No match at all so is not correct
            if (matchesAnswer == false && !incorrectNotes.contains(input)){
                isCorrect = false;
                incorrectNotes.add(input);
            }
        }

        if (isCorrect) {
            //User is correct, display correct feedback and +1
            navigationController.switchScreensWithProgress(answerFXML, totalQuestionsProcessed, noTime);
            return 1;
        } else { //Is incorrect
            Object[] incorrectNoteArray = incorrectNotes.toArray();
            int[] keyInfo = new int[incorrectNoteArray.length + 4];
            int defaultKeyIndex = 0;
            int[] defaultKeyInfo = new int[]{662, 74, 616, 59}; //Last two for black keys
            for(int i=0; i < keyInfo.length;i++){
                if (i < incorrectNoteArray.length){
                    keyInfo[i] = xKeyPlacement[Integer.parseInt((String) incorrectNoteArray[i])];
                } else {
                    keyInfo[i] = defaultKeyInfo[defaultKeyIndex];
                    defaultKeyIndex++;
                }
            }
            navigationController.switchScreensMultiFeedback(incorrectNoteArray, answerFXML, totalQuestionsProcessed, keyInfo);
            return 0;
        }
    }

    /**
     * The placementTracking method will determine if a user correctly
     * answered a question on the placement test.
     * 
     * @param userInput list of inputs provided by the user
     * @param answers list of the correct answers to the question
     * @return 1 if the user was correct, 0 otherwise.
     */
    private int placementTracking(Object[] userInput, String[] answers){
        boolean isCorrect = true;

        for(Object input : userInput){
            String userAnswerSharp = possibleAnswersSharp[Integer.parseInt((String) input)];
            String userAnswerFlat = possibleAnswersFlat[Integer.parseInt((String) input)];
            boolean matchesAnswer = false;

            if (LevelController.currLevel == 1 || LevelController.currLevel == 3){ //Treble only
                if (Integer.parseInt((String) input) < 12){ //Octave sensitive 
                    isCorrect = false;
                } 
            } else if (LevelController.currLevel == 2){  //Bass clef
                if (Integer.parseInt((String) input) > 13){ //Octave sensitive 
                    isCorrect = false;
                }
            }
            for (String answer : answers){
                if (userAnswerFlat.equals(answer)|| userAnswerSharp.equals(answer)){
                    matchesAnswer = true;
                    break;
                }
            }
            //No match at all so is not correct
            if (matchesAnswer == false){
                isCorrect = false;
            }
        }

        if (isCorrect) {
            //User is correct
            return 1;
        } else { //Is incorrect
            return 0;
        }
    }

    /**
     * The backToMenu method will mute the MIDI device and switches the screen back to the main menu.
     * 
     * @throws IOException
     */
    public void backToMenu() throws IOException{
        isMuted = true;
        navigationController.switchScreens("/views/fxml/MainMenu.fxml");
    }

    /**
     * The displayQuizResults method will display the user's result from the test.
     * It also increments their points and updates their rank accordingly.
     * 
     * @throws IOException
     */
    private void displayQuizResults() throws IOException{
        //Switch screens to the results page
        navigationController.switchScreens("/views/fxml/ResultsView.fxml");
        AccountController.user.setPoints(totalNumCorrect*LevelController.questionValue); //Updates points for user
        AccountController.updatePoints(); //Updates points for database
        if (((double) totalNumCorrect / LevelController.currLevelQNum) >= LevelController.ACCURACY_TO_PASS){
            //Check the user is playing their maximum level before incrementing their maxLevel/unlocking the next
            if(LevelController.currLevel == AccountController.user.getMaxLevel()){
                AccountController.user.setMaxLevel(LevelController.currLevel + 1); //Will increment user's level
            }
        }
        AccountController.user.setRank(RankFactory.getRank(AccountController.user.getPoints(), AccountController.user.getMaxLevel())); //Updates user's rank
        AccountController.updateAccount(AccountController.user.getMaxLevel(), AccountController.user.getRank()); //Updates their rank and maxLevel in the database
    }

    /**
     * The checkIfUpdateMaxLevel method will checks to see if the user
     * has correctly answered enough questions to unlock the next level.
     * 
     * @param numQuestions the number of questions in the level
     */
    private void checkIfUpdateMaxLevel(int numQuestions){
        if (totalNumCorrect >= 4 && totalNumCorrect < 6){
            newMaxLevel = 2;
        } else if (totalNumCorrect >= 6 && totalNumCorrect < totalQuestionsProcessed){
            newMaxLevel = 3;
        } else if (totalNumCorrect == totalQuestionsProcessed){
            newMaxLevel = 4;
        }
    }


    /**
     * The displayPlacementResults method will coordinate telling the user what
     * level they have been placed at based on their performance on the placement
     * test.
     * It also updated their current max level.
     * 
     * @throws IOException
     */
    private void displayPlacementResults(int numQuestions) throws IOException{
        checkIfUpdateMaxLevel(numQuestions);
        if (newMaxLevel < 5){
            if (newMaxLevel > AccountController.user.getMaxLevel()){
                AccountController.user.setMaxLevel(newMaxLevel);
                AccountController.user.setRank(RankFactory.getRank(AccountController.user.getPoints(), AccountController.user.getMaxLevel())); //Updates user's rank
                AccountController.updateAccount(AccountController.user.getMaxLevel(), AccountController.user.getRank());
            }
        }
        navigationController.switchScreens("/views/fxml/PlacementResultsView.fxml");
    }

    /**
     * The muteOrUnmute method toggles the sound.
     */
    public void muteOrUnmute(){
        ImageView imageview;
        if (isMuted){
            isMuted = false;
            imageview = new ImageView(new Image(getClass().getResource("/images/unmuted_icon.png").toExternalForm()));
        } else {
            isMuted = true;
            imageview = new ImageView(new Image(getClass().getResource("/images/muted_icon.png").toExternalForm()));
        }
        imageview.setLayoutX(1300);
        imageview.setLayoutY(7);
        imageview.setFitHeight(50);
        imageview.setFitWidth(50);
        muted.setGraphic(imageview);
    }

}
