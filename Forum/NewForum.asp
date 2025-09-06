<!--#include file="include/funcs.asp"-->

<%
session("SrcUrl")=request.ServerVariables("HTTP_REFERER")
call connecttodb()
conn.execute "insert into ForumNames(ForumName,username,password) VALUES('"&request("ForumName")&"','"&request("username")&"','"&request("password")&"')"
Response.Redirect session("SrcUrl")
%>
