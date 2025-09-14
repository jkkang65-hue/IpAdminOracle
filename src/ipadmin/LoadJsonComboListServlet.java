package ipadmin;

import ipadmin.dao.IpAdminDAO;
import ipadmin.mabatis.MyBatisConnectionFactory;
import ipadmin.vo.ComboListDataVO;

import java.io.IOException;
import java.io.PrintWriter;

import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;
import org.json.simple.JSONValue;

/**
 * Servlet implementation class GetIpGroup
 */
@WebServlet("/LoadJsonComboListServlet.do")
public class LoadJsonComboListServlet extends HttpServlet {
	ComboListDataVO		comboListData;	
	
	static final Logger log = Logger.getLogger("LoadJsonComboListServlet.class");
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoadJsonComboListServlet() {
    	log.info("### LoadJsonComboListServlet() Called...###");
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		IpAdminDAO ipAdminDAO = new IpAdminDAO(MyBatisConnectionFactory.getSession());
		
		comboListData = new ComboListDataVO(ipAdminDAO.getIpGroupList(),
										ipAdminDAO.getBuildingNameList());
		
		Map<String, Object> map = new HashMap<String, Object>();
		
		map.put("IpGroup", comboListData.getIpGroupList());
		map.put("BuildingName", comboListData.getBuildingNameList());

		// Send to HTTP
		response.setContentType("text/html; charset=EUC-KR");
		
		PrintWriter out = response.getWriter();
		out.print(JSONValue.toJSONString(map));
	}
}