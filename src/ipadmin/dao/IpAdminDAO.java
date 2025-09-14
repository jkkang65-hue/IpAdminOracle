package ipadmin.dao;

import java.util.HashMap;
import java.util.List;
import java.util.StringTokenizer;

import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.log4j.Logger;

import ipadmin.log.LogFlag;
import ipadmin.vo.BuildingNameDataVO;
import ipadmin.vo.IpDataVO;
import ipadmin.vo.IpGroupDataVO;

public class IpAdminDAO implements IpAdminDaoImpl
{
	SqlSessionFactory			sqlSessionFactory = null;
	static final Logger log =	Logger.getLogger("ipAdminDAO.class");
	
	public IpAdminDAO(SqlSessionFactory sqlSessionFactory) {
		this.sqlSessionFactory	= sqlSessionFactory;
	}

	@Override
	public List<IpDataVO> selectAll()
	{
		List<IpDataVO> list;	
		SqlSession session = sqlSessionFactory.openSession();
	
		try {
			list = session.selectList("IpDataVO.selectAll");
		} finally {
			if (LogFlag.getFlag())
				System.out.println("Debug> Success");
			
			session.close();
		}
		
		if (LogFlag.getFlag())
			System.out.println("selectAll() --> " + list);
		
		return list;
	}

	@Override
	public List<IpGroupDataVO> getIpGroupList()
	{
		List<IpGroupDataVO> list;	
		SqlSession session = sqlSessionFactory.openSession();
	
		try {
			list = session.selectList("IpDataVO.selectIpGroup");
		} finally {
			if (LogFlag.getFlag())
				System.out.println("Debug> getIpGroupList() Success");
			
			session.close();
		}
		
		if (LogFlag.getFlag())
			System.out.println("Debug> getIpGroupList() --> " + list);
		
		return list;
	}
	
	@Override
	public List<BuildingNameDataVO> getBuildingNameList()
	{
		List<BuildingNameDataVO> list;	
		SqlSession session = sqlSessionFactory.openSession();
	
		try {
			list = session.selectList("IpDataVO.selectBuildingName");
		} finally {
			if (LogFlag.getFlag())
				System.out.println("Debug> getBuildingNameList() Success");
			
			session.close();
		}
		
		if (LogFlag.getFlag())
			System.out.println("Debug> getBuildingNameList() --> " + list);
		
		return list;
	}	
	
	@Override
	public List<IpDataVO> getSelectList(HashMap<String, Object> paramMap)
	{
		SqlSession		session = sqlSessionFactory.openSession();
		List<IpDataVO>	list;
		
		try {
			list = session.selectList("IpDataVO.selectList", paramMap);
		} finally {
			session.close();
		}
		
		if (LogFlag.getFlag())
			System.out.println("Debug> getListDbSearch() list : " + list);
		
		return list;
	}
	
	@Override
	public void setUnusedList(String ipAddress) throws Exception
	{
		SqlSession		session = sqlSessionFactory.openSession();
		HashMap<String, Object> paramMap = new HashMap<String, Object>();
		
		String ipAddressHeader = getIpAddressHeader(ipAddress);
		
		if (LogFlag.getFlag())
			System.out.printf("Debug> ### ipAddressHeader = %s\n", ipAddressHeader);
		
		paramMap.put("ipAddressHeader", ipAddressHeader);
		
		try {
			session.selectOne("IpDataVO.setUnusedList", paramMap);
		} finally {
			session.close();			
		}
	}
	
	@Override
	public List<IpDataVO> getSelectUnusedList(HashMap<String, Object> paramMap) throws Exception
	{
		List<IpDataVO>	list;
		SqlSession		session = sqlSessionFactory.openSession();
		
		try {
			list = session.selectList("IpDataVO.selectUnusedList", paramMap);
		} finally {
			if (LogFlag.getFlag())
				System.out.println("Debug> Success : getUnUsedListDbSearch()");
			
			session.close();
		}
		
		if (LogFlag.getFlag())
			System.out.println("Debug> getUnUsedListDbSearch() --> " + list);
		
		return list;
	}

