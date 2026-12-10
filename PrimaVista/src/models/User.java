package models;

import java.sql.Date;

/**
 * User class that represents a user's account & its associated information.
 * 
 * @author Group 3: Jamie Chisholm, Kenzie MacIntyre, Jasmine Schaus, Lauren Smith, and Tegan Warren
 * @version December 2nd, 2024
 */
public class User {

    private String username;
    private String password;
    private String name;
    private String email;
    private String rank;
    private int streak;
    private int points;
    private int maxLevel;
    private Date lastLogin;

    /**
     * Constructor for a User.
     * Assigns their values based on information gathered from them creating an account.
     * 
     * @param username The User's username.
     * @param password The User's password.
     * @param name The User's name.
     * @param email The User's email.
     * @param rank The User's rank in the application.
     * @param streak The User's daily streak.
     * @param points The User's total sum of points.
     * @param maxLevel The maximum playable level the User can play.
     */
    public User(String username, String password, String name, String email, String rank, int streak, int points, int maxLevel, Date lastLogin){
        this.username = username;
        this.password = password;
        this.name = name;
        this.email = email;
        this.rank = rank;
        this.streak = streak;
        this.points = points;
        this.maxLevel = maxLevel;
        this.lastLogin = lastLogin;
    }

    /**
     * The getUsername method returns the current user's username.
     * 
     * @return User's username
     */
    public String getUsername(){
        return username;
    }

    /**
     * The getPassword method returns the current user's password.
     * 
     * @return User's password
     */
    public String getPassword(){
        return password;
    }

    /**
     * The getName method returns the current user's name.
     * 
     * @return User's name
     */
    public String getName(){
        return name;
    }

    /**
     * The getStreak method returns the current user's daily streak.
     * 
     * @return User's current daily streak
     */
    public int getStreak(){
        return streak;
    }

    /**
     * The updateStreak method updates the user's daily streak.
     * 
     * @param newStreak the new value we want the book
     * @param newLoginDate the newest last login date
     */
    public void updateStreak(int newStreak, Date newLoginDate){
        if (newStreak == 1){
            //Resets streak to 1
            streak = newStreak;
        } else {
            //Increment streak by 1
            streak++;
        }
        lastLogin = newLoginDate;
    }

    /**
     * The getRank method returns the user's current rank.
     * 
     * @return The user's current rank
     */
    public String getRank(){
        return rank;
    }

    /**
     * The setRank method updates the user's rank to the
     * new rank provided.
     * 
     * @param newRank User's new rank.
     */
    public void setRank(String newRank){
        rank = newRank;
    }

    /**
     * The getPoints method returns the user's current points.
     * 
     * @return The user's current points
     */
    public int getPoints(){
        return points;
    }

    /**
     * The setPoints method adds new points to the user's current points.
     * 
     * @param newPoints Points to add to the user's current points.
     */
    public void setPoints(int newPoints){
        points += newPoints;
    }

    /**
     * The getEmail method returns the user's email.
     * 
     * @return User's email
     */
    public String getEmail(){
        return email;
    }

    /**
     * The getMaxLevel method returns the highest unlocked/playable level for the user.
     * 
     * @return The maximum playable level for this user
     */
    public int getMaxLevel(){
        return maxLevel;
    }

    /**
     * The setMaxLevel method updates the highest playable level for 
     * the user (when a new level is unlocked for them).
     * 
     * @param newLevel The new highest playable level for the user.
     */
    public void setMaxLevel(int newLevel){
        maxLevel = newLevel;
    }

    /**
     * The getLastLogin method returns the date the user last logged into Prima Vista
     * 
     * @return last date the user logged in
     */
    public Date getLastLogin(){
        return lastLogin;
    }
 
}
