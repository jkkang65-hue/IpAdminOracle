package ipadmin;

import ipadmin.dao.IpAdminDAO;
import ipadmin.log.LogFlag;
import ipadmin.mabatis.MyBatisConnectionFactory;
import ipadmin.vo.IpDataVO;
import ipadmin.vo.JqGridDataVO;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
//import java.util.ArrayList;
//import java.util.HashMap;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse; 

import org.apache.log4j.Logger;

/**
 * Servlet implementation class LoadJsonDataServlet
 */
public class LoadJsonDataServlet extends HttpServlet
{
	List<IpDataVO>	ipDataVOList;
	
	static final Logger log = Logger.getLogger("LoadJsonDataServlet.class");
	
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoadJsonDataServlet() {
    	log.info("### LoadJsonDataServlet() Called...###");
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
		HashMap<String, Object> paramMap = new HashMap<String, Object>();

		paramMap.put("sidx", request.getParameter("sidx"));
		paramMap.put("sord", request.getParameter("sord").toUpperCase());
		paramMap.put("searchItem", request.getParameter("searchItem"));
		paramMap.put("searchOption", request.getParameter("searchOption"));
		paramMap.put("searchWord", request.getParameter("searchWord"));
		
		int pageNo		= Integer.parseInt(request.getParameter("page"));
		int pageLimit	= Integer.parseInt(request.getParameter("rows"));
		
		if (LogFlag.getFlag())
			System.out.printf("Debug> ### (String)paramMap.get(\"searchItem\") = [%s]\n", (String)paramMap.get("searchItem"));
		
		IpAdminDAO ipAdminDAO = new IpAdminDAO(MyBatisConnectionFactory.getSession());
		
		int currentPageNumber	= pageNo;
		int totalRecords		= 0;
		int totalPages			= 0;

// 		@In case of MySQL		
//		int limitFrom	= pageLimit * pageNo - pageLimit;		// 10 * 2 - 10 = 10
//      int limitEnd	= pageLimit;

		//@ In case of Oracle
		int limitFrom	= pageLimit * pageNo - pageLimit + 1;	// 10 * 2 - 10 = 10
        int limitEnd	= limitFrom + pageLimit - 1;
        
		paramMap.put("from", limitFrom);
		paramMap.put("to", limitEnd);	

        if (((String)paramMap.get("searchItem")).equals("ipAddressUnused")) {
        	if (LogFlag.getFlag())
        		System.out.println("Debug> searchItem = ipAddressUnUsed");
	       	
        	paramMap.put("searchItem", "ip_address");
        	
        	try {
				ipAdminDAO.setUnusedList(request.getParameter("searchWord"));
			} catch (Exception e) {
				e.printStackTrace();
			}

        	try {
				ipDataVOList = ipAdminDAO.getSelectUnusedList(paramMap);
			} catch (Exception e) {
				e.printStackTrace();
			}
	       	
			if (LogFlag.getFlag())
				System.out.println("Debug> ## ipDataVOList : " + ipDataVOList);
	       	
        	for (IpDataVO ipData : ipDataVOList) {
        		totalRecords = ipData.getTotalRows();
        		
        		if (LogFlag.getFlag())
        			System.out.println("Debug> totalRecords : " + ipData.getTotalRows());
        		
        		break;
    		}
	       	
        	totalPages = totalRecords / pageLimit;
        	
        	if (totalRecords % pageLimit != 0)
    			totalPages++;
       }        
        else {
        	ipDataVOList = ipAdminDAO.getSelectList(paramMap);
        	
        	if (LogFlag.getFlag())
        		System.out.println("Debug> ipDataVOList.size() : " + ipDataVOList.size());
        	
        	for (IpDataVO ipData : ipDataVOList) {
        		totalRecords = ipData.getTotalRows();
        		
        		if (LogFlag.getFlag())
        			System.out.println("Debug> totalRecords : " + ipData.getTotalRows());
        		
        		break;
    		}
        	 
        	totalPages = totalRecords / pageLimit;
    		
        	if (totalRecords % pageLimit != 0)
        		totalPages++;
        	
        	if (LogFlag.getFlag())
    			System.out.println("Debug> doPost() list : " + ipDataVOList);
        }
      
        JqGridDataVO<IpDataVO> jqGridData = new JqGridDataVO<IpDataVO>(totalPages,
														currentPageNumber,
														totalRecords,
														ipDataVOList);
		
        if (LogFlag.getFlag())
        	System.out.println("Debug> Grid Data : " + jqGridData.getJsonString());

		response.setContentType("text/html; charset=EUC-KR");
		
		PrintWriter out = response.getWriter();
		out.print(jqGridData.getJsonString());
	}
}