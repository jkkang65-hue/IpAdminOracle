package ipadmin.mabatis;

import ipadmin.log.LogFlag;

import java.io.Reader;  
import org.apache.ibatis.io.Resources;  
import org.apache.ibatis.session.SqlSessionFactory;  
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

public class MyBatisConnectionFactory {  
	
	static SqlSessionFactory sqlMapper;  
	//static Reader reader;   
	
	static {  
		try {  
			//reader    = Resources.getResourceAsReader("configuration.xml");
			String resource = "ipadmin/mybatis-oracle-config.xml";
			Reader reader	= Resources.getResourceAsReader(resource);
			
			if (sqlMapper == null)
				sqlMapper = new SqlSessionFactoryBuilder().build(reader);
			
			if (LogFlag.getFlag())
				System.out.printf("\nDebug> ### MyBatis Init : Success ###\n\n");

		} catch(Exception e) { 
			if (LogFlag.getFlag())
				System.out.printf("\nDebug> ###  MyBatis Init : Fail ###\n\n");
			
			e.printStackTrace();  
		}  
	}  

	public static SqlSessionFactory getSession(){  
		return sqlMapper;  
	}  
}