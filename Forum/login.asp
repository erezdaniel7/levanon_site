<%
Response.Buffer=true
username=Request.Form("Username")
password=Request.Form("password")
%>
<!--#include file="include/adminHEADER.asp"-->
<!--#include file="include/funcs.asp"-->
<HTML>
<HEAD>
<META NAME="GENERATOR" Content="Microsoft FrontPage 4.0">
</HEAD>
<BODY>
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <%
ConnectToDB()
if username<>"" and password<>"" then
Sql="select * from forumnames where username='"&username&"' and password='"&password&"'"
rs.open sql,conn
  if rs.eof then
    response.write "<tr><td width=""100%"" align=CENTER>שם משתמש או סיסמה לא נכונים</td></tr>"
  else  ' נמצא מנהל כזה
    Fnumber=Rs("Forumid")
    session("username")=rs("username")
    session("page")="User"
    response.redirect "adminall.asp?Fnumber="&Fnumber
  end if
end if
 
  %>
  <tr>
    <td width="100%">
      <form method="POST">
       <p align="center"><input type="text" name="UserName" size="20">שם
        משתמש<br>
        <input type="password" name="password" size="20">סיסמה&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <br>
        <input type="submit" value="Submit" name="B1"></p>
      </form>
      <p align="center">&nbsp;</td>
  </tr>
</table>

</BODY>
</HTML>
