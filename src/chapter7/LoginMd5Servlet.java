package chapter7;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import chapter5.DBManager;

@WebServlet("/LoginMd5Servlet")
public class LoginMd5Servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        String md5Password = Md5.getMd5String(password);

        DBManager db = new DBManager();
        String sql = "select * from users where username='" + username
                + "' and passwords='" + md5Password + "'";
        ResultSet rs = db.getResult(sql);

        boolean success = false;
        String sex = "";
        String email = "";

        try {
            if (rs != null && rs.next()) {
                success = true;
                sex = rs.getString("sex");
                email = rs.getString("email");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        try {
            db.Release();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        out.println("<h1>用户登录结果</h1>");

        if (success) {
            out.println("<p>登录成功，欢迎你：" + username + "</p>");
            out.println("<p>性别：" + sex + "</p>");
            out.println("<p>E-mail：" + email + "</p>");
        } else {
            out.println("<p>用户名或密码错误！</p>");
        }

        out.println("<p><a href='login.jsp'>返回登录页</a></p>");
        out.close();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
