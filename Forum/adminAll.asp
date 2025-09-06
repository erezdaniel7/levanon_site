<!--#include file="include/adminfuncs.asp"-->
<%
response.buffer=true
Fnumber = request("Fnumber")
ConnectToDB()
Sql="select * from forumnames where forumId="&Fnumber   '&"'" '
rs.open sql,conn
    username=Rs("username")
if session("Admin")="GOOD" OR Session("username")=username then

%>

<html>
<head>
<meta http-equiv="Content-Language" content="he">
<meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
<META HTTP-EQUIV="Pragma" CONTENT="no-cache"> 
<title>פורום משפחת לבנון</title>
<link rel='stylesheet' href='include/style.css'>
</head>
 <!--#include file="include/adminHeader.asp"-->
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <tr>
    <td width="82%" valign="top" align="right">
     
      
    <div align="center">
      <center>
      <table border="0" width="97%" cellspacing="0" cellpadding="0">
        <tr>
          <td width="100%" align="center">
          <%
set rsTag=createobject("adodb.recordset")
sqlTagLine="select tag,taglink from ForumNames where forumId="&Fnumber  
rsTag.open sqlTagLine,conn
%>
 <form method="POST" action="adminChangeTag.asp">
        <div align="center">
          <center>
          <table border="0" cellpadding="0" cellspacing="0" width="100%">
            <tr>
              <td width="75%" align="right">
                <p align="center"><font color="#FF0000"><b>שנה את הטאג
                ליין</b></font></td>
              <td width="25%" align="right"></td>
            </tr>
            <tr>
            <input type="HIDDEN" name="Fnumber" VALUE=<%=Fnumber %>>

              <td width="75%" align="right"><input type="text" name="tag" size="73" dir=rtl value="<%=rsTag("tag")%>"></td>
              <td width="25%" align="right"><font color="#000080"><b>הכנס\שנה
                טאג ליין</b></font></td>
            </tr>
            <tr>
              <td width="75%" align="right"><input type="text" name="taglink" size="73" value="<%=rsTag("taglink")%>"></td>
              <td width="25%" align="right"><font color="#000080"><b>הכנס
                קישור</b></font></td>
            </tr>
            <tr>
              <td width="75%" align="right">
                <p align="center"><input type="submit" value="שנה טאג ליין" name="B1"></p>
              </td>
              <td width="25%" align="right"></td>
            </tr>
          </table>
          </center>
        </div>
      </form>
      <%
rsTag.close
set rsTag=Nothing
%>
          
          
          
          </td>
        </tr>
        <tr>
          <td width="100%">
      </center>
          <table border="0" width="100%" cellspacing="0" cellpadding="0">
            <tr>
              <td width="15%"></td>
              <td width="5%" align="left" bgcolor="#C0C0C0">
              <img border="0" src="images/LeftTop.gif">
              </td>
              <td width="30%" align="left" bgcolor="#C0C0C0"><font size=1><b>
              <%=now()%></td>
              <td width="50%" align="right" bgcolor="#C0C0C0">
              
              <table border="0" width="100%" cellspacing="0" cellpadding="0">
                <tr>
                  <td width="100%" align="right" dir=rtl>
                  <font color="#000000"><b>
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
          <td width="100%">&nbsp; </td>
        </tr>
        <tr>
          <td width="100%">
            <p align="right">
           
<!--#include file="include/adovbs.inc"-->

<%

'decleration
dim Fnumber,tp,SunId
dim rs_fn
dim ParentID,name,SenderEmail,subject,mes,PostedAt,image
Dim iPageSize       'How big our pages are
Dim iPageCount      'The number of pages we get back
Dim iPageCurrent    'The page we want to show
dim iRecordsShown,i
dim newmes
iPageSize =17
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
<table width=100% cellspacing="0" cellpadding="0">
<tr>
<td align=center dir=rtl>*******<font color=red><B>   לידיעתך: כאשר אתה מוחק הודעה, נמחקות כל תגובותיה
</font>******</b>
</td>
</tr>
<tr>
<td align=right width="55%" >
<%
' מחלק את הדפים
if iPageCount>1 then
response.write "<u><b><font color=red>" & iPageCount & "&nbsp;</font></b>עמוד <B><font color=red>" & iPageCurrent & "</font></B> מתוך<B></B></u><br>"
end if
%>

&nbsp;&nbsp;

</td>
</tr>
</table>

            &nbsp;  <a href=adminNewMessage.asp?Fnumber=<%=Fnumber%>>  <img border=0 src=images/add.gif></a><br><br>
<%
'if no messages in forum
If iPageCount = 0 Then
	Response.Write "<tr align=right><td>אין הודעות בפורום</tr</td>"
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
      if LEFT(Rs("PostedAt"),8) = LEFT(now(),8)  then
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
	<td dir=rtl width=70%>
	<%
	' this line is for the big fathers
	writ=""&image & "&nbsp;<a href='adminShowMessage.asp?id=" & parentID & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject & "</a>--&nbsp;"& file & "&nbsp;" & name & "&nbsp;<font size=1>" & PostedAt &"</font>&nbsp;"&nada&newmes 
	writ=writ&"<td><a style=""color: #FF0000; font-size: 10pt; font-weight: bold"" href=adminDel.asp?Fnumber="&Fnumber&"&id=" & parentID &"&SunId="&SunId&">מחק</a>"
	response.write writ
	%>
	</tr>
	<%
	call DispMess(1,ParentID)
	rs.movenext
	iRecordsShown = iRecordsShown+1
	loop
end if
call close()
%>
<tr align=right><td align=center><br>
<%
if iPageCount>1 then
for i=1 to ipagecount 
	response.write "  <a href='adminAll.asp?Fnumber="&Fnumber&"&page="&i&"'>" & i & "</a>"
next
response.write "  :עמודים"
end if
%>
<%
response.write "<br><br></table><br>"

%>

            </td>
        </tr>
      </table>
    </div>
           
      
    </td>
 </table>
<!--#include file="include/footer.asp"-->

<%
else
if session("page")="User" then
Response.Redirect "login.asp"
else
Response.Redirect "adminlogin.asp"
end if
end if
%>
