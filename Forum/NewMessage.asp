<!--#include file="include/funcs.asp"-->
<%
response.buffer=true

Cemail=Request.cookies("forum")("Cemail")
Cname=Request.cookies("forum")("Cname")
Cicq=Request.cookies("forum")("Cicq")
Fnumber=request("Fnumber")
function hebEncode(txt) 
dim i, p, pAsc 
hebEncode ="" 
for i = 1 to len(txt) 
p = mid(txt,i,1) 
pAsc = asc(p) 
if pAsc<224 or pAsc>250 then p = server.htmlEncode(p) 
hebEncode = hebEncode & p 
next 
end function 

function WhatForum(id)
	call ConnectToDB()
	set rs_fn=server.createObject("adodb.recordset")
	sql="select forumid,forumname from ForumNames where forumid="&id
	rs_fn.open sql,conn
	response.write rs_fn("forumname")
	rs_fn.close
	set rs_fn=nothing
end function

%>
<html>

<head>
<meta http-equiv="Content-Language" content="he">
<meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
<title>פורום משפחת לבנון</title>
<link rel='stylesheet' href='include/style.css'>
</head>
 <!--#include file="include/Header.asp"-->
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <tr>
    <td >&nbsp;</td>
   
  </tr>
  <tr>
    <td width="82%" valign="top" align="right" colspan="2">
     
      
    <div align="center">
      <center>
      <table border="0" width="97%" cellspacing="0" cellpadding="0">
        <tr>
          <td width="100%"></td>
        </tr>
        <tr>
          <td width="100%">
            <table border="0" width="100%" cellspacing="0" cellpadding="0">
              <tr>
                <td width="5%" align="left"></td>
                <td width="90%">
                  <table border="0" width="100%" cellspacing="0" cellpadding="0">
                    <tr>
                      <td width="12%"></td>
                      <td width="54%">
                        <table border="0" width="100%" cellspacing="0" cellpadding="0" bgcolor="#0066cc">
                          <tr>
                            <td width="12%" align="left"><img border="0" src="images/LeftTop.gif" width="20" height="20"></td>
                            <td width="88%" align="left">
                             <font size=2 color=WHITE>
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
                                 </font>

                            </td>
                          </tr>
                        </table>
                      </td>
                      <td width="34%" bgcolor="#0066CC" align="right" dir=rtl><font color="#FFFFFF">
                      <b>
                      <% 
                      call WhatForum(Fnumber)
                      %>
                      
                      </b></font></td>
                    </tr>
                  </table>
                </td>
                <td width="5%" align="right" bgcolor="#0066CC">&nbsp;</td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td width="100%">&nbsp;&nbsp;&nbsp;</td>
        </tr>
      </center>
        <tr>
          <td width="100%">
            <table border="0" width="100%" cellspacing="0" cellpadding="0">
              <tr>
                <td width="100%" align="right">
                
<%
'Response.CacheControl = "no-cache" 
'Response.AddHeader "Pragma", "no-cache" 
'Response.Expires = -1 
dim useraction,Fnumber,action,id,SunId
dim BodyMessage,name,subject
dim sql_maxid,rs_maxid,maxid
id=request("id")
SunId=request("SunId")
if id="" then
	action="NewMessage.asp?action=save"
else
	action="NewMessage.asp?action=replay"
end if
userAction=request("action")


