package controllers;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

import javafx.fxml.FXML;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.scene.layout.AnchorPane;
import javafx.scene.text.Text;
import models.ILevel;
import models.levels.*;


/**
 * LevelController is responsible for showing the views and updating the 
 * user given a level.
 * It is also responsible for setting up the placement test.
 * 
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class LevelController {

    @FXML
    private AnchorPane levelPane;

    @FXML
    private ImageView background;

    @FXML
    private Text levelNum, description;

    private NavigationController navigationController = new NavigationController();
    private QuestionController questionController = new QuestionController();
    private ArrayList<ILevel> levels = new ArrayList<>();
    private int levelIndex;

    public static double ACCURACY_TO_PASS = 0.6;
    public static int currLevel;
    public static int currLevelQNum ;
    public static int questionValue;
    
    /**
     * Constructor for LevelController initializes the levels
     */
    public LevelController(){
        levels.add(new LevelOne());
        levels.add(new LevelTwo());
        levels.add(new LevelThree());
        levels.add(new LevelFour());
    }

    /**
     * The initialize method will set up the background images of the 
     * level displays to fit the size of the screen.
     * It will also appropriately display the text objectives and any
     * image hints.
     */
    @FXML
    private void initialize() {
        background.fitWidthProperty().bind(NavigationController.stg.widthProperty());
        background.fitHeightProperty().bind(NavigationController.stg.heightProperty());
        if (levelPane != null){
            levelNum.setText("Level: " + MainMenuController.levelSelected);
            levelIndex = Integer.valueOf(MainMenuController.levelSelected);
            description.setText(levels.get(levelIndex-1).getDescription());
            if (levels.get(levelIndex-1).getImageHints() != null){
                Image[] images = levels.get(levelIndex-1).getImageHints();
                for (int i=0; i < images.length; i++){
                    ImageView newImageView = new ImageView();
                    newImageView.setImage(images[i]);
                    newImageView.setLayoutX(800);
                    newImageView.setFitHeight(500);
                    newImageView.setFitWidth(500);
                    newImageView.setPreserveRatio(true);
                    if(levelIndex == 2){
                        newImageView.setLayoutY((120*(i+1))+(250*i));
                    } else{
                        newImageView.setLayoutY((120*(i+1))+(40*i));
                    }
                    levelPane.getChildren().add(newImageView);
                }

            }
        }
    }

    /**
     * The playLevel method allows a user to play a level by organizing the question
     * FXML files, the answer FXML files, and the answer key to pass to the 
     * QuestionController to run the quiz.
     * 
     * @throws IOException 
    */
    public void playLevel() throws IOException{

        ILevel level = levels.get(levelIndex-1);
        String questionsFilePath = "";
        String answersFilePath = "";
        String answers = "";

        try(
            //Open connection to database and initialize statement
            Connection connection = DriverManager.getConnection("jdbc:sqlite:primavista.db");
            Statement statement = connection.createStatement();
        )
        {
            String query = "SELECT * FROM QUESTIONS WHERE level = ?";
            PreparedStatement prepared = connection.prepareStatement(query);
            prepared.setInt(1, levelIndex);
            //Grab the chosen level from the database
            ResultSet rs = prepared.executeQuery();
            //Get the file path for the images
            questionsFilePath = rs.getString("questionsFilePath");
            //Get the file path for their answers 
            answersFilePath = rs.getString("answersFilePath");
            //Get the answers
            answers = rs.getString("answerString");

            statement.close();
            connection.close();
                    
        } catch (Exception e){
            e.printStackTrace();
        }
        File[] questions = new File(questionsFilePath).listFiles();
        Arrays.sort(questions); //Sorts them alphabetically so they match the list of answers
        File[] answerImages = new File(answersFilePath).listFiles();
        Arrays.sort(answerImages);
        String[] answerList = answers.split(",");
        currLevel = levelIndex;
        currLevelQNum = level.getNumQuestions();
        questionValue = level.getQValue();
        //If multiple keys pressed, separate the answers in the answer key.
        String[][] multiAnswerList = new String[answerList.length][];
        for (int i=0; i < answerList.length;i++){
            String[] answerSplit = answerList[i].split("\\+");

            multiAnswerList[i] = answerSplit;
        }
        questionController.startQuiz(level.getMaxTime(), questions, answerImages, multiAnswerList);
            
    }

    /**
     * The takePlacement method coordinates allowing a user to take a placement
     * test by randomizing 3 questions from each level.
     * 
     * @throws IOException
     * @throws SQLException
     */
    public void takePlacement() throws IOException, SQLException{
        Connection connection = DriverManager.getConnection("jdbc:sqlite:primavista.db");
        Statement statement = connection.createStatement();
        PreparedStatement prepared = null;
        ResultSet rs = null;
        currLevel = 0;
        currLevelQNum = 3*levels.size();
        File[] placementImages = new File[currLevelQNum];
        File[] placementQuestions = new File[currLevelQNum];
        String[][] placementAnswers = new String[currLevelQNum][];
        int answerListIndex = 0;

        for (int i=0; i < levels.size(); i++){

            String questionsFilePath = "";
            String answersFilePath = "";
            String answers = "";
            try
            {
                String query = "SELECT * FROM QUESTIONS WHERE level = ?";
                prepared = connection.prepareStatement(query);
                prepared.setInt(1, (i+1));
                //Grab the chosen level from the database
                rs = prepared.executeQuery();
                //Get the file path for the images
                questionsFilePath = rs.getString("questionsFilePath");
                //Get the file path for their answers 
                answersFilePath = rs.getString("answersFilePath");
                //Get the answers
                answers = rs.getString("answerString");
                        
            } catch (Exception e){
                e.printStackTrace();
            }

            File[] questions = new File(questionsFilePath).listFiles();
            Arrays.sort(questions); //Sorts them alphabetically so they match the list of answers
            File[] answerImages = new File(answersFilePath).listFiles();
            Arrays.sort(answerImages);
            String[] answerList = answers.split(",");
            String[][] fullySplitList = new String[answerList.length][];

            for (int j=0; j < answerList.length;j++){
                String[] answerSplit = answerList[j].split("\\+");

                fullySplitList[j] = answerSplit;
            }

            Integer[] randomOrdering = new Integer[questions.length];
            for (int rand=0; rand < randomOrdering.length; rand++){
                randomOrdering[rand] = rand;
            }
            List<Integer> shuffleNumbers = Arrays.asList(randomOrdering);
            Collections.shuffle(shuffleNumbers); //randomizes the ordering
            Integer[] randomizedOrderForLoop = shuffleNumbers.toArray(new Integer[randomOrdering.length]);

            for(int addElement=0; addElement < 3 ;addElement++){
                placementImages[answerListIndex] = answerImages[randomizedOrderForLoop[addElement]];
                placementQuestions[answerListIndex] = questions[randomizedOrderForLoop[addElement]];
                placementAnswers[answerListIndex] = fullySplitList[randomizedOrderForLoop[addElement]];
                answerListIndex++;
            }

        }
        rs.close();
        prepared.close();
        statement.close();
        connection.close();

        questionController.startQuiz(new int[]{0,15}, placementQuestions, placementImages, placementAnswers);
        
    }

    /**
     * Returns the screen to the default Main Menu View
     * 
     * @throws IOException
     */
    public void backToMenu() throws IOException{
        navigationController.switchScreens("/views/fxml/MainMenu.fxml");
    }
}