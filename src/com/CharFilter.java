package com;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;

/**
 * Servlet Filter implementation class CharFilter
 */
@WebFilter(filterName="CharFilter", urlPatterns="/*")
public class CharFilter implements Filter {

    public CharFilter() {
        // TODO Auto-generated constructor stub
    }

    public void destroy() {
        // TODO Auto-generated method stub
    }

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");

        String content = request.getParameter("content");
        if (content != null) {
            if (content.indexOf("I LOVE YOU") == -1) {
                chain.doFilter(request, response);
            } else {
                response.setContentType("text/html;charset=UTF-8");
                response.getWriter().println("内容含有非法字符，请求被拦截！");
            }
        } else {
            chain.doFilter(request, response);
        }
    }

    public void init(FilterConfig fConfig) throws ServletException {
        // TODO Auto-generated method stub
    }
}
