<!--#include file="include/funcs.asp"-->
<html>

<head>
<meta http-equiv="Content-Language" content="he">
<meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
<title>פורום משפחת לבנון</title>
<link rel='stylesheet' href='include/style.css'>
</head>
<!--#include file="include/Header.asp"-->
<body bgcolor=white text=black>

<table border="0" width="100%" cellspacing="0" cellpadding="0">
<tr>
    <td width="100%" align="right">

    </td>
  </tr> 
<tr>
    <td width="100%" align="right">
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <tr>
    <td width="18%"></td>
    <td width="82%" align="right">
      <table border="0" width="100%" bgcolor="#0066cc" cellspacing="0" cellpadding="0">
        <tr>
          <td width="10%" align="left"><img border="0" src="images/LeftTop.gif"></td>
          <td width="25%"><font face="Arial" color="#FFFFFF" size="1">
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
</font></td>
          <td width="65%" align="right" DIR=RTL><b>
<font face="Arial" color="#FFFFFF" size="3">
תוצאות החיפוש:</font></b></td>
        </tr>
      </table>
    </td>
  </tr>
</table>

    </td>
  </tr> 
<tr>
    <td width="100%" align="right" dir=rtl>

    &nbsp;&nbsp;&nbsp;&nbsp;<br>
    &nbsp;&nbsp;

    </td>
  </tr> 
<tr>
    <td width="100%" align="right" dir=rtl>

    <a href="javascript:history.go(-1)"><img border="0" src="images/back.gif"><br>
    </a>&nbsp;&nbsp;&nbsp;&nbsp;

    </td>
  </tr> 
<%
dim bodymessage
Flag=0
q=trim(request("q"))
size=len(q)
if size<3 then
Response.Write "<tr><td><font color=red><center>מילת החיפוש שכתבת קצרה מדי<BR>חזור אחורה ותהיה יותר ממוקד<BR></td></tr>"
Response.End
end if 
Fnumber=Cint(request("Fnumber"))
image="<img src=images/SunBall.gif>"


call connecttodb()
set rssearch=createobject("ADODB.recordset")
SqlSearch="select * from AllMessages where forumid=" &Fnumber& " order by id desc" 
RsSearch.open sqlsearch,conn


do until rsSearch.eof
' ללא תוכן

xxx=RsSearch("Bodymessage")
if xxx="" then
    nada="<img src=images/nada.gif>"
  else
    nada=""
end if


' במקרה שיש קובץ
   if RsSearch("upload")=1 then
   file="<img border=0 src=images/clip.gif>"
   else
   file=""
   end if
SunId=rssearch("ActualSunId")
name=rssearch("name")
PostedAt=rssearch("PostedAt")
parentID=rssearch("id")

subject=rsSearch("subject")
subject=replace(subject,q,"<font color=red>"&q&"</font>")

if instr(1,xxx,q,1)<>0 or instr(1,subject,q,1)<>0 then
Flag=Flag+1    ' מונה תוצאות

%>
 <tr>
    <td width="100%" align="right" dir=rtl>
    </td>
  </tr>
 <tr>
    <td width="100%" align="right" dir=rtl>
	<%response.write image & "&nbsp;<a href='ShowMessage.asp?id=" & parentID & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject & "</a>--&nbsp;"& file & "&nbsp;" & name & "&nbsp;<font size=1>"%>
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
	<% response.write "</font>&nbsp;"&nada%>
    </td>
  </tr>
<%
end if
rssearch.MoveNext 
loop 
'Response.End 

%>

  <tr>
    <td width="100%" align="center" dir=rtl>
<font color="#0000FF" face="Arial" size="4">
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
<br>
נמצאו <%=Flag %> תוצאות העונות למילת החיפוש "<%=q%>"</font>

    </td>
  </tr>
  
</table>
<!--#include file="include/footer.asp"-->
