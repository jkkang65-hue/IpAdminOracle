package ipadmin.vo;

import java.util.List;

public class ComboListDataVO {
	List<IpGroupDataVO>			ipGroupList;
	List<BuildingNameDataVO>	buildingNameList;
	
	public ComboListDataVO(List<IpGroupDataVO> ipGroupList,
			List<BuildingNameDataVO> buildingNameList) {
		this.ipGroupList = ipGroupList;
		this.buildingNameList = buildingNameList;
	}

	public List<IpGroupDataVO> getIpGroupList() {
		return ipGroupList;
	}
	
	public List<BuildingNameDataVO> getBuildingNameList() {
		return buildingNameList;
	}
}