select case userAction
case "save"
	call ConnectToDB()
	
	BodyMessage=request.form("message")
	BodyMessage=hebencode(BodyMessage)
	if instr(1,bodymessage,"StartCode",0)<>0 and instr(1,bodymessage,"EndCode",0)<>0 then
	BodyMessage=replace(bodymessage,"StartCode","<table border=1 width=100% bgcolor=#0066cc><tr><td dir=ltr><font color=white face=arial>",1)
	BodyMessage=replace(bodymessage,"EndCode","</font></td></tr></table>",1)
    end if
    
    BodyMessage=replace(bodymessage,"'","&acute;")
	name=hebencode(request.form("name"))
	name = replace(name,"'","&acute;")
	subject=hebencode(request.form("subject"))
	subject = replace(subject,"'","&acute;")
        
	icq=hebencode(request("icq"))
	
	'   סמיילים
	if instr(1,bodymessage,";",1)<>0 or instr(1,subject,";",1)<>0 then
	
	subject=replace(subject,";--","<img border=0 src=smiles/1.gif>",1,1)
	BodyMessage=replace(bodymessage,";--","<img border=0 src=smiles/1.gif>")
	
	subject=replace(subject,"-;-","<img border=0 src=smiles/2.gif>",1,1)
	BodyMessage=replace(bodymessage,"-;-","<img border=0 src=smiles/2.gif>")
	
	subject=replace(subject,"--;","<img border=0 src=smiles/3.gif>",1,1)
	BodyMessage=replace(bodymessage,"--;","<img border=0 src=smiles/3.gif>")
	
	subject=replace(subject,";[[","<img border=0 src=smiles/5.gif>",1,1)
	BodyMessage=replace(bodymessage,";[[","<img border=0 src=smiles/5.gif>")
	
	subject=replace(subject,"[;[","<img border=0 src=smiles/6.gif>",1,1)
	BodyMessage=replace(bodymessage,"[;[","<img border=0 src=smiles/6.gif>")
	
	subject=replace(subject,"[[;","<img border=0 src=smiles/7.gif>",1,1)
	BodyMessage=replace(bodymessage,"[[;","<img border=0 src=smiles/7.gif>")
	
	subject=replace(subject,";]]","<img border=0 src=smiles/15.gif>",1,1)
	BodyMessage=replace(bodymessage,";]]","<img border=0 src=smiles/15.gif>")
	
	subject=replace(subject,"];]","<img border=0 src=smiles/10.gif>",1,1)
	BodyMessage=replace(bodymessage,"];]","<img border=0 src=smiles/10.gif>")
	
	subject=replace(subject,"]];","<img border=0 src=smiles/11.gif>",1,1)
	BodyMessage=replace(bodymessage,"]];","<img border=0 src=smiles/11.gif>")
	
	subject=replace(subject,";ff","<img border=0 src=smiles/13.gif>",1,1)
	BodyMessage=replace(bodymessage,";ff","<img border=0 src=smiles/13.gif>")
	
	subject=replace(subject,"f;f","<img border=0 src=smiles/14.gif>",1,1)
	BodyMessage=replace(bodymessage,"f;f","<img border=0 src=smiles/14.gif>")
	
	subject=replace(subject,";gg","<img border=0 src=smiles/17.gif>",1,1)
	BodyMessage=replace(bodymessage,";gg","<img border=0 src=smiles/17.gif>")
	
	subject=replace(subject,"g;g","<img border=0 src=smiles/16.gif>",1,1)
	BodyMessage=replace(bodymessage,"g;g","<img border=0 src=smiles/16.gif>")

   subject=replace(subject,";qq","<img border=0 src=smiles/19.gif>",1,1)
	BodyMessage=replace(bodymessage,";qq","<img border=0 src=smiles/19.gif>")
	
	subject=replace(subject,"q;q","<img border=0 src=smiles/18.gif>",1,1)
	BodyMessage=replace(bodymessage,"q;q","<img border=0 src=smiles/18.gif>")


	
	end if

	
	
	
	
	upload=request("upload")
	  
	  response.cookies("forum").Expires = #01/01/2002#
     response.cookies("forum")("Cname")=name 
     response.cookies("forum")("Cemail")= request.form("Email")
     response.cookies("forum")("Cicq")= icq
