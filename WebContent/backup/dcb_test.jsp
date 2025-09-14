<%-- <%@ page language="java" contentType="text/html; charset=EUC-KR" pageEncoding="EUC-KR"%> --%>
<%@	page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@	page import="ipadmin.*,	java.util.*"%>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML	4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<!-- <meta http-equiv="Content-Type"	content="text/html;	charset=EUC-KR"> -->
<title>IPAddress Admin Program</title>

<!-- <script src="http://code.jquery.com/jquery-1.10.1.min.js"></script>-->
<!--  CDN -->
<!-- <script src="//ajax.googleapis.com/ajax/libs/jquery/1.10.2/jquery.min.js" type="text/javascript"></script>	-->
<!-- <script src="//ajax.googleapis.com/ajax/libs/jqueryui/1.10.3/jquery-ui.min.js" type="text/javascript"></script> -->
<!-- <link rel="stylesheet" type="text/css" href="http://code.jquery.com/ui/1.10.3/themes/smoothness/jquery-ui.css">-->
<!-- <script src="./jquery-1.10.2/js/jquery-1.10.2.js" type="text/javascript"></script>	-->

<!-- 
 		css
-->
<!-- <link rel="stylesheet" href="http://ajax.googleapis.com/ajax/libs/jqueryui/1.8.10/themes/redmond/jquery-ui.css"	type="text/css"	/> -->
<!--  @ 2014. 07. 30 변경 -->
<!--   Before -->
<!-- <link rel="stylesheet" href="./jquery-ui-1.10.4.custom/css/blitzer/jquery-ui-1.10.4.custom.css" type="text/css" /> -->
<!--   After -->
<link rel="stylesheet" href="./jquery-ui-themes-1.11.0/themes/blitzer/jquery-ui.css" type="text/css" />

<!-- jqGrid Javascript -->
<link rel="stylesheet" href="./jquery.jqGrid-4.5.2/css/ui.jqgrid.css" type="text/css">
<link rel="stylesheet" href="./css/ipadmin.css" type="text/css">

<!--  jQuery -->
<script src="//ajax.googleapis.com/ajax/libs/jquery/1.11.1/jquery.min.js"></script>
<script src="http://code.jquery.com/jquery-1.9.1.min.js"></script>
<script src="http://code.jquery.com/jquery-migrate-1.1.0.min.js"></script>

<script	src="./jquery.jqGrid-4.5.2/js/jquery-1.9.0.min.js" type="text/javascript"></script>

<!--  jQuery UI -->
<!--   <script src="//code.jquery.com/jquery-1.10.2.js"></script> -->
<!--   <script src="//code.jquery.com/ui/1.11.0/jquery-ui.js"></script> -->
<script	src="./jquery-1.11.1/jquery-1.11.1.js" type="text/javascript"></script>
<script	src="./jquery-ui-1.11.0.custom/jquery-ui.js" type="text/javascript"></script>

<!-- jqGrid Javascript -->
<!-- <script src="./jquery.jqGrid-4.5.2/js/i18n/grid.locale-en.js" type="text/javascript"></script>	-->
<script	src="./jquery.jqGrid-4.5.2/js/i18n/grid.locale-kr.js" type="text/javascript"></script>
<script	src="./jquery.jqGrid-4.5.2/js/jquery.jqGrid.min.js"	type="text/javascript"></script>
<script	src="./jquery.jqGrid-4.5.2/plugins/grid.postext.js"	type="text/javascript"></script>

<!-- excelExport for Javascript -->
<script	src="./js/exportData.js" type="text/javascript"></script>

<!-- @ 2014. 07. 30 추가 -->
<!--  -->
<!--  #ddlSearchItem { -->
<!-- <style>
.styled-select {
   background: transparent;
   width: 268px;
   padding: 5px;
   font-size: 14px;
   line-height: 1;
   border: 0;
   border-radius: 0;
   height: 30px;
   -webkit-appearance: none;
}
</style> -->

<script	type="text/javascript">

