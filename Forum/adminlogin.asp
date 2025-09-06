<%
Response.Buffer=true
%>
<!--#include file="include/adminHEADER.asp"-->
<HTML>
<HEAD>
<META NAME="GENERATOR" Content="Microsoft FrontPage 4.0">
</HEAD>
<BODY>
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <%
  if Request.Form("Username")="levanon" and Request.Form("password")="lzpd01" then
  Session("Admin")="GOOD"
  Response.Redirect "admindefault.asp"
  else
  Session("Admin")="BAD"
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