if TRIM(upload)="" then
upload="0"
end if
bodymessage=InsertHyperlinks(bodymessage)
if trim(session("spam"))<>trim(subject) then
conn.execute("insert into allmessages(name,subject,SenderEmail,PostedAt,BodyMessage,CurrentPhID,ActualSunId,forumID,upload,url,icq) values('" & name & "','" & subject & "','" & request("email") & "','" & now() & "','" & bodymessage & "','0','0','" & request.form("Fnumber") & "','" & upload &"','" & request("url") &"','"& icq &"')")	
else
response.redirect "All.asp?Fnumber="&Fnumber
end if
session("spam")=subject
	if upload="0" then
	response.redirect "All.asp?Fnumber="&Fnumber
	else
	SQL="SELECT  ID FROM ALLMESSAGES ORDER BY ID DESC "
	RS.OPEN SQL,CONN
	Ids=rs("id")
	'Ids=Ids+1
	response.redirect "addfile.asp?Fnumber="& Fnumber &"&UploadId=" & IDS
	end if
	call close()
	case "replay"
	
	Fnumber=request.form("Fnumber")
	id=request.form("id")
	upload=request("upload")

	
	call ConnectToDB()
	'sql="select ID from AllMessages ORDER BY ID DESC"
	'RS.Open sql, Conn' , adOpenStatic, adLockOptimistic
	icq=hebencode(request("icq"))
	BodyMessage=request.form("message")
	BodyMessage=hebencode(BodyMessage)
	if instr(1,bodymessage,"StartCode",0)<>0 and instr(1,bodymessage,"EndCode",0)<>0 then
	BodyMessage=replace(bodymessage,"StartCode","<table border=1 width=100% bgcolor=#0066cc><tr><td dir=ltr><font color=white face=arial>",1)
	BodyMessage=replace(bodymessage,"EndCode","</font></td></tr></table>",1)
    end if
    
    BodyMessage=replace(bodymessage,"'","&acute;")
		
	name=hebencode(request.form("name"))
	name = replace(name,"'","&acute;")
	subject=hebencode(request.form("subject"))
	subject = replace(subject,"'","&acute;")
	'subject=hebencode(request.form("subject"))
	'   סמיילים
	if instr(1,bodymessage,";",1)<>0 or instr(1,subject,";",1)<>0 then
	
	subject=replace(subject,";--","<img border=0 src=smiles/1.gif>",1,1)
	BodyMessage=replace(bodymessage,";--","<img border=0 src=smiles/1.gif>")
	
	subject=replace(subject,"-;-","<img border=0 src=smiles/2.gif>",1,1)
	BodyMessage=replace(bodymessage,"-;-","<img border=0 src=smiles/2.gif>")
	
	subject=replace(subject,"--;","<img border=0 src=smiles/3.gif>",1,1)
	BodyMessage=replace(bodymessage,"--;","<img border=0 src=smiles/3.gif>")
	
	subject=replace(subject,";[[","<img border=0 src=smiles/5.gif>",1,1)
	BodyMessage=replace(bodymessage,";[[","<img border=0 src=smiles/5.gif>")
	
	subject=replace(subject,"[;[","<img border=0 src=smiles/6.gif>",1,1)
	BodyMessage=replace(bodymessage,"[;[","<img border=0 src=smiles/6.gif>")
	
	subject=replace(subject,"[[;","<img border=0 src=smiles/7.gif>",1,1)
	BodyMessage=replace(bodymessage,"[[;","<img border=0 src=smiles/7.gif>")
	
	subject=replace(subject,";]]","<img border=0 src=smiles/15.gif>",1,1)
	BodyMessage=replace(bodymessage,";]]","<img border=0 src=smiles/15.gif>")
	
	subject=replace(subject,"];]","<img border=0 src=smiles/10.gif>",1,1)
	BodyMessage=replace(bodymessage,"];]","<img border=0 src=smiles/10.gif>")
	
	subject=replace(subject,"]];","<img border=0 src=smiles/11.gif>",1,1)
	BodyMessage=replace(bodymessage,"]];","<img border=0 src=smiles/11.gif>")
	
	subject=replace(subject,";ff","<img border=0 src=smiles/13.gif>",1,1)
	BodyMessage=replace(bodymessage,";ff","<img border=0 src=smiles/13.gif>")
	
	subject=replace(subject,"f;f","<img border=0 src=smiles/14.gif>",1,1)
	BodyMessage=replace(bodymessage,"f;f","<img border=0 src=smiles/14.gif>")
	
	subject=replace(subject,";gg","<img border=0 src=smiles/17.gif>",1,1)
	BodyMessage=replace(bodymessage,";gg","<img border=0 src=smiles/17.gif>")
	
	subject=replace(subject,"g;g","<img border=0 src=smiles/16.gif>",1,1)
	BodyMessage=replace(bodymessage,"g;g","<img border=0 src=smiles/16.gif>")

         subject=replace(subject,";qq","<img border=0 src=smiles/19.gif>",1,1)
	BodyMessage=replace(bodymessage,";qq","<img border=0 src=smiles/19.gif>")
	
	subject=replace(subject,"q;q","<img border=0 src=smiles/18.gif>",1,1)
	BodyMessage=replace(bodymessage,"q;q","<img border=0 src=smiles/18.gif>")


	
	end if
	
	SunId=request.form("SunId")
	
	if SunId=0 then
		SunId=id
	end if
	 response.cookies("forum").Expires = #01/01/2002#
    response.cookies("forum")("Cname")=name 
    response.cookies("forum")("Cemail")= request.form("Email")
    response.cookies("forum")("Cicq")= icq
if TRIM(upload)="" then
upload="0"
end if
bodymessage=InsertHyperlinks(bodymessage)
	conn.execute("insert into allmessages(name,subject,SenderEmail,PostedAt,BodyMessage,CurrentPhID,ActualSunId,forumID,upload,url,icq) values('" & name & "','" & subject & "','" & request("email") & "','" & now() & "','" & bodymessage & "','" & id & "','" & SunId &"','" & request.form("Fnumber") & "','" & upload &"','" & request("url") & "','"& icq &"')")		
	if upload=0 then
	response.redirect "All.asp?Fnumber="&Fnumber
	else
	SQL="SELECT  ID FROM ALLMESSAGES ORDER BY ID DESC "
	RS.OPEN SQL,CONN
	Ids=rs("id")
	'Ids=Ids+1
	response.redirect "addfile.asp?Fnumber="& Fnumber &"&UploadId=" & IDS
	end if
	call close()
	'response.redirect "All.asp?Fnumber="&Fnumber
