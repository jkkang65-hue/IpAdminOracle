package ipadmin;

import ipadmin.dao.IpAdminDAO;
import ipadmin.log.LogFlag;
import ipadmin.mabatis.MyBatisConnectionFactory;
import ipadmin.vo.IpDataVO;
import ipadmin.vo.JqGridDataVO;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse; 

import org.apache.log4j.Logger;

/**
 * Servlet implementation class LoadJsonDataServlet
 */
public class LoadJsonDataServlet2 extends HttpServlet
{
	List<IpDataVO>	ipDataVOList;
	
	static final Logger log = Logger.getLogger("LoadJsonDataServlet.class");
	
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoadJsonDataServlet2() {
        // TODO Auto-generated constructor stub
    	
    	log.info("### LoadJsonDataServlet() Called...###");
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
												throws ServletException, IOException {
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
												throws ServletException, IOException {
		int pageNo		= Integer.parseInt(request.getParameter("page"));
		int pageLimit	= Integer.parseInt(request.getParameter("rows"));
		String sidx		= request.getParameter("sidx");					// get index row
		String sord		= request.getParameter("sord").toUpperCase();	// get the direction
		
		String searchItem = request.getParameter("searchItem");
		String searchOption = request.getParameter("searchOption");
		String searchWord = request.getParameter("searchWord");
		
		log.info("searchItem : " + searchItem);
		log.info("searchOption : " + searchOption);
		log.info("searchWord : " + searchWord);
		
		if (searchItem != null) {
			if (searchItem.equals("ipAddress"))
				searchItem = "ip_address";
			else if (searchItem.equals("ipGroup")) {
				searchItem = "ip_group";
				searchOption = "equals";
			}
			else if (searchItem.equals("buildingName")) {
				searchItem = "building";
				searchOption = "equals";
			}
			else if (searchItem.equals("userName"))
				//searchItem = "user_name";
				searchItem = "\"USER\"";
			else if (searchItem.equals("roomNumber"))
				searchItem = "room";
		}
		
		IpAdminDAO ipAdminDAO = new IpAdminDAO(MyBatisConnectionFactory.getSession());
		
		log.info(String.format("pageNo = %s, pageLimit = %s, sidx = %s, sord = %s, searchItem = %s, searchOption = %s, searchWord = %s",
										request.getParameter("page"),
										request.getParameter("rows"),
										request.getParameter("sidx"),
										request.getParameter("sord"),
										searchItem,
										searchOption,
										searchWord));
		
		int currentPageNumber = pageNo;
		int totalNumberOfRecords;
		int totalNumberOfPages;

/* If MySQL		
		int limitFrom	= pageLimit * pageNo - pageLimit;		// 10 * 2 - 10 = 10
        int limitEnd	= pageLimit;
*/
		int limitFrom	= pageLimit * pageNo - pageLimit + 1;	// 10 * 2 - 10 = 10
        int limitEnd	= limitFrom + pageLimit - 1;

        if ("ipAddressUnused".equals(searchItem)) {
        	if (LogFlag.getFlag())
        		System.out.println("Debug> searchItem = ipAddressUnUsed");
	       	
	       	searchItem = "ip_address";
	       	searchOption = "equals";
	       	
	       	ipAdminDAO.setUnUsedListDbSearch(searchItem, searchOption, searchWord, limitFrom, limitEnd);
	       	ipDataVOList = ipAdminDAO.getUnUsedListDbSearch(searchItem, searchOption, searchWord, limitFrom, limitEnd);
	       	
	       	//System.out.printf("debug> ## count = %d\n", count);
	       	//log.info("## totalNumberOfRecords = " + ipAdminDAO.getnTotalRecords());
	       	
        	totalNumberOfRecords = ipAdminDAO.selectUnUsedListTotalRows();
        	totalNumberOfPages = totalNumberOfRecords / pageLimit;
        	
        	if (totalNumberOfRecords % pageLimit != 0)
    			totalNumberOfPages++;
       }        
        else {
            totalNumberOfRecords = ipAdminDAO.selectTotalRows(searchItem, searchOption, searchWord);
        	totalNumberOfPages = totalNumberOfRecords / pageLimit;
        		
        	if (totalNumberOfRecords % pageLimit != 0)
        		totalNumberOfPages++;
    		
    		log.info("total records : " + totalNumberOfRecords);
        	log.info("total pages : " + totalNumberOfPages);
    		
        	ipDataVOList = ipAdminDAO.getListDbSearch(sidx, sord, searchItem, searchOption, searchWord, limitFrom, limitEnd);
        	
        	if (LogFlag.getFlag())
    			System.out.println("debug> doPost() list : " + ipDataVOList);
        }
      
        JqGridDataVO<IpDataVO> jqGridData = new JqGridDataVO<IpDataVO>(totalNumberOfPages,
														currentPageNumber,
														totalNumberOfRecords,
														ipDataVOList);
		
        if (LogFlag.getFlag())
        	System.out.println("debug> Grid Data : " + jqGridData.getJsonString());

		response.setContentType("text/html; charset=EUC-KR");
		
		PrintWriter out = response.getWriter();
		out.print(jqGridData.getJsonString());
	}
}