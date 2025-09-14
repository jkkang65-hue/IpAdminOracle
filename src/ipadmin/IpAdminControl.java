package ipadmin;

import ipadmin.dao.IpAdminDAO;
import ipadmin.log.LogFlag;
import ipadmin.mabatis.MyBatisConnectionFactory;
import ipadmin.vo.IpDataVO;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.apache.log4j.Logger;

/**
 * Servlet implementation class IpEdit
 */
public class IpAdminControl extends HttpServlet
{
	IpDataVO	ipDataVO;
	String		oper;
	
	static Logger log = Logger.getLogger("IpAdminControl.class");
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public IpAdminControl() {
    	ipDataVO = null;
    }

	/**
	 * @return the oper
	 */
	public String getOper() {
		return oper;
	}

	/**
	 * @param oper the oper to set
	 */
	public void setOper(String oper) {
		this.oper = oper;
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
												throws ServletException, IOException {
		log.info("IpAdminControl.doPost() called...");
		
		if (LogFlag.getFlag())
			System.out.println("Debug>   ### Edit ###   ");
		
		setOper(request.getParameter("oper"));

		if (LogFlag.getFlag()) {
			System.out.println("Debug> oper = " + getOper());
			System.out.println("Debug> id = " + request.getParameter("id"));
			System.out.println("Debug> ipAddress = " + request.getParameter("ipAddress"));
			System.out.println("Debug> ipGroup = " + request.getParameter("ipGroup"));
			System.out.println("Debug> buildingName = " + request.getParameter("buildingName"));
			System.out.println("Debug> story = " + request.getParameter("story"));
			System.out.println("Debug> roomNumber = " + request.getParameter("roomNumber"));
			System.out.println("Debug> userName = " + request.getParameter("userName"));
			System.out.println("Debug> telephone = " + request.getParameter("telephone"));
			System.out.println("Debug> crDate = " + request.getParameter("crDate"));
			System.out.println("Debug> chDate = " + request.getParameter("chDate"));
		}
		
		IpAdminDAO ipAdminDAO = new IpAdminDAO(MyBatisConnectionFactory.getSession());
		
		if (getOper().equals("edit")) {
			ipDataVO = new IpDataVO(request.getParameter("ipAddress"),
								request.getParameter("ipGroup"),
								request.getParameter("buildingName"),
								Integer.parseInt(request.getParameter("story")),
								request.getParameter("roomNumber"),
								request.getParameter("userName"),
								request.getParameter("telephone"),
								request.getParameter("crDate"),
								request.getParameter("chDate"),
								0,
								0);
	
			String key = request.getParameter("ipAddress");
			
			if (ipAdminDAO.updateDB(ipDataVO, key) == 0) {
				if (LogFlag.getFlag())
					System.out.println("Debug> Update Error!!!");
			}
		}
		else if (getOper().equals("add")) {
			ipDataVO = new IpDataVO(request.getParameter("ipAddress"),
								request.getParameter("ipGroup"),
								request.getParameter("buildingName"),
								Integer.parseInt(request.getParameter("story")),
								request.getParameter("roomNumber"),
								request.getParameter("userName"),
								request.getParameter("telephone"),
								request.getParameter("crDate"),
								request.getParameter("chDate"),
								0,
								0);
	
			if (ipAdminDAO.insertDB(ipDataVO) == 0) {
				if (LogFlag.getFlag())
					System.out.println("Debug> Insert Error!!!");
			}
		}		
		else if (getOper().equals("del")) {
			ipDataVO = new IpDataVO();
			
			String key = request.getParameter("ipAddress");
			String[] keyArray = key.split(",");
			
			for (int i=0; i<keyArray.length; i++) {
				if (LogFlag.getFlag())
					System.out.printf("Debug> keyArray[%d] = %s\n", i, keyArray[i].toString());
				
				ipDataVO.setIpAddress(keyArray[i].toString());
				
				if (LogFlag.getFlag())
					System.out.printf("\n\nDebug> ipAddress = %s\n\n", ipDataVO.getIpAddress());
				
				if (ipAdminDAO.deleteDB(keyArray[i].toString()) == 0) {
					if (LogFlag.getFlag())
						System.out.println("Debug> Delete Error!!!");
				}
			}
		}
	}
}