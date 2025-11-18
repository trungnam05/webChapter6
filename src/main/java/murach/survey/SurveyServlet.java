// Đặt tên package của bạn
package murach.survey;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet; // Cần import cái này

// Annotation @WebServlet("/survey") sẽ tự động map Servlet này
// với URL "survey" mà form của bạn đang gọi
@WebServlet("/survey")
public class SurveyServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. LẤY DỮ LIỆU TỪ FORM (từ request)
        // Dùng đúng các giá trị 'name' trong file HTML
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String birthDate = request.getParameter("birthDate");
        String heardFrom = request.getParameter("heardFrom");
        String contactMethod = request.getParameter("contactMethod");

        // Xử lý đặc biệt cho Checkbox (vì nếu không check, nó sẽ là null)
        String announcementsCD = request.getParameter("announcementsCD");
        if (announcementsCD == null) {
            announcementsCD = "No"; // Gán giá trị "No" nếu không được check
        } else {
            announcementsCD = "Yes"; // Gán "Yes" nếu được check (giá trị mặc định là "on")
        }

        String announcementsEmail = request.getParameter("announcementsEmail");
        if (announcementsEmail == null) {
            announcementsEmail = "No";
        } else {
            announcementsEmail = "Yes";
        }

        // 2. ĐẶT DỮ LIỆU VÀO "REQUEST SCOPE"
        // Đây là cách chúng ta "gửi" dữ liệu qua cho trang JSP
        request.setAttribute("firstName", firstName);
        request.setAttribute("lastName", lastName);
        request.setAttribute("email", email);
        request.setAttribute("birthDate", birthDate);
        request.setAttribute("heardFrom", heardFrom);
        request.setAttribute("contactMethod", contactMethod);
        request.setAttribute("announcementsCD", announcementsCD);
        request.setAttribute("announcementsEmail", announcementsEmail);
        
        // 3. CHUYỂN HƯỚNG SANG TRANG JSP
        // Chỉ định đường dẫn đến trang JSP (trang "cảm ơn" của bạn)
        String url = "/thanks.jsp";
        
        // Lấy bộ điều phối (dispatcher) và thực hiện chuyển tiếp (forward)
        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }
    
    // Bạn cũng nên có một hàm doGet để xử lý nếu người ta truy cập trực tiếp
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        // Đơn giản là gọi lại doPost
        doPost(request, response);
    }
}