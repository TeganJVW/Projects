package controllers;

import java.io.IOException;

import javafx.scene.control.TextField;

import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.PasswordField;
import javafx.scene.image.ImageView;

/**
 * LoginController is responsible for controlling the login screen for users to
 * enter the app or the create an account screeen for new users to enter
 * the app for the first time.
 * 
 * @author Group 3: Jasmine Schaus, Kenzie MacIntyre, Jamie Chisholm, Lauren Smith and Tegan Warren
 * @version December 2nd 2024
 */
public class LoginController {

    @FXML
    private ImageView background;

    @FXML
    private Label errorMessage;

    @FXML
    private TextField name, username, email;

    @FXML 
    private PasswordField password;

    private AccountController accountController = new AccountController();
    private NavigationController navigationController = new NavigationController();

    /**
     * The initialize method initializes the background for the login
     * screen to fit the size of the stage.
     */
    @FXML
    private void initialize(){
        background.fitWidthProperty().bind(NavigationController.stg.widthProperty());
        background.fitHeightProperty().bind(NavigationController.stg.heightProperty());
    }

    /**
     * The askLogin method facilitates the logic of models working
     * together to log a user in.
     * 
     * @throws IOException 
     */
    public void askLogin() throws IOException{
 
        String[] credentials = {username.getText().toString(), password.getText().toString()};

        int success = accountController.login(credentials);
        if (success != 0){
            showErrMessage(success);
        } else {
            doneLogin();
        }
        
    }

    /**
     * The exit method closes the application.
     */
    public void exit(){
        navigationController.closeApplication();
    }

    /**
     * The showLogin method displays the login screen.
     * 
     * @throws IOException 
     */
    public void showLogin() throws IOException{
        navigationController.switchScreens("/views/fxml/LoginView.fxml");
    }

    /**
     * THe showCreateAccount method displays the create account screen.
     * 
     * @throws IOException 
     */
    public void showCreateAccount() throws IOException{
        navigationController.switchScreens("/views/fxml/SignUp.fxml");
    }


    /**
     * The doneLogin method displays the next screen (MainMenu).
     * @throws IOException
     */
    private void doneLogin() throws IOException{
        navigationController.switchScreens("/views/fxml/MainMenu.fxml");
    }

    /**
     * The createAccount method displays the create account screen
     * 
     * @throws IOException 
     */
    public void createAccount() throws IOException{

        String[] credentials = {name.getText().toString(), email.getText().toString(), username.getText().toString(), password.getText().toString()};
        
        int success = accountController.login(credentials);

        if (success != 0){
            showErrMessage(success);
        } else {
            doneNewAccount();
        }

    }

    /**
     * The doneNewAccount method will display the placement test
     * screen (the next logical screen to be displayed)
     * 
     * @throws IOException
     */
    private void doneNewAccount() throws IOException{
        navigationController.switchScreens("/views/fxml/PlacementView.fxml");
    }

    /**
     * The showErrMessage method is responsible for returning the 
     * appropriate message when an error occurs during login.
     * 
     * @param errorNum an error code for the error that occurred in creating an account or logging in
     */
    private void showErrMessage(int errorNum){
        if(errorNum == 1){
            errorMessage.setText("This account does not exist.");
        } else if (errorNum == 2) {
            errorMessage.setText("Incorrect Password.");
        } else if(errorNum == 3){
            errorMessage.setText("Username already in use.");
        } else if (errorNum == 4){
            errorMessage.setText("Email is already in use.");
        } else if (errorNum == 5){
            errorMessage.setText("Ensure all fields are filled.");
        }
    }
}
