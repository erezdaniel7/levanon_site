<%
if session("Admin")<>"GOOD" then
Response.Redirect "adminlogin.asp"
end if
%>

<!--#include file="include/funcs.asp"-->
<html>
<head>
<meta http-equiv="Content-Language" content="he">
<meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
<title>פורום משפחת לבנון</title>
<link rel='stylesheet' href='include/style.css'>
</head>
 <!--#include file="include/adminHeader.asp"-->
<body>
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <tr>
    <td width="100%"></td>
  </tr>
  <tr>
    <td width="100%">
      <table border="0" width="100%" cellspacing="0" cellpadding="0">
        <tr>
          <td width="100%">
          <table border="0" width="100%" cellspacing="0" cellpadding="0">
            <tr>
              <td width="15%"></td>
              <td width="5%" align="left" bgcolor="#c0c0c0">
              <IMG border=0 src="images/LeftTop.gif">
              </td>
              <td width="30%" align="left" bgcolor="#c0c0c0"><font size=1><b>
              <%=now()%></b></font></td>
              <td width="50%" align="right" bgcolor="#c0c0c0">
              
              <table border="0" width="100%" cellspacing="0" cellpadding="0">
                <tr>
                  <td width="100%" align="right" dir=rtl>
                  <font color="#000000"><b>
                 <font face="Arial" size="3">רשימת הפורומים</font></b><font face="Arial" size="3" color=red> -ממשק 
                מנהל
                 </font>
                  </font>
                  </td>
                </tr>
              </table>
              
              </td>
            </tr>
          </table>
          
          </td>
        </tr>
      </table>
    </td>
  </tr>
  <tr>
    <td width="100%"></td>
  </tr>
  <tr>
    <td width="100%"></td>
  </tr>
  <tr>
    <td width="100%" align="middle" DIR=rtl>
    </td>
  </tr>
<!--#include file="include/adovbs.inc"-->
<%
function totalMessages(Fnumber)
	dim conn1,rs1,totalRecords
	Set RS1 = server.CreateObject("ADODB.Recordset") 
	sql="select * from ALLMESSAGES where forumID="&Fnumber
	rs1.ActiveConnection = Conn
	rs1.open sql,,adOpenStatic, adLockReadOnly 
	totalRecords=rs1.RecordCount 
	response.write totalRecords
       
end function

sql="select * from ForumNames order by forumid"
call connectTODB()
rs.open sql,conn

if rs.eof and rs.bof then
	response.write "אין פורומים ברשימה"
else
response.write "<tr><td DIR=RTL align=center><br><b><font color=red size=5>בחר פורום אותו ברצונך לערוך</td></tr>"
	do while not rs.eof
	id=rs("forumid")
	name=rs("forumname")
	username=rs("username")
	response.write "<tr><td DIR=RTL><CENTER><br>"
	    response.write  "<font size=4><B>"& name & "</b></font><font color=red size=2  FACE=ARIAL>&nbsp;"  
		response.write  totalMessages(id)&"&nbsp;הודעות&nbsp;&nbsp;בהנהלת&nbsp;"&username&"<BR><a href=admindel.asp?Fnumber="&id&"&delForum=YES>מחק פורום</a>"
	    Response.Write  "&nbsp;<a href='adminALL.asp?Fnumber=" & id & "'>ערוך פורום</a>"
	response.write "</tr>"
	rs.movenext
	loop
end if
CALL CLOSE()
%>
<TR>
<TD align=center>
<form action=newforum.asp method=post><BR><BR><B><font size="4" color="#0000FF" face="Arial">הוסף פורום<br>
  </font><font color="red" face="Arial" size="2">אם ברצונך להוסיף
  פורומים עם מנהלים נפרדים יש להגדיר שם
  משתמש לכל מנהל פורום<br>
  מטעמי בטיחות, חובה להכניס שם מנהל לכל פורום
  ופורום</font></b>
  <table border="0" width="100%" cellspacing="0" cellpadding="0">
    <tr>
      <td width="20%"></td>
      <td width="20%"><b><font color="#0000FF">סיסמה</font></b></td>
      <td width="20%"><font color="#0000FF"><b>שם משתמש </b></font></td>
      <td width="20%"><font color="#0000FF"><b>שם הפורום</b></font></td>
      <td width="20%"></td>
    </tr>
    <tr>
      <td width="20%"></td>
      <td width="20%"><B><font color=red><input type="password" name="password" size="20"></font></td>
        <td width="20%"><B><font color=red><input type="text" name="username" size="20"></font></td>
          <td width="20%"><B><input type=text size=20 name=ForumName value="שם הפורום" dir=rtl></td>
            <td width="20%"></td>
          </tr>
        </table>
        <p><B><font color=red><BR>
        </font><BR>
<input type=submit value=הוסף>
        </p>
</form>
</td>   
</tr>    
    
    
    
</table>
<br><br><br><br><br><br> 
<br><br><br><br><br><br><!--#include file="include/footer.asp"--></BODY></HTML>
