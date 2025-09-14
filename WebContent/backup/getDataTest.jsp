<script src="//code.jquery.com/jquery-latest.min.js"></script>

<script type="text/javascript">
 $(function () { 
   var params = { seq : 1 }; //파라미터 선언 
 
   $.getJSON("getData.jsp", params, function (returnData, textStatus){
        if(textStatus == 'success'){     
           //sample 객체에 SELECT 옵션내용 추가.
           $("#sample").loadSelect(returnData);
        } else { 
           alert("ERROR!");
           return;
        } 
       });  
 });
  
  //동적 SELECTBOX 구현을 위한 사용자 함수
  (function($) {
 
   //SELECT OPTION 삭제
   $.fn.emptySelect = function() {
       return this.each(function(){
         if (this.tagName=='SELECT') this.options.length = 0;
       });
    }
 
    //SELECT OPTION 등록
    $.fn.loadSelect = function(optionsDataArray) {
       return this.emptySelect().each(function(){
         if (this.tagName=='SELECT') {
             var selectElement = this;
             $.each(optionsDataArray,function(idx, optionData){
                 var option = new Option(optionData.text, optionData.value);
                 if ($.browser.msie) {
                     selectElement.add(option);
                 }
                 else {
                     selectElement.add(option,null);
                 }
             });
         }
      });
    }
  })(jQuery);
</script>


<select id="sample">
</select>