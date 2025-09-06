<%
session("Fnumber")=Request("Fnumber")
session("Uploadid")=Request("UploadId")
%>

<html>

<head>
<SCRIPT >
function IsLegalData(form)
{
  var i=0;
  var ok=0;
  var ch;
  var checked=0;
var str;
str=form.blob.value
if(str!="")
{
for(i=0;i<str.length;i++)
 {
   ch=str.substring(i,i+1)
   if(ch==".")
   {
   i++
   break
   }
 }
 
 ch1=str.substring(i,i+1)
 i++
 ch2=str.substring(i,i+1)
 i++
 ch3=str.substring(i,i+1)
 i++
  if((ch1=="a"||ch1=="A")&&(ch2=="s"||ch2=="S") && (ch3=="p"||ch3=="P"))
  {
    alert("קובץ לא חוקי-ניתן להעלות קבצי טקסט וזיפ בלבד")
    form.blob.focus()
    return false;
  }
  if((ch1=="c"||ch1=="C")&&(ch2=="g"||ch2=="G") && (ch3=="i"||ch3=="I"))
   {
    alert("קובץ לא חוקי-ניתן להעלות קבצי טקסט וזיפ בלבד")
    form.blob.focus()
    return false;
   }
   if((ch1=="P"||ch1=="p")&&(ch2=="l"||ch2=="L"))
   {
    alert("קובץ לא חוקי-ניתן להעלות קבצי טקסט וזיפ בלבד")
    form.blob.focus()
    return false;
   } 

}
  form.submit()
  return false;
}
</script>
<meta http-equiv="Content-Language" content="he">
<meta http-equiv="Content-Type" content="text/html; charset=windows-1255">
<title>AspCode</title>
<!--link rel='stylesheet' href='include/style.css'-->
</head>
 <!--#include file=include/Header.asp-->
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <tr>
    <td width="64%" valign="top" align="right">
     
      
    <div align="center">
      <center>
      <table border="0" width="90%" cellspacing="0" cellpadding="0">
        <tr>
          <td width="100%"></td>
        </tr>
        <tr>
          <td width="100%">
            <table border="0" width="100%" bgcolor="#C0C0C0" cellspacing="0" cellpadding="0">
              <tr>
                <td width="5%" align="left"><img border="0" src="images/LeftTop.gif"></td>
                <td width="90%" align="right"><font color="#000000" face="Arial"><b>הוספת
                  קובץ</b></font></td>
                <td width="5%" align="right">&nbsp;</td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td width="100%" align="right">&nbsp;&nbsp;&nbsp;</td>
        </tr>
        <tr>
          <td width="100%" align="right">
          </td>
        </tr>
        <tr>
          <td width="100%" align="right">
          <FORM METHOD="Post" ENCTYPE="multipart/form-data" onSubmit="return IsLegalData(this)" ACTION="upload.asp">
<table border="0" width="100%" cellspacing="0" cellpadding="0">
  <tr>
    <td width="10%">&nbsp;</td>
    <td width="55%">  </td>
    <td width="25%" align="right"></td>
    <td width="10%">&nbsp;</td>
  </tr>
  <tr>
    <td width="10%">&nbsp;</td>
    <td width="55%">&nbsp;</td>
    <td width="25%">&nbsp;</td>
    <td width="10%">&nbsp;</td>
  </tr>
  <tr>
    <td width="10%">&nbsp;</td>
    <td width="55%" align="right"> <INPUT TYPE="file" NAME="blob"></td>
    <td width="25%" align="right"><font face="Arial">:הקובץ להעלות<font color="#FF0000"> *</font></font></td>
    <td width="10%">&nbsp;</td>
  </tr>
  <tr>
    <td width="10%">&nbsp;</td>
    <td width="55%">&nbsp;</td>
    <td width="25%" align="right" dir=rtl><font face="Arial" size="2">(קבצי ASP לא יתקבלו)</font></td>
    <td width="10%">&nbsp;</td>
  </tr>
  <tr>
    <td width="10%">&nbsp;</td>
      </center>
  <td width="55%">
    <p align="right">
<INPUT TYPE="submit" NAME="Enter" value="הוסף קובץ">
  </td>
      <center>
      <td width="25%">&nbsp;</td>
      <td width="10%">&nbsp;</td>
  </tr>
</table>
<p>&nbsp;</p>
</FORM>
          </center>
</td>
        </tr>
        <tr>
          <td width="100%" align="right"></td>
        </tr>
        <tr>
          <td width="100%" align="right"></td>
        </tr>
      </table>
    </div>
     
      
    </td>

 </table>
<!--#include file=include/footer.asp-->
