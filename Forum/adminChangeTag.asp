<!--#include file="include/adminfuncs.asp"-->
<%
response.buffer=true

redir=request.ServerVariables("HTTP_REFERER")
tag=request("tag")
taglink=request("taglink")
Fnumber = request("Fnumber")
ConnectToDB()
Sql="select * from forumnames where forumId="&Fnumber   
rs.open sql,conn
username=Rs("username")
if session("Admin")="GOOD" OR Session("username")=username then
sqlTag="update forumnames set tag='"&tag&"',taglink='"&taglink&"' where forumid="&Fnumber
conn.execute(sqlTag)  
end if
response.redirect redir

%>
