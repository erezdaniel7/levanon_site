<!--#include file="include/adminfuncs.asp"-->
<%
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
%>

<html>

<head>
<meta http-equiv="Content-Language" content="he">
<meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
<title>פורום משפחת לבנון</title>
<link rel='stylesheet' href='include/style.css'>
</head>

<!--#include file="include/Header.asp"-->
<body bgcolor=white text=black>
<%

dim Fnumber,id
dim name,SenderEmail,subject,PostedAt,BodyMessage,SunId,tl
dim rs_order,image,parentid,sql1,ImgHere,idFromq
image="<img src='images/Father.gif' border=0>"
ImgHere="<img src='images/Here.gif' border=0>"

Fnumber=request("Fnumber")

id=request("id")
idFromq=request("id")

SunId=request("SunId")
sql="select * from AllMessages WHERE forumid = " & Fnumber & " and id = " & id &" order by id"

call ConnectToDB()
rs.open sql,conn
	name=rs("name")
	SenderEmail=rs("SenderEmail")
	subject=rs("subject")
	PostedAt=rs("PostedAt")
	BodyMessage=rs("BodyMessage")
	

%>



<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <tr>
    <td ></td>
   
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
                <td width="90%" align="right">
                  <table border="0" width="100%" cellspacing="0" cellpadding="0">
                    <tr>
                      <td width="8%"></td>
                      <td width="58%">
                        <table border="0" width="100%" cellspacing="0" cellpadding="0" bgcolor="#C0C0C0">
                          <tr>
                            <td width="5%" align="left"><img border="0" src="images/LeftTop.gif" width="20" height="20"></td>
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
          <td width="100%">&nbsp;&nbsp;&nbsp;&nbsp;</td>
        </tr>
        <tr>
          <td width="100%">
           <table border="0" width="100%" cellspacing="0" cellpadding="0">
               <tr align=right>
	             <td dir=rtl align=right>
	             <b> נשלחה על ידי:&nbsp;</b>
	             <a href=mailto:<%=SenderEmail%>><%=name%></a><br>
	             <b>נושא:</b><%=subject%><br>
	             <b>בתאריך: </b><%=PostedAt%><br>
	            </td> 
	          </tr>
             <tr>
                <td width="100%" align="right" dir=rtl>
	              <br><B>גוף המודעה:</B><br><BR><BR>
	               <%=LineBreak(BodyMessage,"")%>
	             </Td>
	           </Tr>
                    
             <tr>
              <td align=center>
<%
if rs("upload")=1 then
  if trim(rs("file"))<>"" then
LINK=CSTR(rs("file"))
LINK=REPLACE(LINK," ","%20")
   end if
response.write "<a href="& LINK &">"& rs("file") &" </a><b><font color=red>&nbsp;:קובץ מצורף</b>"
end if
%><BR>
             </td>
            </tr> 
<tr>
              <td align=center>
<%
if trim(rs("url"))<>"http://" then
response.write "<a href="& rs("url") &">"& rs("url") &" </a><b><font color=red>&nbsp;:כתובות אינטרנט נלוות</b>"
end if
%>
<BR><BR><BR>
             </td>
            </tr>  
             
<tr align=right><td dir=rtl><br>
<a href=adminAll.asp?Fnumber=<%=Fnumber%>>
<img border=0 src=images/back.gif>
</a> 
<%
response.write "<a href='adminNewMessage.asp?id="&id&"&Fnumber="&Fnumber&"&SunId="&SunId&"'><img src=images/reply.gif border=0> </a><br><br>"
response.write "<br>"
set rs_order = server.createobject("adodb.recordset")
if SunId=0 then
	sql = "select * from AllMessages where id="& id &" and forumid=" & Fnumber & ""
else
	sql = "select * from AllMessages where id="& SunId &" and forumid=" & Fnumber & ""
end if
rs_order.open sql,conn
	parentID=rs_order("id")
	subject=rs_order("subject")
	Fnumber=rs_order("forumid")
	SunId=rs_order("ActualSunId")
	PostedAt=rs_order("PostedAt")
	name=rs_order("name")
	'response.write line
%>
<tr align=right>
<td dir=rtl>
<%

	response.write image &"&nbsp;<a href='adminshowmessage.asp?id=" & parentID & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject &"--</a>&nbsp;" & name  & "&nbsp;<font size=1>" &PostedAt &"&nbsp;</font>"  &   "</a>"
if cint(idfromq)=cint(parentid) then
	response.write ImgHere
end if
response.write "</tr></td>"

call ToDispMess(1,ParentID)

rs_order.close
set rs_order = nothing
call close()
'response.write "</table>"
%>

                </td>
              </tr>
            </table>
          </td>
        </tr>
      </table>
      </center>
    </div>
     
      
    &nbsp;
     
      
    </td>
 </table>
<!--#include file="include/footer.asp"-->