	@Override
	public int insertDB(IpDataVO ipDataVO)
	{
		int			totalRows = 0;
		SqlSession	session = sqlSessionFactory.openSession();
		
		HashMap<String, Object> paramMap = new HashMap<String, Object>();

		paramMap.put("ipAddress",  ipDataVO.getIpAddress());
		paramMap.put("ipGroup", ipDataVO.getIpGroup());
		paramMap.put("buildingName", ipDataVO.getBuildingName());
		paramMap.put("story", ipDataVO.getStory());
		paramMap.put("roomNumber", ipDataVO.getRoomNumber());
		paramMap.put("userName", ipDataVO.getUserName());
		paramMap.put("telephone", ipDataVO.getTelephone());
		paramMap.put("crDate", ipDataVO.getCrDate());
		paramMap.put("chDate", ipDataVO.getChDate());
		
		try {
			totalRows = session.update("IpDataVO.insertDB", paramMap);
			
			if (LogFlag.getFlag())
				System.out.println("Debug> selectTotalRows() --> " + totalRows);
			
			if (totalRows > 0)
				session.commit();
		} finally {
			session.close();
		}
		
		return totalRows;
	}
	
	@Override
	public int updateDB(IpDataVO ipDataVO, String key)
	{
		int			totalRows;
		SqlSession	session = sqlSessionFactory.openSession();
		
		HashMap<String, Object> paramMap = new HashMap<String, Object>();

		paramMap.put("ipAddress",  ipDataVO.getIpAddress());
		paramMap.put("ipGroup", ipDataVO.getIpGroup());
		paramMap.put("buildingName", ipDataVO.getBuildingName());
		paramMap.put("story", ipDataVO.getStory());
		paramMap.put("roomNumber", ipDataVO.getRoomNumber());
		paramMap.put("userName", ipDataVO.getUserName());
		paramMap.put("telephone", ipDataVO.getTelephone());
		paramMap.put("crDate", ipDataVO.getCrDate());
		paramMap.put("chDate", ipDataVO.getChDate());
		paramMap.put("key", key);
		
		try {
			totalRows = session.update("IpDataVO.updateDB", paramMap);
			
			if (LogFlag.getFlag())
				System.out.println("Debug> totalRows : " + totalRows);
			
			if (totalRows > 0)
				session.commit();
		} finally {
			session.close();
		}
		
		return totalRows;
	}
	
	@Override
	public int deleteDB(String key)
	{
		int			totalRows = 0;
		SqlSession	session = sqlSessionFactory.openSession();
		
		try {
			if (LogFlag.getFlag())
				System.out.printf("Debug> deleteDB() key = %s##\n\n", key);
			
			totalRows = session.delete("IpDataVO.deleteDB", key);
			
			if (LogFlag.getFlag()) {
				System.out.printf("\n\nDebug> deleteDB() totalRows : %d\n\n", totalRows);
			}
			
			if (totalRows > 0)
			{
				if (LogFlag.getFlag())
					System.out.println("Debug> deleteDB() : Success!!!");
				
				session.commit();
			}
			else
				if (LogFlag.getFlag())
					System.out.printf("\n\nDebug> deleteDB() : Failed!!!\n\n");
		} finally {
			session.close();
		}
		
		return totalRows;
	}
	
	@Override
	public String getIpAddressHeader(String ipAddress)
	{
		StringTokenizer str		= new StringTokenizer(ipAddress, ".");
		String[]		array	= new String[str.countTokens()];
		int				i		= 0;
		
		while (str.hasMoreElements()) {
			array[i++] = str.nextToken();
		}
		
		String ipAddressHeader = new String("");
		
		for (i = 0; i < array.length-1; i++)
			ipAddressHeader = ipAddressHeader.concat(array[i] + ".");
		
		if (LogFlag.getFlag())
			System.out.println("Debug> ipAddressHeader : " + ipAddressHeader);
		
		return ipAddressHeader; 
	}
}