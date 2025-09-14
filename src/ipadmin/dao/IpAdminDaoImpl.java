package ipadmin.dao;

import java.util.HashMap;
import java.util.List;

import ipadmin.vo.BuildingNameDataVO;
import ipadmin.vo.IpDataVO;
import ipadmin.vo.IpGroupDataVO;

public interface IpAdminDaoImpl {
	List<IpDataVO>				selectAll();
	List<IpGroupDataVO>			getIpGroupList();
	List<BuildingNameDataVO>	getBuildingNameList();

	List<IpDataVO>	getSelectList		(HashMap<String, Object> paramMap) throws Exception;
	void			setUnusedList		(String ipAddress) throws Exception;
	List<IpDataVO>	getSelectUnusedList	(HashMap<String, Object> paramMap) throws Exception;
													
	int insertDB				(IpDataVO ipDataVO);
	int updateDB				(IpDataVO ipDataVO, String key);
	int deleteDB				(String key);
	String getIpAddressHeader	(String ipAddress);
}