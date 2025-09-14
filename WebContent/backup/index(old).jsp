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
	
	jQuery("#grid").jqGrid(
	{
		//url: "http://localhost:8080/LoadJsonDataServlet.do",
		url: "LoadJsonDataServlet.do",
		caption: "Ip Address Management	for Oracle (Ver 1.18d)",	// caption : 그리드의 제목을 지정
		datatype: "json",					// datatype	: 데이터타입
											// json으로	외부에 요청을 보내면 보안정책에	위배되어
											// 요청이 가질 않는다. 따라서, jsonp로 본경하고	보내야한다.
		mtype: "POST",						// mtype : 데이터 전송방식

		// 열의	이름을 지정
		colNames: [	"IP주소", "IP주소Old", "IP그룹", "건물명", "층", "사무실번호", "사용자", "전화번호" ],
		colModel: [
			{ name:	"ipAddress", index:	"ipAddress", width:	60,	align: "center", /*	sortable: true,	 */editable: true,
						editoptions:{ size:20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.ipAddress;
									}
						}
			},
			{ name:	"ipAddressOld",	index: "ipAddressOld", width: 60, hidden:true,	editable: true },
			{ name:	"ipGroup", index: "ipGroup", width:	70,	align: "center", editable: true,
						editoptions:{ size:20, 
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.ipGroup;
										}
						}
			},
			{ name:	"buildingName",	index: "buildingName", width: 60,  align: "center", editable: true,
						edittype: "select",
						//formatter: "select",
						editoptions:{ /* size:20, */
										value: "15:공학관(2호관);10:과학관(7호관);02:교양관(6호관);16:교육관(3호관);30:금암사회교육원;24:남자생활관;35:태권도(무도관);23:무용관;12:문화관;09:보육교사교육원;05:본관;33:생활관(구관남);34:생활관(구관여);31:생활관(신관남);32:생활관(신관여);26:생활관(행정동);04:신학생회관;06:약학관(8호관);08:어린이집;25:여자생활관;18:연극영상관;22:예술관;07:우영관;13:인문관(1호관);17:자동차전기공학관;01:정문;11:정보공학관;19:조형관(산디);27:종합관(5호관);03:체육강의동;21:학군단;14:학습도서관;29:한내관;28:한의관",

										defaultValue: function() {
											//alert("selRowData : " + selRowData);
											alert("selRowData.buildingName:	" +	selRowData.buildingName);
											
											//console.log("selRowData : " + selRowData);

											return selRowData == null ? '' : selRowData.buildingName;
										}
						}	
			},
			{ name:	"story", index:	"story", width:	20,	align: "center", sorttype:"float", editable: true,
						editoptions:{ size:20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.story;
										}
						}
			},
			{ name:	"roomNumber", index: "roomNumber", width: 80, align: "center", editable: true,
						editoptions:{ size:20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.roomNumber;		
										}
						}
			},
			{ name:	"userName",	index: "userName", width: 90, align: "center", editable: true,
						editoptions:{ size:20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.userName;
										}
						}
			},
			{ name:	"telephone", index:	"telephone", width:	40,	align: "right",	editable: true,
						editoptions:{ size:20,
										defaultValue: function() {
											return selRowData == null ?	'' : selRowData.telephone; 
										}
						}
			}
		],
		/*  postData: "hello", */
/*			jsonReader:	{ 
					root: "ipList",
					page: "page",
					total: "total",
					records: function(obj) { return	obj.length;	},
					repeatitems: false
		},	*/
/*		   jsonReader: {
			repeatitems: false
		}, */
		pager: "#pager",
		/*width: "1024px",*/
		width: 800,
		height:	"236px",					// height: 그리드 높이
		rowNum:	10,							// 한 화면에 표시할	행의 갯수
		rowList: [10, 20, 50, 100, 200, 500, 1000, 5000],	// 한페이지에 보여주는 갯수
		rownumbers:	true,					// row 숫자를 보여줌
		multiselect: true,					// checkbox를 통한 다중선택
		/*cellEdit:	true,	*/				// cell	수정가능
		sortname: "ipAddress",				// sidx	: ipAddress
		sortorder: "asc",					// sord	: desc,	asc
		viewrecords: true,
		gridview: true,						//처리속도를 빠르게	해준다.	
											// 시간측정시 절반가량 로딩시간	감소!!!	
											// 하지만 다음 모듈엔 사용할 수	없다!!
											// treeGrid, subGrid, afterInsertRow(event)
		autoencode:	true,
		//loadonce:	true,					// 이것하면	5,000개중에서 10개만 보인다.
		editurl: "IpAdminControl.do",
		gridComplete: function() {			//실행완료시 load time가져오기
			var	tm = jQuery("#grid").jqGrid('getGridParam','totaltime');
			
			$("#load_time").html("<br><I><font size=-1>Rendered time : " + tm + " ms<font><I>");
		},