//$(document).ready(function() {
jQuery(document).ready(function()
{	
	selRowData = null;
	
	jQuery("#tbxSearchWord").focus();	
	jQuery(".ui-jqgrid-title").replaceWith('<div style="text-align:center; font-size:20px;'	+
			'margin:10px"><span>' +	jQuery(".ui-jqgrid-title").text() +	'</span></div>');
	
	jQuery("#ddlSearchItem").change(function()
	{
		jQuery.ajax(							// $.ajax({
		{  
			url: "LoadJsonComboListServlet.do",
			dataType: "JSON",					// "text"
			type: "POST",						// "GET"
			success: function(response) {
				
				var str = '';
				
				if (jQuery("#ddlSearchItem").val() == "ipAddressUnused" || jQuery("#ddlSearchItem").val() == "ipGroup") {

					//var list = jQuery.parseJSON(response);
					//console.log("list.IpGroup.length : " + list.IpGroup.length);
					//console.log("list.BuildingName.length : " + list.BuildingName.length);
					//console.log("list.length: " + list.length);
 					
					str += "<select id='tbxSearchWord' name='ddlSelectItem1' class='selectbox'>\n";
 					
					for (var i=0; i<response.IpGroup.length; i++) {
						str += "<option value='" + response.IpGroup[i].IP_GROUP + "'>" + response.IpGroup[i].IP_GROUP + "</option>\n"; 
 						//console.log("ip_group: " + response.IpGroup[i].IP_GROUP);	// IP_GROUP은 대문자
 					}
					
					str += "</select>";
					//console.log("str : " + str);
					
					jQuery("#ddlSearchOption").hide();
					jQuery("#tbxSearchWord").replaceWith(str);
				}
				else if (jQuery("#ddlSearchItem").val() == "buildingName") {
					//var list = jQuery.parseJSON(response);
					
					str += "<select id='tbxSearchWord' name='ddlSelectItem2' class='selectbox'>\n";
 					
					for (var i=0; i<response.BuildingName.length; i++) {
						str += "<option value='" + response.BuildingName[i].BUILDING_NAME + "'>" + response.BuildingName[i].BUILDING_NAME + "</option>\n"; 
 					}
					
					str += "</select>";
					
					jQuery("#ddlSearchOption").hide();
					jQuery("#tbxSearchWord").replaceWith(str);
				}
				else {
					jQuery("#ddlSearchOption").show();
					jQuery("#tbxSearchWord").replaceWith("<input type='text' id='tbxSearchWord' size='20' name='tbxSearchWord' class='textbox'>");
				}
			},
			
			beforeSend: function() {
			}
		})
		// end of jQuery.ajax()
		
		
		

		//jQuery("#tbxSearchWord").focus();

/*  		if (jQuery(this).val() == "ipAddressUnused" || jQuery(this).val() == "ipGroup") {
 			//jQuery("#ddlSearchOption").hide();
			jQuery("#tbxSearchWord").replaceWith("<select id='tbxSearchWord' name='ddlSelectItem1' class='selectbox'>" +
													"<option value='192.168.6.0'>192.168.6.0</option>" +
													"<option value='192.168.7.0'>192.168.7.0</option>" +
													"<option value='192.168.8.0'>192.168.8.0</option>" +
													"<option value='192.168.9.0'>192.168.9.0</option>" +
													"<option value='192.168.10.0'>192.168.10.0</option>" +
													"<option value='192.168.11.0'>192.168.11.0</option>" +
													"<option value='192.168.12.0'>192.168.12.0</option>" +
													"<option value='192.168.14.0'>192.168.14.0</option>" +
													"<option value='192.168.15.0'>192.168.15.0</option>" +
													"<option value='192.168.61.0'>192.168.61.0</option>" +
													"<option value='192.168.70.0'>192.168.70.0</option>" +
													"<option value='192.168.208.0'>192.168.208.0</option>" +
													"<option value='192.168.209.0'>192.168.209.0</option>" +
													"<option value='192.168.211.0'>192.168.211.0</option>" +
													"<option value='203.237.204.0'>203.237.204.0</option>" +
													"<option value='203.237.205.0'>203.237.205.0</option>" +
													"<option value='203.237.206.0'>203.237.206.0</option>" +
													"<option value='203.237.207.0'>203.237.207.0</option>" +
													"<option value='203.237.208.0'>203.237.208.0</option>" +
													"<option value='203.237.209.0'>203.237.209.0</option>" +
													"<option value='203.237.210.0'>203.237.210.0</option>" +
													"<option value='203.237.211.0'>203.237.211.0</option>" +
													"<option value='203.237.212.0'>203.237.212.0</option>" +
													"<option value='203.237.213.0'>203.237.213.0</option>" +
													"<option value='203.237.214.0'>203.237.214.0</option>" +
													"<option value='203.237.215.0'>203.237.215.0</option>" +
													"<option value='210.93.6.0'>210.93.6.0</option>" +
													"<option value='210.93.7.0'>210.93.7.0</option>" +
													"<option value='210.93.8.0'>210.93.8.0</option>" +
													"<option value='210.93.9.0'>210.93.9.0</option>" +
													"<option value='210.93.10.0'>210.93.10.0</option>" +
													"<option value='210.93.11.0'>210.93.11.0</option>" +
													"<option value='210.93.12.0'>210.93.12.0</option>" +
													"<option value='210.93.13.0'>210.93.13.0</option>" +
													"<option value='210.93.14.0'>210.93.14.0</option>" +
													"<option value='210.93.15.0'>210.93.15.0</option>" +
													"<option value='218.158.240.0'>218.158.240.0</option>" +
													"<option value='218.158.241.0'>218.158.241.0</option>" +
													"<option value='218.158.242.0'>218.158.242.0</option>" +
													"<option value='218.158.243.0'>218.158.243.0</option>" +
												 "</select>");
		}
 		else if (jQuery(this).val() == "buildingName") {
 			jQuery("#ddlSearchOption").hide();
 			jQuery("#tbxSearchWord").replaceWith("<select id='tbxSearchWord' name='ddlSelectItem2' class='selectbox'>" +
													"<option value='15'>공학관(2호관)</option>" +
													"<option value='10'>과학관(7호관)</option>" +
													"<option value='02'>교양관(6호관)</option>" +
													"<option value='16'>교육관(3호관)</option>" +
													"<option value='30'>금암사회교육원</option>" +
													"<option value='24'>남자생활관</option>" +
													"<option value='23'>무용관</option>" +
													"<option value='12'>문화관</option>" +
													"<option value='09'>보육교사교육원</option>" +
													"<option value='05'>본관</option>" +
													"<option value='33'>생활관(구관남)</option>" +
													"<option value='34'>생활관(구관여)</option>" +
													"<option value='31'>생활관(신관남)</option>" +
													"<option value='32'>생활관(신관여)</option>" +
													"<option value='26'>생활관(행정동)</option>" +
													"<option value='04'>신학생회관</option>" +
													"<option value='06'>약학관(8호관)</option>" +
													"<option value='08'>어린이집</option>" +
													"<option value='25'>여자생활관</option>" +
													"<option value='18'>연극영상관</option>" +
													"<option value='22'>예술관</option>" +
													"<option value='07'>우영관</option>" +
													"<option value='13'>인문관(1호관)</option>" +
													"<option value='17'>자동차전기공학관</option>" +
													"<option value='01'>정문</option>" +
													"<option value='11'>정보공학관</option>" +
													"<option value='19'>조형관(산디)</option>" +
													"<option value='27'>종합관(5호관)</option>" +
													"<option value='03'>체육강의동</option>" +
													"<option value='35'>태권도(무도관)</option>" +
													"<option value='21'>학군단</option>" +
													"<option value='14'>학습도서관</option>" +
													"<option value='29'>한내관</option>" +
													"<option value='28'>한의관</option>" +
												 "</select>");
		}
		else {
			jQuery("#ddlSearchOption").show();
			jQuery("#tbxSearchWord").replaceWith("<input type='text' id='tbxSearchWord' size='20' name='tbxSearchWord' class='textbox'>");
		} */

	});
	// end of jQuery().change()
});
// end of jQuery().ready()

