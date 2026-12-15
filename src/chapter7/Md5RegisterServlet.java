package chapter7;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import chapter5.DBManager;

@WebServlet("/Md5RegisterServlet")
public class Md5RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String password = request.getParameter("password");

        String md5Password = Md5.getMd5String(password);

        DBManager db = new DBManager();
        String sql = "insert into users(username,passwords) values('"
                + name + "','" + md5Password + "')";

        int row = db.executeSql(sql);
        try {
            db.Release();
        } catch (SQLException e) {
            e.printStackTrace();
        }

        out.println("<h1>用户注册结果</h1>");
        if (row > 0) {
            out.println("<p>注册成功！</p>");
            out.println("<p>数据库里保存的密码：" + md5Password + "</p>");
        } else {
            out.println("<p>注册失败，请看 Eclipse 控制台。</p>");
        }
        out.println("<p><a href='register_md5.jsp'>返回注册页</a></p>");
        out.close();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
