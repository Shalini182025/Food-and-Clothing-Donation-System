 //Import necessary packages
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Vector;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// Ensure you import the correct package for your DbConnection class
import Connection.DbConnection;
import java.sql.ResultSet;
import java.util.Arrays;

@WebServlet(urlPatterns = {"/user_review2"})
public class user_review2 extends HttpServlet {

    private static final long serialVersionUID = 1L;

    String sent = "";
     public static String[] stopWordsofwordnet = {
"without",  "unless", "due", "also", "must", "might",  "]", "[", "}", "{", "<", ">", "?", "\"", "\\", "/", ")", "(", "will", "may", "can", "much", "every", "the", "in", "other", "this", "the", "many", "any", "an", "or", "for", "in", "an", "an ", "is", "a", "about", "above", "after", "again", "against", "all", "am", "an", "and", "any", "are", "aren't", "as", "at", "be", "because", "been", "before", "being", "below", "between", "both", "but", "by", "can't", "could",
"couldn't", "did", "didn't", "do", "does", "doesn't", "doing", "don't", "down", "during", "each", "few", "for", "from", "further", "had", "hadn't", "has", "hasn't", "have", "haven't", "having",
"he", "he'd", "he'll", "he's", "her", "here", "here's", "hers", "herself", "him", "himself", "his", "how", "how's", "i ", " i", "i'd", "i'll", "i'm", "i've", "if", "in", "into", "is",
"isn't", "it", "it's", "its", "itself", "let's", "me", "more", "most", "mustn't", "my", "myself", "no", "nor", "of", "off", "on", "once", "only", "ought", "our", "ours", "ourselves",
"out", "over", "own", "same", "shan't", "she", "she'd", "she'll", "she's", "should", "shouldn't", "so", "some", "such", "than",
"that", "that's", "their", "theirs", "them", "themselves", "then", "there", "there's", "these", "they", "they'd", "they'll", "they're", "they've",
"this", "those", "through", "to", "too", "under", "until", "up",  "was", "wasn't", "we", "we'd", "we'll", "we're", "we've",
"were", "weren't", "what", "what's", "when", "when's", "where", "where's", "which", "while", "who", "who's", "whom",
"why", "why's", "with", "won't", "would", "wouldn't", "you", "you'd", "you'll", "you're", "you've", "your", "yours",
"Without", "See", "Unless", "Due", "Also", "Must", "Might",  "Will", "May", "Can", "Much", "Every", "The", "In", "Other", "This", "The", "Many", "Any", "An", "Or", "For", "In", "An", "An ", "Is", "A", "About", "Above", "After", "Again", "Against", "All", "Am", "An", "And", "Any", "Are", "Aren't", "As", "At", "Be", "Because", "Been", "Before", "Being", "Below", "Between", "Both", "But", "By", "Can't", "Could",
"Couldn't", "Did", "Didn't", "Do", "Does", "Doesn't", "Doing", "Don't", "Down", "During", "Each", "Few", "For", "From", "Further", "Had", "Hadn't", "Has", "Hasn't", "Have", "Haven't", "Having",
"He", "He'd", "He'll", "He's", "Her", "Here", "Here's", "Hers", "Herself", "Him", "Himself", "His", "How", "How's", "I ", " I", "I'd", "I'll", "I'm", "I've", "If", "In", "Into", "Is",
"Isn't", "It", "It's", "Its", "Itself", "Let's", "Me", "More", "Most", "Mustn't", "My", "Myself", "No", "Nor",  "Of", "Off", "On", "Once", "Only", "Ought", "Our", "Ours", "Ourselves",
"Out", "Over", "Own", "Same", "Shan't", "She", "She'd", "She'll", "She's", "Should", "Shouldn't", "So", "Some", "Such", "Than",
"That", "That's", "Their", "Theirs", "Them", "Themselves", "Then", "There", "There's", "These", "They", "They'd", "They'll", "They're", "They've",
"This", "Those", "Through", "To", "Too", "Under", "Until", "Up",  "Was", "Wasn't", "We", "We'd", "We'll", "We're", "We've",
"Were", "Weren't", "What", "What's", "When", "When's", "Where", "Where's", "Which", "While", "Who", "Who's", "Whom",
"Why", "Why's", "With", "Won't", "Would", "Wouldn't", "You", "You'd", "You'll", "You're", "You've", "Your", "Yours", "Yourself", "Yourselves"
     };

   
    public static ArrayList<String> wordsList = new ArrayList<String>();

    private String pathToSWN = resolveSentimentDictionary();
    
    private static String resolveSentimentDictionary() {
        String configured = System.getProperty("SENTIWORDNET_PATH");
        if (configured == null || configured.trim().isEmpty()) {
            configured = System.getenv("SENTIWORDNET_PATH");
        }
        if (configured != null && new java.io.File(configured).isFile()) {
            return configured;
        }

        java.io.File[] candidates = {
            new java.io.File("SentiWordNet_3.0.0_20130122.txt"),
            new java.io.File("web/SentiWordNet_3.0.0_20130122.txt"),
            new java.io.File("C:\\food_wastage(full)\\food_wastage(full)\\SentiWordNet_3.0.0_20130122.txt")
        };
        for (java.io.File candidate : candidates) {
            if (candidate.isFile()) {
                return candidate.getAbsolutePath();
            }
        }
        return "SentiWordNet_3.0.0_20130122.txt";
    }
    private HashMap<String, Double> _dict;
    ArrayList<String> positiveWords = new ArrayList<String>();
    ArrayList<String> negativeWords = new ArrayList<String>();
    ArrayList<String> neutralWords = new ArrayList<String>();

