package controllers;

import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import models.User;

/**
 * AccountController is responsible working with models, views, and database that
 * affect a user's account.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class AccountController {

    public static User user;

    /**
     * The login method faciliates a user logging in.
     * Checks to make sure the user exists when logging in.
     * 
     * @param userInfoFromLogin the user's login information in the form of a list of strings
     * @return an int that indicates a successful login or an appropriate error code
     */
    public int login(String [] userInfoFromLogin){
        
        try(
            //Open connection to database and initialize statement
            Connection connection = DriverManager.getConnection("jdbc:sqlite:primavista.db");
            Statement statement = connection.createStatement();
        )
        {
            //If the length of the array is 2, it means they logged in
            if (userInfoFromLogin.length == 2){
                
                String inputUsername = userInfoFromLogin[0];
                String inputPassword = userInfoFromLogin[1];
                String query = "SELECT * FROM USERS" + " WHERE username = ?";
                PreparedStatement prepared = connection.prepareStatement(query);
                prepared.setString(1, inputUsername);
                //Select the user with that username and password from the USERS table
                ResultSet rs = prepared.executeQuery();
                if (rs.getString("username") == null){ 
                    //If the username doesn't exist in the database
                    return 1;
                } else if (!rs.getString("password").equals(inputPassword)){ 
                    //If username is found but password doesn't match
                    return 2;
                } else { //Logged in
                    //Get the user info from the database and set as user
                    user = new User(rs.getString("username"), rs.getString("password"), rs.getString("name"), rs.getString("email"), rs.getString("rank"), rs.getInt("streak"), rs.getInt("points"), rs.getInt("maxLevel"), rs.getDate("lastLogin"));
                    //Close so the database can updated further
                    rs.close(); 
                    prepared.close();
                    //Check if their streak should be updated
                    Date currDate = new Date(System.currentTimeMillis());
                    Date oldDate = user.getLastLogin();
                    long dayDifference = Math.abs(oldDate.getTime() - currDate.getTime()) / (1000 * 60 * 60 * 24);

                    if (dayDifference > 1){
                        //Reset streak to 1
                        user.updateStreak(1, currDate);
                        updateStreakDb();
                    } else if (dayDifference == 1){
                        //Update Streak by one
                        user.updateStreak(2, currDate);
                        updateStreakDb();
                    }
                }
            } else { //Creating a new account
                String inputEmail = userInfoFromLogin[1];
                String inputUsername = userInfoFromLogin[2];
                String query = "SELECT * FROM USERS" + " WHERE username = ? or email = ?";
                PreparedStatement prepared = connection.prepareStatement(query);
                prepared.setString(1, inputUsername);
                prepared.setString(2, inputEmail);
                ResultSet rs = prepared.executeQuery();
                if (inputEmail.equals("") || inputUsername.equals("") || userInfoFromLogin[0].equals("") || userInfoFromLogin[3].equals("")){
                    return 5;
                } else if (rs.getString("username") != null){ //Username already in use
                    if(rs.getString("username").equals(inputUsername)){
                        return 3; 
                    } else if (rs.getString("email").equals(inputEmail)){
                        return 4;
                    }
                } else if((rs.getString("email") == null && rs.getString("username") == null)) {
                    user = new User(userInfoFromLogin[2], userInfoFromLogin[3], userInfoFromLogin[0], userInfoFromLogin[1], "Beginner", 1, 0, 1, new Date(System.currentTimeMillis()));
                    addNewUserAccount();
                }
                rs.close();
                prepared.close();
            }

            //Close connection and statement
            statement.close();
            connection.close();
            
        } catch (Exception e){
            e.printStackTrace();
        }
        return 0; //Login or acc created successfully
    }

    /**
     * The updateAccount method updates the user's account
     * with a new maximum level and rank.
     * 
     * @param newMax the new maximum level achieved
     * @param newRank the new ranking achieved
     */
    public static void updateAccount(int newMax, String newRank){
        try(
            //Open connection to database and initialize statement
            Connection connection = DriverManager.getConnection("jdbc:sqlite:primavista.db");
            Statement statement = connection.createStatement();
        )
        {
            //Updates the user's max level to the new max level and rank
            String query = "UPDATE USERS SET maxLevel = ?, rank = ? WHERE username = ?";
            PreparedStatement prepared = connection.prepareStatement(query);
            prepared.setInt(1, newMax);
            prepared.setString(2, newRank);
            prepared.setString(3, user.getUsername());
            prepared.executeUpdate();
            //Add the user's data to the database
            prepared.close();
            statement.close();
            connection.close();

        } catch (Exception e){
            e.printStackTrace();
        }
    }

    /**
     * The updateStreakDb method will update the user's streak in the database.
     */
    private void updateStreakDb(){
        try(
            //Open connection to database and initialize statement
            Connection connection = DriverManager.getConnection("jdbc:sqlite:primavista.db");
            Statement statement = connection.createStatement();
        )
        {
            //Updates the user's max level to the new max level and rank
            String query = "UPDATE USERS SET streak = ?, lastLogin = ? WHERE username = ?";
            PreparedStatement prepared = connection.prepareStatement(query);
            prepared.setInt(1, (user.getStreak()));
            prepared.setDate(2, user.getLastLogin());
            prepared.setString(3, user.getUsername());
            prepared.executeUpdate();
            //Add the user's data to the database
            prepared.close();
            statement.close();
            connection.close();

        } catch (Exception e){
            e.printStackTrace();
        }
    }

    /**
     * The updatePoints method will update the amount of points
     * that are attributed to a user.
     */
    public static void updatePoints(){
        try(
            //Open connection to database and initialize statement
            Connection connection = DriverManager.getConnection("jdbc:sqlite:primavista.db");
            Statement statement = connection.createStatement();
        )
        {
            //Updates the user's max level to the new max level and rank
            String query = "UPDATE USERS SET points = ? WHERE username = ?";
            PreparedStatement prepared = connection.prepareStatement(query);
            prepared.setInt(1, (user.getPoints()));
            prepared.setString(2, user.getUsername());
            prepared.executeUpdate();
            //Add the user's data to the database
            prepared.close();
            statement.close();
            connection.close();

        } catch (Exception e){
            e.printStackTrace();
        }
    }
    

    /**
     * Adds a new user to the database once they've created an account.
     * 
     * @param user New user to be added to the database
     */
    private void addNewUserAccount(){
        try(
            //Open connection to database and initialize statement
            Connection connection = DriverManager.getConnection("jdbc:sqlite:primavista.db");
            Statement statement = connection.createStatement();
        )
        {
            //Put the user's data into the proper order to add to the database
            String update = "INSERT INTO USERS VALUES ( ? , ? , ? , ? , ? , ? , ? , ? , ? )";
            PreparedStatement prepared = connection.prepareStatement(update);
            prepared.setString(1, user.getUsername());
            prepared.setString(2, user.getPassword());
            prepared.setString(3, user.getName());
            prepared.setString(4, user.getEmail());
            prepared.setString(5, user.getRank());
            prepared.setInt(6, user.getStreak());
            prepared.setInt(7, user.getPoints());
            prepared.setInt(8, user.getMaxLevel());
            prepared.setDate(9,  user.getLastLogin());
            prepared.executeUpdate();
            //Add the user's data to the database
            prepared.close();
            statement.close();
            connection.close();

        } catch (Exception e){
            e.printStackTrace();
        }
    }

}