function searchData()
{
	jQuery("#grid").jqGrid("appendPostData",
							{
								searchItem:$("#ddlSearchItem").val(),
								searchOption:$("#ddlSearchOption").val(),
								searchWord:$("#tbxSearchWord").val()
							});
	
	// 	alert("searchItem	: "	+ jQuery("#ddlSearchItem").val());
	// 	alert("searchWord	: "	+ jQuery("#tbxSearchWord").val());
	
	// http://blog.naver.com/jaeik714?Redirect=Log&logNo=140187085974
	// 여기	싸이트 공부중 
	// 그리드 첫페이지로 이동
	jQuery("#grid").jqGrid("setGridParam", { page:1	}).trigger("reloadGrid");
	
	return false;
}

</script>
</head>

<body bgcolor="white" onload="window.resizeTo(880, 620)">
<br>
<br>

<center>
<table id="grid"></table>
<div id="pager"></div>
	<form name='searchForm'	onSubmit='return searchData();'	action="">
		<table width="800" cellspacing="0" cellpadding="3px" border="0">
			<tr>
				<td></td>
				<td></td>	
			</tr>
			<tr>
				<td align="left">
<!-- 					<a href="javascript:void(0);" onclick="exportData('8', 'xls');">Save as Excel</a> -->
<!-- 						<a href="#" download="somedata.xls" onclick="return ExcellentExport.excel(this, 'grid', 'Sheet Name Here');">Export to Excel</a> -->
				</td>
				<td	align="right">
					<select	id='ddlSearchItem' name='ddlSearchItem' class='selectbox'>
						<option	value='ipAddress'>IP주소</option>
						<option	value='ipAddressUnused'>IP주소(미사용)</option>
						<option	value='ipGroup'>IP그룹</option>
						<option	value='buildingName'>건물명</option>
						<option	value='userName'>사용자</option>
						<option	value='story'>층</option>
						<option	value='roomNumber'>사무실번호</option>
						<option	value='tel'>전화번호</option>
						<!-- <option	value='ipGroupTable'>IP그룹(Table)</option> -->
					</select>
					<select id='ddlSearchOption' name='ddlSearchOption' class='selectoption'>
						<option value='equals'>equals</option>
						<option value='contains'>contains</option>
					</select>
					<input type='text' id='tbxSearchWord' size="20" name='tbxSearchWord' class='textbox'>
					<input type='submit' value='검색' class='search_btn'>
					<!-- <button type='submit' class="mimg_btn btn_search">
						<span class="ir_wa">검색</span>
					</button> -->
				</td>
			</tr>
			<tr>
				<td	align="center" colspan=2>
					<div id="load_time"></div>
				</td>
			</tr>
		</table>
	</form>
</center>

<form id="formstyle" action="" method="post" name="formstyle"> 
	<input type="hidden" name="pdfBuffer" id="pdfBuffer" value="" /> 
	<input type="hidden" name="fileName" id="fileName" value="GridExcel" /> 
	<input type="hidden" name="fileType" id="fileType" value="" /> 
</form> 

</body>
</html>