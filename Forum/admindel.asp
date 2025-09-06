<!--#include file=include/adminfuncs.asp-->
<%
Fnumber = request("Fnumber")
ConnectToDB()
Sql="select * from forumnames where forumId="&Fnumber  
rs.open sql,conn
    username=Rs("username")
if session("Admin")="GOOD" OR Session("username")=username then


session("SrcUrl")=request.ServerVariables("HTTP_REFERER")

id=request("id")
Fnumber=request("fnumber")
actualsunid=request("sunid")
delforum=request("delForum")
call connecttodb()
if delForum="YES" then   '    מחיקת פורומים
sql="delete from ForumNames where Forumid="& Fnumber
conn.execute(sql)
sql="delete from allmessages where ForumId="& Fnumber
conn.execute(sql) 
else      '  מחיקת הודעות
sql="delete from allmessages where id="& id 
conn.execute(sql)
sql1="delete from allmessages where actualsunid="&id
conn.execute(sql1)
end if
Response.Redirect session("SrcUrl")
%>

<%
else
if session("page")="User" then
Response.Redirect "login.asp"
else
Response.Redirect "adminlogin.asp"
end if
end if
%>