    public user_review2() {
        _dict = new HashMap<String, Double>();

        HashMap<String, Vector<Double>> _temp = new HashMap<String, Vector<Double>>();

        try {
            BufferedReader csv = new BufferedReader(new FileReader(pathToSWN));
            String line;
            while ((line = csv.readLine()) != null) {
                String[] data = line.split("\t");
                if (data.length < 5) continue;

                Double score = Double.parseDouble(data[2]) - Double.parseDouble(data[3]);
                String[] words = data[4].split(" ");
                for (String w : words) {
                    String[] w_n = w.split("#");
                    if (w_n.length < 2) continue;

                    w_n[0] += "#" + data[0];
                    int index = Integer.parseInt(w_n[1]) - 1;
                    Vector<Double> v = _temp.get(w_n[0]);
                    if (v == null) {
                        v = new Vector<Double>();
                        _temp.put(w_n[0], v);
                    }

                    while (v.size() <= index) {
                        v.add(0.0);
                    }
                    v.set(index, score);
                }
            }
            csv.close();

            for (String word : _temp.keySet()) {
                Vector<Double> v = _temp.get(word);
                double score = 0.0;
                double sum = 0.0;
                for (int i = 0; i < v.size(); i++) {
                    score += ((double) 1 / (double) (i + 1)) * v.get(i);
                }
                for (int i = 1; i <= v.size(); i++) {
                    sum += (double) 1 / (double) i;
                }
                score /= sum;
                _dict.put(word, score);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private double extract(String word) {
        double total = 0.0;
        for (String pos : new String[] {"#n", "#a", "#r", "#v"}) {
            Double score = _dict.get(word + pos);
            if (score != null) {
                total += score;
            }
        }
        return total;
    }

    // Method to convert list to a comma-separated string
    private String listToString(ArrayList<String> list) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            sb.append(list.get(i));
            if (i < list.size() - 1) {
                sb.append(",");
            }
        }
        return sb.toString();
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Retrieve parameters
      
        String sentence = request.getParameter("sentence");
         String id = request.getParameter("id");
       

        // Debug output: Print all parameters
        Enumeration<String> parameterNames = request.getParameterNames();
        while (parameterNames.hasMoreElements()) {
            String paramName = parameterNames.nextElement();
            String[] paramValues = request.getParameterValues(paramName);
            for (String paramValue : paramValues) {
                System.out.println(paramName + ": " + paramValue);
            }
        }

        // Ensure parameters are not null
        if ( sentence == null) {
            out.println("Missing parameters: ");
           
            
            
            if (sentence == null) out.println("sentence");
            return;
        }

        Double totalScore = 0.0;
        Double positiveScore = 0.0;
        Double negativeScore = 0.0;
        Double neutralScore = 0.0;

        // Remove special characters and stop words
        String[] sentenceWords = sentence.replaceAll("([^a-zA-Z\\s])", "").split("\\s+");
        wordsList.addAll(Arrays.asList(sentenceWords));
        ArrayList<String> stopWordsList = new ArrayList<String>(Arrays.asList(stopWordsofwordnet));
        wordsList.removeAll(stopWordsList);

        // Calculate sentiment score
        try {
            for (String word : wordsList) {
                double score = extract(word);
                totalScore += score;
                if (score > 0.0) {
                    positiveWords.add(word); // Positive word
                    positiveScore += score;
                } else if (score < 0.0) {
                    negativeWords.add(word); // Negative word
                    negativeScore += score;
                } else {
                    neutralWords.add(word); // Neutral word
                    neutralScore += score;
                }
            }
        } catch (Exception e) {
            out.println("Error in sentiment analysis: " + e);
        }

        // Collect words into strings for database storage
        String s1 = listToString(positiveWords);
        String s2 = listToString(negativeWords);
        String s3 = listToString(neutralWords);
try (Connection con = DbConnection.openConnection()) {

            // Check duplicate review
            String checkQuery = "SELECT * FROM user_review2 WHERE allocated_id=?";
            PreparedStatement checkStmt = con.prepareStatement(checkQuery);
            checkStmt.setString(1, id);
            ResultSet rs = checkStmt.executeQuery();
            if (rs.next()) {
                request.getSession().setAttribute("msg", "You already gave a review!");
                response.sendRedirect("review_user.jsp");
                return;
            }
        // Database connection and insertion
        
            String query = "INSERT INTO user_review2 ( sentence, date, totalScore, s1, s2,  positiveWords, negativeWords,  s3, positiveScore, negativeScore, neutralScore,allocated_id) "
                         + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,? )";
            PreparedStatement pstmt = con.prepareStatement(query);
          
            pstmt.setString(1, sentence);
            pstmt.setTimestamp(2, new java.sql.Timestamp(new java.util.Date().getTime()));
            pstmt.setDouble(3, totalScore);
            pstmt.setString(4, s1);
            pstmt.setString(5, s2);
          
            pstmt.setString(6, positiveWords.toString());
           
            pstmt.setString(7, negativeWords.toString());
          
            pstmt.setString(8, s3);
            pstmt.setDouble(9, positiveScore);
            pstmt.setDouble(10, negativeScore);
            pstmt.setDouble(11, neutralScore);
            pstmt.setString(12, id);

            pstmt.executeUpdate();
             request.getSession().setAttribute("msg", "Review submitted successfully!");
      response.sendRedirect("review_usercloth.jsp");
        } catch (Exception e) {
            out.println("Error in database operation: " + e);
        } finally {
            // Clear lists for the next request
            wordsList.clear();
            positiveWords.clear();
            negativeWords.clear();
            neutralWords.clear();
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "User review servlet with sentiment analysis.";
    }
}