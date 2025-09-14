package ipadmin.vo;

/**
 * @author Administrator
 *
 */
public class IpDataVO {

	private String 	ipAddress;
	private String	ipGroup;
	private String	buildingName;
	private int		story;
	private String 	roomNumber;
	private String 	userName;
	private String	telephone;
	private String	crDate;
	private String	chDate;
	private int		totalRows;
	private int		rn;

	/**
	 * 
	 */
	public IpDataVO() {
		setIpAddress("");
		setIpGroup("");
		setBuildingName("");
		setStory(0);
		setRoomNumber("");
		setUserName("");
		setTelephone("");
		setCrDate("");
		setChDate("");
		setTotalRows(0);
		setRn(0);
	}
	
	/**
	 * @param ipAddress
	 * @param ipGroup
	 * @param buildingName
	 * @param story
	 * @param roomNumber
	 * @param userName
	 * @param telephone
	 * @param crDate
	 * @param chDate
	 */
	public IpDataVO(String ipAddress, String ipGroup, String buildingName,
					int story, String roomNumber, String userName, String telephone,
					String crDate, String chDate, int totalRows, int rn) {
		this.ipAddress = ipAddress;
		this.ipGroup = ipGroup;
		this.buildingName = buildingName;
		this.story = story;
		this.roomNumber = roomNumber;
		this.userName = userName;
		this.telephone = telephone;
		this.crDate = crDate;
		this.chDate = chDate;
		this.totalRows = totalRows;
		this.rn = rn;
	}

	/**
	 * @return ipAddress
	 */
	public String getIpAddress() {
		return ipAddress;
	}

	/**
	 * @param ipAddress
	 */
	public void setIpAddress(String ipAddress) {
		this.ipAddress = ipAddress;
	}

	/**
	 * @return ipGroup
	 */
	public String getIpGroup() {
		return ipGroup;
	}

	/**
	 * @param ipGroup
	 */
	public void setIpGroup(String ipGroup) {
		this.ipGroup = ipGroup;
	}

	/**
	 * @return buildingName
	 */
	public String getBuildingName() {
		return buildingName;
	}

	/**
	 * @param buildingName
	 */
	public void setBuildingName(String buildingName) {
		this.buildingName = buildingName;
	}

	/**
	 * @return story
	 */
	public int getStory() {
		return story;
	}

	/**
	 * @param story
	 */
	public void setStory(int story) {
		this.story = story;
	}

	/**
	 * @return roomNumber
	 */
	public String getRoomNumber() {
		return roomNumber;
	}

	/**
	 * @param roomNumber
	 */
	public void setRoomNumber(String roomNumber) {
		this.roomNumber = roomNumber;
	}

	/**
	 * @return userName
	 */
	public String getUserName() {
		return userName;
	}

	/**
	 * @param userName
	 */
	public void setUserName(String userName) {
		this.userName = userName;
	}

	/**
	 * @return telephone
	 */
	public String getTelephone() {
		return telephone;
	}

	/**
	 * @param telephone
	 */
	public void setTelephone(String telephone) {
		this.telephone = telephone;
	}
	
	/**
	 * @return crDate
	 */
	public String getCrDate() {
		return crDate;
	}

	/**
	 * @param crDate
	 */
	public void setCrDate(String crDate) {
		this.crDate = crDate;
	}

	/**
	 * @return chDate
	 */
	public String getChDate() {
		return chDate;
	}

	/**
	 * @param chDate
	 */
	public void setChDate(String chDate) {
		this.chDate = chDate;
	}

	/**
	 * @return totalRows
	 */
	public int getTotalRows() {
		return totalRows;
	}

	/**
	 * @param totalRows
	 */
	public void setTotalRows(int totalRows) {
		this.totalRows = totalRows;
	}
	
	/**
	 * @return rn
	 */
	public int getRn() {
		return rn;
	}

	/**
	 * @param rn
	 */
	public void setRn(int rn) {
		this.rn = rn;
	}

	public String toString() {
		return "{ \"ipAddress\":\"" + ipAddress + "\", \"ipGroup\":\"" + ipGroup
				+ "\", \"buildingName\":\"" + buildingName + "\", \"story\":\""
				+ story + "\", \"roomNumber\":\"" + roomNumber + "\", \"userName\":\""
				+ userName + "\", \"telephone\":\"" + telephone + "\", \"crDate\":\""
				+ crDate + "\", \"chDate\":\"" + chDate + "\" }";
	}
}