end select
'dim requireFldSign
'requireFldSign="<font color='red'>*</font>"
%>
<script language="javascript">
function FncSubmit(){
var name=document.FrmAdd.name.value;
var subject=document.FrmAdd.subject.value;
var email=document.FrmAdd.email.value;
if (name==""){
alert("אנא מלא את שמך")
document.FrmAdd.name.focus()
return false

        }
        
if (subject==""){
alert("אנא הקלד נושא להודעה")
document.FrmAdd.subject.focus()
return false
        }
        
        if (email!=""){
        if (email.indexOf('@', 0) == -1 || email.indexOf('.', 0) == -1){ 
        alert("כתובת דואר לא חוקית");
document.FrmAdd.email.focus()
return false
                        }
                }
        
}
</script>
<table border=0 width=729 cellpadding=0 cellspacing=0 align=right>
<tr>
<td width=645 align=right colspan="2">
<br><br>
</td>
</tr>
<form name=FrmAdd action=<%=action %> method=post onsubmit="return FncSubmit()">
<input type=hidden name=Fnumber value=<%=Fnumber%>>
<input type=hidden name=id value=<%=id%>>
<input type=hidden name=SunId value=<%=SunId%>>

<tr align=right>
<td align=right width="645" colspan="2">
<font face='Arial (Hebrew)' , 'David'>
<input type='text' dir=rtl name='name' maxlength='20' size=23 value="<%=Cname%>"></font>
</td>
<td dir=rtl width="80"><font face="Arial"><b>*שם:</b></font>
</tr>
<tr align=right>
<td width="645" colspan="2">
<font face=Arial (Hebrew) , David>
<input type='text' name='email' maxlength='28' size=23 value="<%=Cemail%>"></font>
</td>
<td dir=rtl valign="bottom" width="80"><b><font face="Arial">Email</font></b>
</tr>
<tr align=right><td width="645" colspan="2">
<font face=Arial (Hebrew) , David>
<input type='text' name='icq' maxlength='28' size=23 value="<%=Cicq%> "></font>
  </td>
<td dir=rtl valign="bottom" width="80"><b><font face="Arial">Icq</font></b></tr>
<tr align=right><td width="645" colspan="2">
<font face='Arial (Hebrew)' , 'David'>
<input type='text' dir=rtl name='subject' maxlength='49' size=50></font></td>
<td dir=rtl valign="bottom" width="80"><b><font face="Arial">*נושא:</font></b></tr>
<tr align=right><td valign=top width="323" dir=rtl>
    <div align="center">
      <center><font size="3"> <br>
      </font>

      <font color="#0066CC" size="2" face="Arial">סמיילי בפורום:</font><font size="3"> <br>
      <a href="javascript:openWindow('smiles.html', 'remote');"><img border="0" src="images/Bigsmile.gif" width="69" height="65"></a>
      &nbsp;</font>

      </center>
    </div>
    
  </td>
       <td valign=top width="322"> <font face='Arial (Hebrew)' , 'David'> 
        <textarea dir=rtl cols=63 rows=15 name='message' maxlength='20' size=23 wrap='Physical'>
</textarea>
        </font> 
  
          <script language="JavaScript">
	<!-- hide from JavaScript-challenged browsers
	function openWindow(url, name) {
	  popupWin = window.open(url, name, 'resizable,width=310,height=400')
	}
	// done hiding -->
	</script>
     
        <p></p>
</td>
<td width="80"><font face="Arial"><b>:הודעה</b></font></tr>

<tr align=right><td colspan=3 width="727"><br>
    <font color="#FF0000" face="Arial"><b>
<br>
    </b></font>
</tr>
<tr align=right><td colspan=3 width="727">
<font color="#FF0000" face="Arial"><b>
&nbsp;לחץ כאן אם ברצונך להוסיף קובץ<input type='checkbox' name='upload' value='1'>
<br>
</b></font>
</tr>
<tr align=right><td colspan=3 align="center" width="727">
<font face="Arial" color="#FF0000"><b>
:הוסף קישור</b></font>
</tr>
<tr align=right><td colspan=3 align="center" width="727">
<font face='Arial (Hebrew)' , 'David'>
<input type='text' name='url'  size=50 value="http://"><br>
</font>
</tr>
<tr align=right><td colspan=3 align="center" width="727"><br>
    <font face='Courier New (Hebrew)' size='-2'>&nbsp;&nbsp;&nbsp; <input border="0" src="images/FrmAdd.gif" name="I1" type="image" width="80" height="20">
</font></form>
  
</tr></table>
<table border=0 width=100% cellpadding=0 cellspacing=0><tr align=right><td>
<font size="3">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
</font><a href="ALL.asp?Fnumber=<%=Fnumber%>">
<img border="0" src="images/back.gif"></a>
 &nbsp;&nbsp; 
</tr>
</table>
</table>
</table>
<!--#include file=include/footer.asp-->

