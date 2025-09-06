<%
starttime=timer
response.buffer=true
Fnumber = request("Fnumber")
%>
<!--#include file="include/funcs.asp"-->
<%

call ConnectToDB()
set rsTag=createobject("adodb.recordset")
sqlTagLine="select tag,taglink from ForumNames where forumId="&Fnumber  
rsTag.open sqlTagLine,conn

%>



<html>
<head>
<meta http-equiv="Content-Language" content="he">
<meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
<META HTTP-EQUIV="Pragma" CONTENT="no-cache"> 
<title>פורום משפחת לבנון</title>
<link rel='stylesheet' href='include/style.css'>
</head>
 <!--#include file="include/Header.asp"-->
<center>
<table border="0" width="100%" cellpadding="2" bordercolor="#800000" >
<tr>
<td width="100%">
     <table border="0" width="100%" cellspacing="0" cellpadding="0">
     <tr>
     <td width="15%">&nbsp;</td>
     <td width="5%" align="left" bgcolor="#0066cc">
     <img border="0" src="images/LeftTop.gif">
     </td>
     <td width="30%" align="left" bgcolor="#0066cc"><font size=1 color="whiTE"><b>
	<!-- התחלה תאריך עברי -->
	<!-- גירסה 1.2 פועל עד חודש תשרי שנת תשס"ח -->
	<!-- http://planet.nana.co.il/he_date/ -->
	<script language="JavaScript">
	<% today=DateAdd("h",7,Now())%>
	m=<%=Month(today)%>
	d=<%=Day(today)%>
	y=<%=Year(today)%>
	he_date="";
	var day = ['','א\’','ב\’','ג\’','ד\’','ה\’','ו\’','ז\’','ח\’','ט\’','י\’','י\”א','י\”ב','י\”ג','י\”ד','ט\”ו','ט\”ז','י\”ז','י\”ח','י\”ט','כ\’','כ\”א','כ\”ב','כ\”ג','כ\”ד','כ\”ה','כ\”ו','כ\”ז','כ\”ח','כ\”ט','ל\’']
	if (y==2004)
	{
	if ((m==6 && d>=20)||(m==7 && d<=18)) {if (m==6) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+11];}he_date = he_date + " " + "בתמוז ה\’תשס\”ד";}
	else if ((m==7 && d>=19)||(m==8 && d<=17)) {if (m==7) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+13];}he_date = he_date + " " + "באב ה\’תשס\”ד";}
	else if ((m==8 && d>=18)||(m==9 && d<=15)) {if (m==8) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "באלול ה\’תשס\”ד";}
	else if ((m==9 && d>=16)||(m==10 && d<=15)) {if (m==9) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+15];}he_date = he_date + " " + "בתשרי ה\’תשס\”ה";}
	else if ((m==10 && d>=16)||(m==11 && d<=13)) {if (m==10) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "בחשון ה\’תשס\”ה";}
	else if ((m==11 && d>=14)||(m==12 && d<=12)) {if (m==11) {he_date = he_date + day[d-13];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "בכסלו ה\’תשס\”ה";}
	else if (m==12 && d>=13) {he_date = he_date + day[d-12]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	}
	else if (y==2005)
	{
	if (m==1 && d<=10) {he_date = he_date + day[d+19]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	else if ((m==1 && d>=11)||(m==2 && d<=9)) {if (m==1) {he_date = he_date + day[d-10];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בשבט ה\’תשס\”ה";}
	else if ((m==2 && d>=10)||(m==3 && d<=11)) {if (m==2) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+19];}he_date = he_date + " " + "באדר א\’ ה\’תשס\”ה";}
	else if ((m==3 && d>=12)||(m==4 && d<=9)) {if (m==3) {he_date = he_date + day[d-11];}else {he_date = he_date + day[d+20];}he_date = he_date + " " + "באדר ב\’ ה\’תשס\”ה";}
	else if ((m==4 && d>=10)||(m==5 && d<=9)) {if (m==4) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בניסן ה\’תשס\”ה";}
	else if ((m==5 && d>=10)||(m==6 && d<=7)) {if (m==5) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+22];}he_date = he_date + " " + "באייר ה\’תשס\”ה";}
	else if ((m==6 && d>=8)||(m==7 && d<=7)) {if (m==6) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+23];}he_date = he_date + " " + "בסיון ה\’תשס\”ה";}
	else if ((m==7 && d>=8)||(m==8 && d<=5)) {if (m==7) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+24];}he_date = he_date + " " + "בתמוז ה\’תשס\”ה";}
	else if ((m==8 && d>=6)||(m==9 && d<=4)) {if (m==8) {he_date = he_date + day[d-5];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באב ה\’תשס\”ה";}
	else if ((m==9 && d>=5)||(m==10 && d<=3)) {if (m==9) {he_date = he_date + day[d-4];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באלול ה\’תשס\”ה";}
	else if ((m==10 && d>=4)||(m==11 && d<=2)) {if (m==10) {he_date = he_date + day[d-3];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בתשרי ה\’תשס\”ו";}
	else if ((m==11 && d>=3)||(m==12 && d<=1)) {if (m==11) {he_date = he_date + day[d-2];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בחשון ה\’תשס\”ו";}
	else if (m==12 && d>=2) {he_date = he_date + day[d-1]; he_date = he_date + " " + "בכסלו ה\’תשס\”ו";}
	}
	else if (y==2006)
	{
	if (m==1 && d>=1 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "בטבת ה\’תשס\”ו";}
	else if ((m==1 && d>=30)||(m==2 && d<=28)) {if (m==1) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בשבט ה\’תשס\”ו";}
	else if (m==3 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "באדר ה\’תשס\”ו";}
	else if ((m==3 && d>=30)||(m==4 && d<=28)) {if (m==3) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בניסן ה\’תשס\”ו";}
	else if ((m==4 && d>=29)||(m==5 && d<=27)) {if (m==4) {he_date = he_date + day[d-28];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "באייר ה\’תשס\”ו";}
	else if ((m==5 && d>=28)||(m==6 && d<=26)) {if (m==5) {he_date = he_date + day[d-27];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בסיון ה\’תשס\”ו";}
	else if ((m==6 && d>=27)||(m==7 && d<=25)) {if (m==6) {he_date = he_date + day[d-26];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בתמוז ה\’תשס\”ו";}
	else if ((m==7 && d>=26)||(m==8 && d<=24)) {if (m==7) {he_date = he_date + day[d-25];}else {he_date = he_date + day[d+6];}he_date = he_date + " " + "באב ה\’תשס\”ו";}
	else if ((m==8 && d>=25)||(m==9 && d<=22)) {if (m==8) {he_date = he_date + day[d-24];}else {he_date = he_date + day[d+7];}he_date = he_date + " " + "באלול ה\’תשס\”ו";}
	else if ((m==9 && d>=23)||(m==10 && d<=22)) {if (m==9) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+8];}he_date = he_date + " " + "בתשרי ה\’תשס\”ז";}
	else if ((m==10 && d>=23)||(m==11 && d<=21)) {if (m==10) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בחשון ה\’תשס\”ז";}
	else if ((m==11 && d>=22)||(m==12&& d<=21)) {if (m==11) {he_date = he_date + day[d-21];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בכסלו ה\’תשס\”ז";}
	else if (m==12 && d>=22) {he_date = he_date + day[d-21]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	}
	else if (y==2007)
	{
	if (m==1 && d<=19) {he_date = he_date + day[d+10]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	else if ((m==1 && d>=20)||(m==2 && d<=18)) {if (m==1) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בשבט ה\’תשס\”ז";}
	else if ((m==2 && d>=19)||(m==3 && d<=19)) {if (m==2) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+10];}he_date = he_date + " " + "באדר ה\’תשס\”ז";}
	else if ((m==3 && d>=20)||(m==4 && d<=18)) {if (m==3) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בניסן ה\’תשס\”ז";}
	else if ((m==4 && d>=19)||(m==5 && d<=17)) {if (m==4) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "באייר ה\’תשס\”ז";}
	else if ((m==5 && d>=18)||(m==6 && d<=16)) {if (m==5) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בסיון ה\’תשס\”ז";}
	else if ((m==6 && d>=17)||(m==7 && d<=15)) {if (m==6) {he_date = he_date + day[d-16];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בתמוז ה\’תשס\”ז";}
	else if ((m==7 && d>=16)||(m==8 && d<=14)) {if (m==7) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "באב ה\’תשס\”ז";}
	else if ((m==8 && d>=15)||(m==9 && d<=12)) {if (m==8) {he_date = he_date + day[d-14];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "באלול ה\’תשס\”ז";}
	else if ((m==9 && d>=13)||(m==10 && d<=12)) {if (m==9) {he_date = he_date + day[d-12];}else {he_date = he_date + day[d+18];}he_date = he_date + " " + "בתשרי ה\’תשס\”ח";}	
	}
	document.write (he_date + " " + <%=Hour(today)%> + ":" + <%=minute(today)%>);
	</script>
	<!--סיום תאריך עברי-->
     </td>
     <td width="50%" align="right" bgcolor="#0066cC">
                 <table border="0" width="100%" cellspacing="0" cellpadding="0">
                 <tr>
                 <td width="100%" align="right" dir=rtl>
                 <font color="whiTE"><b>
                 <% 
                      call WhatForum(Fnumber)
                 %>
                 
                 </font></b>
                 </td>
                 </tr>
                 </table>
     </td>
     </tr>
     </table>
</td>
</tr>
<tr>
<td width="100%">
<p align="right">
<!--#include file="include/adovbs.inc"-->
<%
iPageSize =15
if request("page")="" then
	iPageCurrent = 1
else
	iPageCurrent = cint(request.querystring("page"))
end if



function WhatForum(Fnumber)
	call ConnectToDB()
	set rs_fn=server.createObject("adodb.recordset")
	sql="select forumid,forumname from ForumNames where forumid="&Fnumber
	rs_fn.open sql,conn
	response.write rs_fn("forumname")
	rs_fn.close
	set rs_fn=nothing
end function

image="<img src='images/Father.gif' border=0>"

sql="select id,ActualSunId,name,SenderEmail,subject,upload,PostedAt,BodyMessage,forumID,CurrentPhID from AllMessages WHERE forumid =" & FNumber& "  and CurrentPhID=0  order by id desc"
call ConnectToDB()
Rs.Open sql, conn,adOpenStatic, adLockReadOnly, adCmdText
RS.PageSize = iPageSize
RS.CacheSize = iPageSize

iPageCount = RS.PageCount

iRecordsShown = 0

%>
    <table width=100% cellspacing="0" cellpadding="0" border=0>
    <tr>
    <td align=right dir=rtl width="45%" valign="middle">
    <b><font face="Arial" color="#FF0000">
    <form method="GET" action="search.asp">
    <p align="right">
    &nbsp;
    <input type="text" name="q" size="15" style="background-color: #0066CC; color: #FFFFFF">&nbsp;
    <input border="0" src="images/Search.gif" name="I2" type="image"></p>
    <input type="HIDDEN" name="Fnumber" VALUE=<%=Fnumber %>>
    </form>
    </font></b>
    </td>
    <td align=right dir=rtl width="55%">
    <b>
    <font face="Arial" color="#FF0000">&nbsp;סימנים:&nbsp;&nbsp;&nbsp; </font><font face="Arial" size="2">קובץ מצורף</font>
    <font face="Arial" color="#FF0000"> <img border="0" src="images/clip.gif">&nbsp;
    </font><font face="Arial" size="2">הודעה
    חדשה</font>
    <font face="Arial" color="#FF0000"> <img border="0" src="images/new.gif">&nbsp;&nbsp;</font><font face="Arial">
    <font size="2">
    ללא 
    תוכן</font></font>
    <font face="Arial" color="#FF0000"> <img border="0" src="images/nada.gif"><br>
    &nbsp;&nbsp;&nbsp;&nbsp;</font></b>
    </td>
    </tr>
<tr>
<td width=100% align=center dir=rtl colspan=2>
   <%
'  זה בשביל הטג ליין
if not rsTag.EOF then
response.write "<a href="& rsTag("Taglink") &">"& rsTag("tag") &"</a>"
end if
rsTag.close
set rsTag=Nothing
' עד כאן טאג ליין
%> 
</td>
</tr>
<tr>
    <td align=right width="35%" >
    </td>
    <td align=right width="55%" >
<%
' מחלק את הדפים
if iPageCount>1 then
response.write "<u><b><font color=red>" & iPageCount & "&nbsp;</font></b>עמוד <B><font color=red>" & cint(ipagecount)-cint(iPageCurrent)+1 & "</font></B> מתוך<B></B></u><br>"
Thispage=cint(ipagecount)-cint(iPageCurrent)+1
end if
%>

&nbsp;&nbsp;

   </td>
   </tr>
   </table>
</td>
</tr>
<tr>
<td align=right>
&nbsp;  
<a href=NewMessage.asp?Fnumber=<%=Fnumber%>>  
<img border=0 src=images/add.gif>
</a>
<br>
</td>
</tr>
<%
If iPageCount = 0 Then
%>
<tr align=right>
<td>אין הודעות בפורום
</td>
</tr>
<%
else
	RS.AbsolutePage = iPageCurrent
	Do While iRecordsShown < iPageSize And Not RS.EOF
	
	
	' במקרה שאין קובץ
	if Rs("upload")=1 then
   file="<img border=0 src=images/clip.gif>"
   else
   file=""
   end if
   '        הודעה חדשה
 if day(Rs("postedAt"))=day(now()) And month(Rs("postedAt"))=month(now()) then
 newmes="<img border=0 src=images/new.gif>"
 else
 newmes=""
 end if
 

 '        ללא תוכן
   if trim(Rs("BodyMessage")) ="" then
   nada="<img src=images/nada.gif>"
   else
   nada=""
   end if

	SunId=rs("ActualSunId")
	ParentID=rs("id")
	name=rs("name")
	SenderEmail=rs("SenderEmail")
	subject=rs("subject")
	PostedAt=rs("PostedAt")
	'PostedAt1=RIGHT(PostedAt,10)
	%>
<tr align=right>
<td dir=rtl>
	<%
	' this line is for the big fathers
	response.write image & "&nbsp;<a href='ShowMessage.asp?id=" & parentID & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject & "</a>--&nbsp;"& file & "&nbsp;" & name & "&nbsp;<font size=1>" 
%>
	<!-- התחלה תאריך עברי -->
	<!-- גירסה 1.2 פועל עד חודש תשרי שנת תשס"ח -->
	<!-- http://planet.nana.co.il/he_date/ -->
	<script language="JavaScript">
	<% PostedAt=DateAdd("h",7,PostedAt)%>
	m=<%=Month(PostedAt)%>
	d=<%=Day(PostedAt)%>
	y=<%=Year(PostedAt)%>
	he_date="";
	var day = ['','א\’','ב\’','ג\’','ד\’','ה\’','ו\’','ז\’','ח\’','ט\’','י\’','י\”א','י\”ב','י\”ג','י\”ד','ט\”ו','ט\”ז','י\”ז','י\”ח','י\”ט','כ\’','כ\”א','כ\”ב','כ\”ג','כ\”ד','כ\”ה','כ\”ו','כ\”ז','כ\”ח','כ\”ט','ל\’']
	if (y==2004)
	{
	if ((m==6 && d>=20)||(m==7 && d<=18)) {if (m==6) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+11];}he_date = he_date + " " + "בתמוז ה\’תשס\”ד";}
	else if ((m==7 && d>=19)||(m==8 && d<=17)) {if (m==7) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+13];}he_date = he_date + " " + "באב ה\’תשס\”ד";}
	else if ((m==8 && d>=18)||(m==9 && d<=15)) {if (m==8) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "באלול ה\’תשס\”ד";}
	else if ((m==9 && d>=16)||(m==10 && d<=15)) {if (m==9) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+15];}he_date = he_date + " " + "בתשרי ה\’תשס\”ה";}
	else if ((m==10 && d>=16)||(m==11 && d<=13)) {if (m==10) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "בחשון ה\’תשס\”ה";}
	else if ((m==11 && d>=14)||(m==12 && d<=12)) {if (m==11) {he_date = he_date + day[d-13];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "בכסלו ה\’תשס\”ה";}
	else if (m==12 && d>=13) {he_date = he_date + day[d-12]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	}
	else if (y==2005)
	{
	if (m==1 && d<=10) {he_date = he_date + day[d+19]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	else if ((m==1 && d>=11)||(m==2 && d<=9)) {if (m==1) {he_date = he_date + day[d-10];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בשבט ה\’תשס\”ה";}
	else if ((m==2 && d>=10)||(m==3 && d<=11)) {if (m==2) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+19];}he_date = he_date + " " + "באדר א\’ ה\’תשס\”ה";}
	else if ((m==3 && d>=12)||(m==4 && d<=9)) {if (m==3) {he_date = he_date + day[d-11];}else {he_date = he_date + day[d+20];}he_date = he_date + " " + "באדר ב\’ ה\’תשס\”ה";}
	else if ((m==4 && d>=10)||(m==5 && d<=9)) {if (m==4) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בניסן ה\’תשס\”ה";}
	else if ((m==5 && d>=10)||(m==6 && d<=7)) {if (m==5) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+22];}he_date = he_date + " " + "באייר ה\’תשס\”ה";}
	else if ((m==6 && d>=8)||(m==7 && d<=7)) {if (m==6) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+23];}he_date = he_date + " " + "בסיון ה\’תשס\”ה";}
	else if ((m==7 && d>=8)||(m==8 && d<=5)) {if (m==7) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+24];}he_date = he_date + " " + "בתמוז ה\’תשס\”ה";}
	else if ((m==8 && d>=6)||(m==9 && d<=4)) {if (m==8) {he_date = he_date + day[d-5];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באב ה\’תשס\”ה";}
	else if ((m==9 && d>=5)||(m==10 && d<=3)) {if (m==9) {he_date = he_date + day[d-4];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באלול ה\’תשס\”ה";}
	else if ((m==10 && d>=4)||(m==11 && d<=2)) {if (m==10) {he_date = he_date + day[d-3];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בתשרי ה\’תשס\”ו";}
	else if ((m==11 && d>=3)||(m==12 && d<=1)) {if (m==11) {he_date = he_date + day[d-2];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בחשון ה\’תשס\”ו";}
	else if (m==12 && d>=2) {he_date = he_date + day[d-1]; he_date = he_date + " " + "בכסלו ה\’תשס\”ו";}
	}
	else if (y==2006)
	{
	if (m==1 && d>=1 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "בטבת ה\’תשס\”ו";}
	else if ((m==1 && d>=30)||(m==2 && d<=28)) {if (m==1) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בשבט ה\’תשס\”ו";}
	else if (m==3 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "באדר ה\’תשס\”ו";}
	else if ((m==3 && d>=30)||(m==4 && d<=28)) {if (m==3) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בניסן ה\’תשס\”ו";}
	else if ((m==4 && d>=29)||(m==5 && d<=27)) {if (m==4) {he_date = he_date + day[d-28];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "באייר ה\’תשס\”ו";}
	else if ((m==5 && d>=28)||(m==6 && d<=26)) {if (m==5) {he_date = he_date + day[d-27];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בסיון ה\’תשס\”ו";}
	else if ((m==6 && d>=27)||(m==7 && d<=25)) {if (m==6) {he_date = he_date + day[d-26];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בתמוז ה\’תשס\”ו";}
	else if ((m==7 && d>=26)||(m==8 && d<=24)) {if (m==7) {he_date = he_date + day[d-25];}else {he_date = he_date + day[d+6];}he_date = he_date + " " + "באב ה\’תשס\”ו";}
	else if ((m==8 && d>=25)||(m==9 && d<=22)) {if (m==8) {he_date = he_date + day[d-24];}else {he_date = he_date + day[d+7];}he_date = he_date + " " + "באלול ה\’תשס\”ו";}
	else if ((m==9 && d>=23)||(m==10 && d<=22)) {if (m==9) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+8];}he_date = he_date + " " + "בתשרי ה\’תשס\”ז";}
	else if ((m==10 && d>=23)||(m==11 && d<=21)) {if (m==10) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בחשון ה\’תשס\”ז";}
	else if ((m==11 && d>=22)||(m==12&& d<=21)) {if (m==11) {he_date = he_date + day[d-21];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בכסלו ה\’תשס\”ז";}
	else if (m==12 && d>=22) {he_date = he_date + day[d-21]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	}
	else if (y==2007)
	{
	if (m==1 && d<=19) {he_date = he_date + day[d+10]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	else if ((m==1 && d>=20)||(m==2 && d<=18)) {if (m==1) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בשבט ה\’תשס\”ז";}
	else if ((m==2 && d>=19)||(m==3 && d<=19)) {if (m==2) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+10];}he_date = he_date + " " + "באדר ה\’תשס\”ז";}
	else if ((m==3 && d>=20)||(m==4 && d<=18)) {if (m==3) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בניסן ה\’תשס\”ז";}
	else if ((m==4 && d>=19)||(m==5 && d<=17)) {if (m==4) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "באייר ה\’תשס\”ז";}
	else if ((m==5 && d>=18)||(m==6 && d<=16)) {if (m==5) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בסיון ה\’תשס\”ז";}
	else if ((m==6 && d>=17)||(m==7 && d<=15)) {if (m==6) {he_date = he_date + day[d-16];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בתמוז ה\’תשס\”ז";}
	else if ((m==7 && d>=16)||(m==8 && d<=14)) {if (m==7) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "באב ה\’תשס\”ז";}
	else if ((m==8 && d>=15)||(m==9 && d<=12)) {if (m==8) {he_date = he_date + day[d-14];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "באלול ה\’תשס\”ז";}
	else if ((m==9 && d>=13)||(m==10 && d<=12)) {if (m==9) {he_date = he_date + day[d-12];}else {he_date = he_date + day[d+18];}he_date = he_date + " " + "בתשרי ה\’תשס\”ח";}	
	}
	document.write (he_date + " " + <%=Hour(PostedAt)%> + ":" + <%=minute(PostedAt)%>);
	</script>
	<!--סיום תאריך עברי-->


	<%response.write "</font>&nbsp;"&nada&newmes%>
</td>
</tr>
	<%
	call DispMess(1,ParentID)
	rs.movenext
	iRecordsShown = iRecordsShown+1
	loop
end if
call close()
%>
<tr>
<td>
  <div align="center">
    <table border="0" cellpadding="0" cellspacing="0" width="100%">
      <tr>
      <td align=center width=100%>

 <%
 if ipagecurrent=ipagecount then
 backpage=ipagecount
 else
 backpage=cint(ipagecurrent)+1
 end if

 if ipagecurrent=1 then
 nextpage=1
 else
 nextpage=cint(ipagecurrent)-1
 end if

 if iPageCount>1 then
 %>
 <%
 response.write "<a style=""color: #0066CC"" href=all.asp?Fnumber="& Fnumber & "&page="& ipagecount &"><<<</a>"
 response.write "&nbsp;&nbsp;<a style=""color: #0066CC"" href=all.asp?Fnumber="& Fnumber & "&page="& backpage  &"><<</a>&nbsp;&nbsp;"
 
'</td>
'<td align=center width="70%" >

 
 for i=1 to ipagecount
 
 if i>thispage-4 And i<thispage+4 then
 if i<>thispage then
	response.write "  <a style=""color: #0066CC"" href='All.asp?Fnumber="&Fnumber&"&page="& cint(ipagecount)-cint(i)+1  &"'>" & i & "</a>"
 else
	response.write "  &nbsp;<font color=#FF0000 size=3>"& i &"</font>&nbsp;"
 end if
 end if
 %>
 <%
 next
 
 '</td>
 '<td align=center width="15%" >
 
 response.write "&nbsp;&nbsp;<a style=""color: #0066CC"" href=all.asp?Fnumber="& Fnumber & "&page="& NextPage  &">>></a>"
 response.write "&nbsp;&nbsp;<a style=""color: #0066CC"" href=all.asp?Fnumber="& Fnumber & "&page=1>>>>></a>"
 end if
 %>

</td>
    </table>
  </div>
</td>
</tr>
</table>
<br>
<!--#include file="include/footer.asp"-->

