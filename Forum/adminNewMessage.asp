<!--#include file="include/funcs.asp"-->
<%
response.buffer=true
Fnumber = request("Fnumber")
ConnectToDB()
Sql="select * from forumnames where forumId="&Fnumber   '&"'" '
rs.open sql,conn
    username=Rs("username")
if session("Admin")="GOOD" OR Session("username")=username then

Cemail=Request.cookies("forum")("Cemail")
Cname=Request.cookies("forum")("Cname")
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
 <!--#include file="include/adminHeader.asp"-->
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
                        <table border="0" width="100%" cellspacing="0" cellpadding="0" bgcolor="#C0C0C0">
                          <tr>
                            <td width="12%" align="left"><img border="0" src="images/LeftTop.gif" width="20" height="20"></td>
                            <td width="88%" align="left">
                             <font size=2 color=black>
                               <%=now()%>
                                 </font>

                            </td>
                          </tr>
                        </table>
                      </td>
                      <td width="34%" bgcolor="#C0C0C0" align="right" dir=rtl><font color="#000000">
                      <b>
                      <% 
                      call WhatForum(Fnumber)
                      %>
                      
                      </b></font></td>
                    </tr>
                  </table>
                </td>
                <td width="5%" align="right" bgcolor="#C0C0C0">&nbsp;</td>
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
Response.CacheControl = "no-cache" 
Response.AddHeader "Pragma", "no-cache" 
Response.Expires = -1 
dim useraction,Fnumber,action,id,SunId
dim BodyMessage,name,subject
dim sql_maxid,rs_maxid,maxid
id=request("id")
SunId=request("SunId")
if id="" then
	action="adminNewMessage.asp?action=save"
else
	action="adminNewMessage.asp?action=replay"
end if
userAction=request("action")


select case userAction
case "save"
	call ConnectToDB()
	
	BodyMessage=request.form("message")
	BodyMessage=hebencode(BodyMessage)
	name=hebencode(request.form("name"))
	name = replace(name,"*","")
	subject=hebencode(request.form("subject"))
	upload=request("upload")
	  
	  response.cookies("forum").Expires = #01/01/2002#
     response.cookies("forum")("Cname")=name 
     response.cookies("forum")("Cemail")= request.form("Email")
if TRIM(upload)="" then
upload="0"
end if
name="<font color=red><B>"&name&"</font></b>"
conn.execute("insert into allmessages(name,subject,SenderEmail,PostedAt,BodyMessage,CurrentPhID,ActualSunId,forumID,upload,url) values('" & name & "','" & subject & "','" & request("email") & "','" & now() & "','" & bodymessage & "','0','0','" & request.form("Fnumber") & "','" & upload &"','" & request("url") & "')")	


	if upload="0" then
	response.redirect "adminAll.asp?Fnumber="&Fnumber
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
	
	BodyMessage=request.form("message")
	BodyMessage=hebencode(BodyMessage)
	name=hebencode(request.form("name"))
	name = replace(name,"*","")
		subject=hebencode(request.form("subject"))
	SunId=request.form("SunId")
	
	if SunId=0 then
		SunId=id
	end if
	 response.cookies("forum").Expires = #01/01/2002#
    response.cookies("forum")("Cname")=name 
    response.cookies("forum")("Cemail")= request.form("Email")

if TRIM(upload)="" then
upload="0"
end if
	name="<B><font color=red>"&name&"</font></b>"
	conn.execute("insert into allmessages(name,subject,SenderEmail,PostedAt,BodyMessage,CurrentPhID,ActualSunId,forumID,upload,url) values('" & name & "','" & subject & "','" & request("email") & "','" & now() & "','" & bodymessage & "','" & id & "','" & SunId &"','" & request.form("Fnumber") & "','" & upload &"','" & request("url") & "')")		
	if upload=0 then
	response.redirect "adminAll.asp?Fnumber="&Fnumber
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
<td width=645 align=right>
<br><br>
</td>
</tr>
<form name=FrmAdd action=<%=action %> method=post onsubmit="return FncSubmit()">
<input type=hidden name=Fnumber value=<%=Fnumber%>>
<input type=hidden name=id value=<%=id%>>
<input type=hidden name=SunId value=<%=SunId%>>

<tr align=right>
<td align=right width="645">
<font face='Arial (Hebrew)' , 'David'>
<input type='text' dir=rtl name='name' maxlength='20' size=23 value="<%=Cname%>"></font>
</td>
<td dir=rtl width="80"><font face="Arial"><b>*שם:</b></font>
</tr>
<tr align=right>
<td width="645"><br>
<font face=Arial (Hebrew) , David>
<input type='text' name='email' maxlength='28' size=23 value="<%=Cemail%> "></font>
</td>
<td dir=rtl valign="bottom" width="80"><b><font face="Arial">Email</font></b>
</tr>
<tr align=right><td width="645"><br>
<font face='Arial (Hebrew)' , 'David'>
<input type='text' dir=rtl name='subject' maxlength='48' size=48></font></td>
<td dir=rtl valign="bottom" width="80"><b><font face="Arial">*נושא:</font></b></tr>
<tr align=right><td valign=top width="645"><br>
<font face='Arial (Hebrew)' , 'David'>
<textarea dir=rtl cols=63 rows=15 name='message' maxlength='20' size=23 wrap='Physical'>
</textarea></font></td>
<td width="80"><font face="Arial"><b>:הודעה</b></font></tr>
<tr align=right><td colspan=2 width="727"><br>
    <font color="#FF0000" face="Arial"><b>
<br>
    </b></font>
</tr>
<tr align=right><td colspan=2 width="727">
<font color="#FF0000" face="Arial"><b>
&nbsp;לחץ כאן אם ברצונך להוסיף קובץ<input type='checkbox' name='upload' value='1'>
<br>
</b></font>
</tr>
<tr align=right><td colspan=2 align="center" width="727">
<font face="Arial" color="#FF0000"><b>
:הוסף קישור</b></font>
</tr>
<tr align=right><td colspan=2 align="center" width="727">
<font face='Arial (Hebrew)' , 'David'>
<input type='text' name='url'  size=50 value="http://"><br>
</font>
</tr>
<tr align=right><td colspan=2 align="center" width="727"><br>
<font face='Courier New (Hebrew)' size='-2'>
<input type='reset' name='reset' value='מחק'>&nbsp;&nbsp; <input type='submit' name='submit' value='הוסף הודעה'>
</font></form>
</tr></table>
<table border=0 width=100% cellpadding=0 cellspacing=0><tr align=right><td>
<a href="ALL.asp?Fnumber=<%=Fnumber%>">
<img border="0" src="images/back.gif"></a>
&nbsp;&nbsp; 
</tr>
</table>
</table>
</table>
<!--#include file=include/footer.asp-->
<%
else
if session("page")="User" then
Response.Redirect "login.asp"
else
Response.Redirect "adminlogin.asp"
end if
end if
%>






























































































