using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class User_ChatBots : System.Web.UI.Page
{
    // Class to hold chat messages
    public class ChatMessage
    {
        public string Question { get; set; }
        public string Answer { get; set; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Initialize empty chat history
            Session["ChatHistory"] = new List<ChatMessage>();
            pnlWelcome.Visible = true;
        }
        else
        {
            // Bind chat history on postback
            BindChatHistory();
        }
    }

    protected void btnAsk_Click(object sender, EventArgs e)
    {
        string userQuestion = txtQuestion.Text.Trim();

        if (string.IsNullOrEmpty(userQuestion))
        {
            return;
        }

        // Get answer from database
        string answer = GetAnswerFromDB(userQuestion.ToLower());

        if (string.IsNullOrEmpty(answer))
        {
            answer = "Sorry, I don't have an answer for that. Please try asking something else about pet care!";
        }

        // Add to chat history
        List<ChatMessage> chatHistory = Session["ChatHistory"] as List<ChatMessage>;
        if (chatHistory == null)
        {
            chatHistory = new List<ChatMessage>();
        }

        chatHistory.Add(new ChatMessage
        {
            Question = userQuestion,
            Answer = answer
        });

        Session["ChatHistory"] = chatHistory;

        // Clear the textbox
        txtQuestion.Text = string.Empty;

        // Bind the updated chat history
        BindChatHistory();
    }

    private void BindChatHistory()
    {
        List<ChatMessage> chatHistory = Session["ChatHistory"] as List<ChatMessage>;

        if (chatHistory != null && chatHistory.Count > 0)
        {
            rptChatHistory.DataSource = chatHistory;
            rptChatHistory.DataBind();
            pnlWelcome.Visible = false;
        }
        else
        {
            rptChatHistory.DataSource = null;
            rptChatHistory.DataBind();
            pnlWelcome.Visible = true;
        }
    }

    private string GetAnswerFromDB(string question)
    {
        string answer = null;
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT TOP 1 Answer FROM ChatBotQA WHERE LOWER(Question) = @Question";

            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Question", question);
                conn.Open();
                var result = cmd.ExecuteScalar();

                if (result != null)
                {
                    answer = result.ToString();
                }
            }
        }

        return answer;
    }
}