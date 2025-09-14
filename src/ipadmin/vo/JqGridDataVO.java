package ipadmin.vo;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.json.simple.JSONValue;

/**
 * @Author	JulKi, Kang
 * @Date	Sep 23rd, 2013 
 */
public class JqGridDataVO<T> {
									
	private int 	total;			// Total number of pages
	private int 	page;			// The current page number
	private int 	records;		// Total number of records
	private List<T> rows;			// The actual data

	/**
	 * @param total
	 * @param page
	 * @param records
	 * @param rows
	 */
	public JqGridDataVO(int total, int page, int records, List<T> rows) {
		this.total = total;
		this.page = page;
		this.records = records;
		this.rows = rows;
	}

	
	/**
	 * @return the total
	 */
	public int getTotal() {
		return total;
	}

	/**
	 * @return the page
	 */
	public int getPage() {
		return page;
	}

	/**
	 * @return the records
	 */
	public int getRecords() {
		return records;
	}

	/**
	 * @return the rows
	 */
	public List<T> getRows() {
		return rows;
	}
	
	/**
	 * @return JSONString
	 */
	public String getJsonString() {
		Map<String, Object> map = new HashMap<String, Object>();
		
		map.put("page", getPage());
		map.put("total", getTotal());
		map.put("records", getRecords());
		map.put("rows", getRows());
		
		return JSONValue.toJSONString(map);
	}	
}