/*		ondblClickRow: function(rowid) {
			var	rowData	= jQuery("#grid").jqGrid("getRowData", rowid);
			
			alert("ipAddress: "	+ rowData.ipAddress);
			//console.log("ipAddress: "	+ rowData.ipAddress);
		} */
		ondblClickRow: function(rowid) {
			jQuery("#grid").jqGrid("editGridRow", rowid, 
					{ height: 280,
					  closeAfterEdit:true,
					  reloadAfterSubmit:true
					}
			);
			
			//alert("ipAddress:	" +	rowid);
			//console.log("ipAddress: "	+ rowData.ipAddress);
		}
		
/*			onSelectRow: function(rowid, status, e)
		{
			if (!e || e.which == 1)			// left	button
				alert("Left	Button 선택	: "	+ rowid);
			else if	(!e	|| e.which == 2)	// right button
				alert("Right Button	선택 : " + rowid);
			else if	(!e	|| e.which == 13)	// enter button
				alert("Enter Button	선택 : " + rowid);
		} */
		/*ondbClickRow : function(id) {	alert("선택	: "	+ ipAddress); }*/
		
	});
	
	jQuery("#grid").jqGrid('navGrid', '#pager',	
		{ edit:	true,							// Which buttons to	show?
		  add: true,
		  del: true,
		  search: false,
		  view:	true,
		  refresh: true
		},
		{height:280,closeAfterEdit:true},		// edit	options
		{height:280,reloadAfterSubmit:true,		// add options
					closeAfterAdd:true,
			//beforeShowForm: function(form) {
			//afterShowForm: function(form)	{
			beforeInitData:	function() {
				var	rowid =	jQuery("#grid").jqGrid("getGridParam", "selrow");
				var	rowData	= jQuery("#grid").jqGrid("getRowData", rowid);
				
				//alert("rowid : " + rowid + ",	 ipGroup : " + rowData.ipGroup);
				//alert("form :	" +	form);
				//form.attr("ipGroup", "1.1.1.0");
				selRowData = rowData;			// If no selected, null
			}
		},										// del options
		{/*	mtype:"POST",  */reloadAfterSubmit:true,
			onclickSubmit: function(rowid) {
				
				// 단일선택
				/* var rowid = jQuery("#grid").jqGrid("getGridParam", "selrow");
				var	cellData = jQuery("#grid").jqGrid("getCell", rowid,	"ipAddress"); 
				
				alert(cellData);
				
				return { ipAddress:cellData	};
				*/
				
				// 다중선택
				var	rowids = jQuery("#grid").jqGrid("getGridParam",	"selarrrow");
				var	data = "";
				
				for	(var i=0; i<rowids.length; i++)	{
					var	rowdata	= jQuery("#grid").jqGrid("getRowData", rowids[i]);
					
					data +=	rowdata.ipAddress +	",";
				}
					
				alert("rowids.length : " + rowids.length + ", data : " + data);

				return { ipAddress:data	};
			}
		},										
		{},										// search options
		{}										// view	options
	);

	jQuery("#grid").jqGrid(
			'navButtonAdd',
			'#pager',
			{
				id: 'excelExport',
				caption: "Excel",
				buttonicon: "ui-icon-arrowthickstop-1-s",	// buttonicon:"ui-icon-save", 
		    	onClickButton: function ()
		    	{
		    		exportData('#grid', 7, 'xls');
		    		//exportExcel('#grid', 8, 'xls');
		    	},
		    	position: "last"							// first, last
			}
	);
	
	// Search function
/*	jQuery("#grid").jqGrid('searchGrid',
	{
		sopt: ["eq", "ne", "cn", "bw", "bn"],
	});	*/
	
/*	jQuery("#grid").searchGrid(
	{
		sopt: ["eq", "ne", "cn", "bw", "bn"],
		multipleSearch:	true
	});	*/

	
	// New 추가
	//$('#ddlSearchItem').selectmenu();
	
	jQuery(".ui-jqgrid-title").replaceWith('<div style="text-align:center; font-size:20px;'	+
			'margin:10px"><span>' +	jQuery(".ui-jqgrid-title").text() +	'</span></div>');
	
	jQuery("#ddlSearchItem").change(function() {
	//$("#ddlSearchItem").change(function() {
		//alert(jQuery(this).val());
		
		jQuery("#tbxSearchWord").focus();

 		if (jQuery(this).val() == "ipAddressUnused" || jQuery(this).val() == "ipGroup") {
 			jQuery("#ddlSearchOption").hide();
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
		}

		
/* 		if (jQuery(this).val() == "ipGroupTable") {
			//alert(jQuery(this).val());
		
			jQuery("#tbxSearchWord").attr("disabled", "disabled");
		}
		else {
			jQuery("#tbxSearchWord").removeAttr("disabled");
		} */
	});
	
});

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