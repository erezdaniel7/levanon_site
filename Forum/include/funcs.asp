<%
response.buffer=true
dim dsn,conn,rs,sql
dsn="DBQ=" & Server.Mappath("forum.mdb") & ";Driver={Microsoft Access Driver (*.mdb)};"

sub ConnectToDB()
	set conn=server.createobject("adodb.connection")
	set rs=server.createobject("adodb.recordset")
	conn.open dsn
end sub

sub close()
	rs.close
	set rs=nothing
	conn.close
set conn=nothing
end sub


Function InsertHyperlinks(inText)
Dim objRegExp, strBuf
Dim objMatches, objMatch
Dim Value, ReplaceValue, iStart, iEnd

  strBuf = ""
  iStart = 1
  iEnd = 1
  Set objRegExp = New RegExp

  objRegExp.Pattern = "\b(www|http|\S+@)\S+\b"  ' Match URLs and emails
  objRegExp.IgnoreCase = True                   ' Set case insensitivity.
  objRegExp.Global = True                       ' Set global applicability.
  Set objMatches = objRegExp.Execute(inText)
  For Each objMatch in objMatches
    iEnd = objMatch.FirstIndex
    strBuf = strBuf & Mid(inText, iStart, iEnd-iStart+1)
    If InStr(1, objMatch.Value, "@") Then
      strBuf = strBuf & GetHref(objMatch.Value, "EMAIL", "_BLANK")
    Else
      strBuf = strBuf & GetHref(objMatch.Value, "WEB", "_BLANK")
    End If
    iStart = iEnd+objMatch.Length+1
  Next
  strBuf = strBuf & Mid(inText, iStart)
  InsertHyperlinks = strBuf
End Function


Function GetHref(url, urlType, Target)
Dim strBuf

  strBuf = "<a href="""
  If UCase(urlType) = "WEB" Then
    If LCase(Left(url, 3)) = "www" Then
      strBuf = "<a href=""http://" & url & """ Target=""" & _
               Target & """>" & url & "</a>"
    Else
      strBuf = "<a href=""" & url & """ Target=""" & _
               Target & """>" & url & "</a>"
    End If
  ElseIf UCase(urlType) = "EMAIL" Then
    strBuf = "<a href=""mailto:" & url & """ Target=""" & _
             Target & """>" & url & "</a>"
  End If
  
  GetHref = strBuf

End Function






'                    פונקצייה המסדרת את הילדים  
sub DispMess(layer,parent_id)
	'declaring
	dim sql_order	
	dim RsFix	
	dim KdArr()	
	dim KdIndex		

	
	set RsFix=server.createObject("adodb.recordset")

	
	sql_order = "SELECT id,forumID,name,subject,BodyMessage,upload,SenderEmail,PostedAt,CurrentPhID,ActualSunId FROM AllMessages WHERE (CurrentPhID<>0) AND (forumID=" &Fnumber& ") AND (ActualSunId = " & parent_id & ")"
	RsFix.open sql_order,conn

	
	Do until RsFix.EOF
		KdIndex = KdIndex +1
		redim preserve KdArr(10,KdIndex)
		KdArr(0,KdIndex) = RsFix("ActualSunId")   	
		KdArr(1,KdIndex) = RsFix("id")		       
		KdArr(2,KdIndex) = RsFix("CurrentPhID")	
		KdArr(3,KdIndex) = RsFix("name")
		KdArr(4,KdIndex) = RsFix("SenderEmail")
		KdArr(5,KdIndex) = RsFix("subject")
		KdArr(6,KdIndex) = RsFix("PostedAt")
		KdArr(7,KdIndex) = RsFix("forumid")
	
    'RESPONSE.WRITE  LEFT(RsFix("PostedAt"),8)&"<BR>" 
   
   if day(RsFix("postedAt"))=day(now()) And month(RsFix("postedAt"))=month(now()) then
   'if LEFT(RsFix("PostedAt"),8) = LEFT(now(),8)  then
   newmes="<img border=0 src=images/new.gif>"
   KdArr(10,KdIndex)=newmes
   else
   newmes=""
   KdArr(10,KdIndex)=newmes
   end if
	
					' במקרה שיש קובץ
	if RsFix("upload")=1 then
   file="<img border=0 src=images/clip.gif>"
   KdArr(8,KdIndex)=file
   else
   file=""
   KdArr(8,KdIndex)=file
   end if
                 '      ללא תוכן
   if trim(RsFix("BodyMessage")) ="" then
   nada="<img src=images/nada.gif>"
   KdArr(9,KdIndex)=nada
   else
   nada=""
   KdArr(9,KdIndex)=nada
   end if
		RsFix.movenext
	loop
	
	RsFix.close
	set RsFix = nothing
	call DisMsg(1,KdIndex, KdArr, parent_id)

End Sub	

sub DisMsg(layer,index, arValues, pid)
	dim t
	dim mesid, name, SenderEmail, subject, PostedAt, Fnumber, SunId, str
	dim MessageSpacing,spaceing
	
	for t = 1 to index
	if arValues(2, t) = pid then
		mesid=arValues(1, t)
		name=arValues(3, t)
		SenderEmail=arValues(4, t)
		subject=arValues(5, t)
		PostedAt=arValues(6, t)
		Fnumber=arValues(7, t)
		SunId=arValues(0, t)
		file=arValues(8,t)
		nada=arValues(9,t)
		Cimage="<img src='images/SunBall.gif' border=0>"
		spaceing=""
		for MessageSpacing=1 to layer
			spaceing=spaceing & "&nbsp;&nbsp;&nbsp;"
		next
			
		%>
		<tr align=right>
		<td dir=rtl>
		<%=spaceing & Cimage  & "<a href='ShowMessage.asp?id=" & mesid & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject &"</a>--&nbsp;" & file & "&nbsp;"  & name &"<font size=1>"%>
	<!-- התחלה תאריך עברי -->
	<!-- גירסה 1.2 פועל עד חודש תשרי שנת תשס"ח -->
	<!-- http://planet.nana.co.il/he_date/ -->
	<script language="JavaScript">
	<% PostedAt=DateAdd("h",7,PostedAt)%>
	m=<%=Month(PostedAt)%>
	d=<%=Day(PostedAt)%>
	y=<%=Year(PostedAt)%>
	he_date="";
	var day = ['','א\’','ב\’','ג\’','ד\’','ה\’','ו\’','ז\’','ח\’','ט\’','י\’','י\”א','י\”ב','י\”ג','י\”ד','ט\”ו','ט\”ז','י\”ז','י\”ח','י\”ט','כ\’','כ\”א','כ\”ב','כ\”ג','כ\”ד','כ\”ה','כ\”ו','כ\”ז','כ\”ח','כ\”ט','ל\’']
	if (y==2004)
	{
	if ((m==6 && d>=20)||(m==7 && d<=18)) {if (m==6) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+11];}he_date = he_date + " " + "בתמוז ה\’תשס\”ד";}
	else if ((m==7 && d>=19)||(m==8 && d<=17)) {if (m==7) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+13];}he_date = he_date + " " + "באב ה\’תשס\”ד";}
	else if ((m==8 && d>=18)||(m==9 && d<=15)) {if (m==8) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "באלול ה\’תשס\”ד";}
	else if ((m==9 && d>=16)||(m==10 && d<=15)) {if (m==9) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+15];}he_date = he_date + " " + "בתשרי ה\’תשס\”ה";}
	else if ((m==10 && d>=16)||(m==11 && d<=13)) {if (m==10) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "בחשון ה\’תשס\”ה";}
	else if ((m==11 && d>=14)||(m==12 && d<=12)) {if (m==11) {he_date = he_date + day[d-13];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "בכסלו ה\’תשס\”ה";}
	else if (m==12 && d>=13) {he_date = he_date + day[d-12]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	}
	else if (y==2005)
	{
	if (m==1 && d<=10) {he_date = he_date + day[d+19]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	else if ((m==1 && d>=11)||(m==2 && d<=9)) {if (m==1) {he_date = he_date + day[d-10];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בשבט ה\’תשס\”ה";}
	else if ((m==2 && d>=10)||(m==3 && d<=11)) {if (m==2) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+19];}he_date = he_date + " " + "באדר א\’ ה\’תשס\”ה";}
	else if ((m==3 && d>=12)||(m==4 && d<=9)) {if (m==3) {he_date = he_date + day[d-11];}else {he_date = he_date + day[d+20];}he_date = he_date + " " + "באדר ב\’ ה\’תשס\”ה";}
	else if ((m==4 && d>=10)||(m==5 && d<=9)) {if (m==4) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בניסן ה\’תשס\”ה";}
	else if ((m==5 && d>=10)||(m==6 && d<=7)) {if (m==5) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+22];}he_date = he_date + " " + "באייר ה\’תשס\”ה";}
	else if ((m==6 && d>=8)||(m==7 && d<=7)) {if (m==6) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+23];}he_date = he_date + " " + "בסיון ה\’תשס\”ה";}
	else if ((m==7 && d>=8)||(m==8 && d<=5)) {if (m==7) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+24];}he_date = he_date + " " + "בתמוז ה\’תשס\”ה";}
	else if ((m==8 && d>=6)||(m==9 && d<=4)) {if (m==8) {he_date = he_date + day[d-5];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באב ה\’תשס\”ה";}
	else if ((m==9 && d>=5)||(m==10 && d<=3)) {if (m==9) {he_date = he_date + day[d-4];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באלול ה\’תשס\”ה";}
	else if ((m==10 && d>=4)||(m==11 && d<=2)) {if (m==10) {he_date = he_date + day[d-3];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בתשרי ה\’תשס\”ו";}
	else if ((m==11 && d>=3)||(m==12 && d<=1)) {if (m==11) {he_date = he_date + day[d-2];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בחשון ה\’תשס\”ו";}
	else if (m==12 && d>=2) {he_date = he_date + day[d-1]; he_date = he_date + " " + "בכסלו ה\’תשס\”ו";}
	}
	else if (y==2006)
	{
	if (m==1 && d>=1 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "בטבת ה\’תשס\”ו";}
	else if ((m==1 && d>=30)||(m==2 && d<=28)) {if (m==1) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בשבט ה\’תשס\”ו";}
	else if (m==3 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "באדר ה\’תשס\”ו";}
	else if ((m==3 && d>=30)||(m==4 && d<=28)) {if (m==3) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בניסן ה\’תשס\”ו";}
	else if ((m==4 && d>=29)||(m==5 && d<=27)) {if (m==4) {he_date = he_date + day[d-28];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "באייר ה\’תשס\”ו";}
	else if ((m==5 && d>=28)||(m==6 && d<=26)) {if (m==5) {he_date = he_date + day[d-27];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בסיון ה\’תשס\”ו";}
	else if ((m==6 && d>=27)||(m==7 && d<=25)) {if (m==6) {he_date = he_date + day[d-26];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בתמוז ה\’תשס\”ו";}
	else if ((m==7 && d>=26)||(m==8 && d<=24)) {if (m==7) {he_date = he_date + day[d-25];}else {he_date = he_date + day[d+6];}he_date = he_date + " " + "באב ה\’תשס\”ו";}
	else if ((m==8 && d>=25)||(m==9 && d<=22)) {if (m==8) {he_date = he_date + day[d-24];}else {he_date = he_date + day[d+7];}he_date = he_date + " " + "באלול ה\’תשס\”ו";}
	else if ((m==9 && d>=23)||(m==10 && d<=22)) {if (m==9) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+8];}he_date = he_date + " " + "בתשרי ה\’תשס\”ז";}
	else if ((m==10 && d>=23)||(m==11 && d<=21)) {if (m==10) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בחשון ה\’תשס\”ז";}
	else if ((m==11 && d>=22)||(m==12&& d<=21)) {if (m==11) {he_date = he_date + day[d-21];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בכסלו ה\’תשס\”ז";}
	else if (m==12 && d>=22) {he_date = he_date + day[d-21]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	}
	else if (y==2007)
	{
	if (m==1 && d<=19) {he_date = he_date + day[d+10]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	else if ((m==1 && d>=20)||(m==2 && d<=18)) {if (m==1) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בשבט ה\’תשס\”ז";}
	else if ((m==2 && d>=19)||(m==3 && d<=19)) {if (m==2) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+10];}he_date = he_date + " " + "באדר ה\’תשס\”ז";}
	else if ((m==3 && d>=20)||(m==4 && d<=18)) {if (m==3) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בניסן ה\’תשס\”ז";}
	else if ((m==4 && d>=19)||(m==5 && d<=17)) {if (m==4) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "באייר ה\’תשס\”ז";}
	else if ((m==5 && d>=18)||(m==6 && d<=16)) {if (m==5) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בסיון ה\’תשס\”ז";}
	else if ((m==6 && d>=17)||(m==7 && d<=15)) {if (m==6) {he_date = he_date + day[d-16];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בתמוז ה\’תשס\”ז";}
	else if ((m==7 && d>=16)||(m==8 && d<=14)) {if (m==7) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "באב ה\’תשס\”ז";}
	else if ((m==8 && d>=15)||(m==9 && d<=12)) {if (m==8) {he_date = he_date + day[d-14];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "באלול ה\’תשס\”ז";}
	else if ((m==9 && d>=13)||(m==10 && d<=12)) {if (m==9) {he_date = he_date + day[d-12];}else {he_date = he_date + day[d+18];}he_date = he_date + " " + "בתשרי ה\’תשס\”ח";}	
	}
	document.write (he_date + " " + <%=Hour(PostedAt)%> + ":" + <%=minute(PostedAt)%>);
	</script>
	<!--סיום תאריך עברי-->
		<%= "</font>&nbsp;"& nada &newmes%>
		</tr></td>
		<%
		
	    	call DisMsg(layer+1,index, arValues, mesid)

	end if
	next
		

end sub

sub maxRec()
		set rs_maxid=server.createobject("adodb.recordset")
		sql_maxid = "select max(id) as maxid from AllMessages" 
		Set rs_maxid = Conn.Execute(sql_maxid) 
		maxid = rs_maxid("maxid")  ' new id
		rs_maxid.close
		set rs_maxid=nothing
end sub

sub ToDispMess(layer,id)
	dim sql_order,RsFix,image,str,MessageSpacing,mesid,spaceing,SunId
	set RsFix=server.createObject("adodb.recordset")
	sql_order = "SELECT * FROM AllMessages WHERE CurrentPhID = " & id & "and CurrentPhID<>0"
	RsFix.open sql_order,conn
	do until RsFix.eof
	
	
	' במקרה שאין קובץ
	if RsFix("upload")=1 then
   file="<img border=0 src=images/clip.gif>"
   else
   file=""
   end if
   '        הודעה חדשה
     
 if day(RsFix("postedAt"))=day(now()) And month(RsFix("postedAt"))=month(now()) then
 newmes="<img border=0 src=images/new.gif>"
 else
 newmes=""
 end if
 
 
 '        ללא תוכן
   if trim(RsFix("BodyMessage")) ="" then
   nada="<img src=images/nada.gif>"
   else
   nada=""
   end if

	
	
	
	
		mesid=RsFix("id")
		name=RsFix("name")
		SenderEmail=RsFix("SenderEmail")
		subject=RsFix("subject")
		PostedAt=RsFix("PostedAt")
		Fnumber=RsFix("forumID")
		SunId=RsFix("ActualSunId")
		image="<img src='images/SunBall.gif' border=0>"
		spaceing=""
		for MessageSpacing=1 to layer
			spaceing=spaceing & "&nbsp;&nbsp;&nbsp;"
		next
		
		Response.Write "<tr align=right><td dir=rtl>"
		Response.Write spaceing & image
		if cint(mesid)=cint(idFromq) then 
			Response.Write  "&nbsp;<a href='ShowMessage.asp?id=" & mesid & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>"  & subject & "</a>--&nbsp;" & name  &"&nbsp;<font size=1>"
			%>
	<!-- התחלה תאריך עברי -->
	<!-- גירסה 1.2 פועל עד חודש תשרי שנת תשס"ח -->
	<!-- http://planet.nana.co.il/he_date/ -->
	<script language="JavaScript">
	<% PostedAt=DateAdd("h",7,PostedAt)%>
	m=<%=Month(PostedAt)%>
	d=<%=Day(PostedAt)%>
	y=<%=Year(PostedAt)%>
	he_date="";
	var day = ['','א\’','ב\’','ג\’','ד\’','ה\’','ו\’','ז\’','ח\’','ט\’','י\’','י\”א','י\”ב','י\”ג','י\”ד','ט\”ו','ט\”ז','י\”ז','י\”ח','י\”ט','כ\’','כ\”א','כ\”ב','כ\”ג','כ\”ד','כ\”ה','כ\”ו','כ\”ז','כ\”ח','כ\”ט','ל\’']
	if (y==2004)
	{
	if ((m==6 && d>=20)||(m==7 && d<=18)) {if (m==6) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+11];}he_date = he_date + " " + "בתמוז ה\’תשס\”ד";}
	else if ((m==7 && d>=19)||(m==8 && d<=17)) {if (m==7) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+13];}he_date = he_date + " " + "באב ה\’תשס\”ד";}
	else if ((m==8 && d>=18)||(m==9 && d<=15)) {if (m==8) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "באלול ה\’תשס\”ד";}
	else if ((m==9 && d>=16)||(m==10 && d<=15)) {if (m==9) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+15];}he_date = he_date + " " + "בתשרי ה\’תשס\”ה";}
	else if ((m==10 && d>=16)||(m==11 && d<=13)) {if (m==10) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "בחשון ה\’תשס\”ה";}
	else if ((m==11 && d>=14)||(m==12 && d<=12)) {if (m==11) {he_date = he_date + day[d-13];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "בכסלו ה\’תשס\”ה";}
	else if (m==12 && d>=13) {he_date = he_date + day[d-12]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	}
	else if (y==2005)
	{
	if (m==1 && d<=10) {he_date = he_date + day[d+19]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	else if ((m==1 && d>=11)||(m==2 && d<=9)) {if (m==1) {he_date = he_date + day[d-10];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בשבט ה\’תשס\”ה";}
	else if ((m==2 && d>=10)||(m==3 && d<=11)) {if (m==2) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+19];}he_date = he_date + " " + "באדר א\’ ה\’תשס\”ה";}
	else if ((m==3 && d>=12)||(m==4 && d<=9)) {if (m==3) {he_date = he_date + day[d-11];}else {he_date = he_date + day[d+20];}he_date = he_date + " " + "באדר ב\’ ה\’תשס\”ה";}
	else if ((m==4 && d>=10)||(m==5 && d<=9)) {if (m==4) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בניסן ה\’תשס\”ה";}
	else if ((m==5 && d>=10)||(m==6 && d<=7)) {if (m==5) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+22];}he_date = he_date + " " + "באייר ה\’תשס\”ה";}
	else if ((m==6 && d>=8)||(m==7 && d<=7)) {if (m==6) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+23];}he_date = he_date + " " + "בסיון ה\’תשס\”ה";}
	else if ((m==7 && d>=8)||(m==8 && d<=5)) {if (m==7) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+24];}he_date = he_date + " " + "בתמוז ה\’תשס\”ה";}
	else if ((m==8 && d>=6)||(m==9 && d<=4)) {if (m==8) {he_date = he_date + day[d-5];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באב ה\’תשס\”ה";}
	else if ((m==9 && d>=5)||(m==10 && d<=3)) {if (m==9) {he_date = he_date + day[d-4];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באלול ה\’תשס\”ה";}
	else if ((m==10 && d>=4)||(m==11 && d<=2)) {if (m==10) {he_date = he_date + day[d-3];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בתשרי ה\’תשס\”ו";}
	else if ((m==11 && d>=3)||(m==12 && d<=1)) {if (m==11) {he_date = he_date + day[d-2];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בחשון ה\’תשס\”ו";}
	else if (m==12 && d>=2) {he_date = he_date + day[d-1]; he_date = he_date + " " + "בכסלו ה\’תשס\”ו";}
	}
	else if (y==2006)
	{
	if (m==1 && d>=1 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "בטבת ה\’תשס\”ו";}
	else if ((m==1 && d>=30)||(m==2 && d<=28)) {if (m==1) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בשבט ה\’תשס\”ו";}
	else if (m==3 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "באדר ה\’תשס\”ו";}
	else if ((m==3 && d>=30)||(m==4 && d<=28)) {if (m==3) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בניסן ה\’תשס\”ו";}
	else if ((m==4 && d>=29)||(m==5 && d<=27)) {if (m==4) {he_date = he_date + day[d-28];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "באייר ה\’תשס\”ו";}
	else if ((m==5 && d>=28)||(m==6 && d<=26)) {if (m==5) {he_date = he_date + day[d-27];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בסיון ה\’תשס\”ו";}
	else if ((m==6 && d>=27)||(m==7 && d<=25)) {if (m==6) {he_date = he_date + day[d-26];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בתמוז ה\’תשס\”ו";}
	else if ((m==7 && d>=26)||(m==8 && d<=24)) {if (m==7) {he_date = he_date + day[d-25];}else {he_date = he_date + day[d+6];}he_date = he_date + " " + "באב ה\’תשס\”ו";}
	else if ((m==8 && d>=25)||(m==9 && d<=22)) {if (m==8) {he_date = he_date + day[d-24];}else {he_date = he_date + day[d+7];}he_date = he_date + " " + "באלול ה\’תשס\”ו";}
	else if ((m==9 && d>=23)||(m==10 && d<=22)) {if (m==9) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+8];}he_date = he_date + " " + "בתשרי ה\’תשס\”ז";}
	else if ((m==10 && d>=23)||(m==11 && d<=21)) {if (m==10) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בחשון ה\’תשס\”ז";}
	else if ((m==11 && d>=22)||(m==12&& d<=21)) {if (m==11) {he_date = he_date + day[d-21];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בכסלו ה\’תשס\”ז";}
	else if (m==12 && d>=22) {he_date = he_date + day[d-21]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	}
	else if (y==2007)
	{
	if (m==1 && d<=19) {he_date = he_date + day[d+10]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	else if ((m==1 && d>=20)||(m==2 && d<=18)) {if (m==1) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בשבט ה\’תשס\”ז";}
	else if ((m==2 && d>=19)||(m==3 && d<=19)) {if (m==2) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+10];}he_date = he_date + " " + "באדר ה\’תשס\”ז";}
	else if ((m==3 && d>=20)||(m==4 && d<=18)) {if (m==3) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בניסן ה\’תשס\”ז";}
	else if ((m==4 && d>=19)||(m==5 && d<=17)) {if (m==4) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "באייר ה\’תשס\”ז";}
	else if ((m==5 && d>=18)||(m==6 && d<=16)) {if (m==5) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בסיון ה\’תשס\”ז";}
	else if ((m==6 && d>=17)||(m==7 && d<=15)) {if (m==6) {he_date = he_date + day[d-16];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בתמוז ה\’תשס\”ז";}
	else if ((m==7 && d>=16)||(m==8 && d<=14)) {if (m==7) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "באב ה\’תשס\”ז";}
	else if ((m==8 && d>=15)||(m==9 && d<=12)) {if (m==8) {he_date = he_date + day[d-14];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "באלול ה\’תשס\”ז";}
	else if ((m==9 && d>=13)||(m==10 && d<=12)) {if (m==9) {he_date = he_date + day[d-12];}else {he_date = he_date + day[d+18];}he_date = he_date + " " + "בתשרי ה\’תשס\”ח";}	
	}
	document.write (he_date + " " + <%=Hour(PostedAt)%> + ":" + <%=minute(PostedAt)%>);
	</script>
	<!--סיום תאריך עברי-->
			<%
			Response.Write  file & "</font>&nbsp;" & nada  & "&nbsp;" & newmes &"&nbsp;"& ImgHere
		else
		Response.Write "&nbsp;<a href='ShowMessage.asp?id=" & mesid & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>"  & subject & "</a>--&nbsp;" & name  &"&nbsp;<font size=1>"
		%>
	<!-- התחלה תאריך עברי -->
	<!-- גירסה 1.2 פועל עד חודש תשרי שנת תשס"ח -->
	<!-- http://planet.nana.co.il/he_date/ -->
	<script language="JavaScript">
	<% PostedAt=DateAdd("h",7,PostedAt)%>
	m=<%=Month(PostedAt)%>
	d=<%=Day(PostedAt)%>
	y=<%=Year(PostedAt)%>
	he_date="";
	var day = ['','א\’','ב\’','ג\’','ד\’','ה\’','ו\’','ז\’','ח\’','ט\’','י\’','י\”א','י\”ב','י\”ג','י\”ד','ט\”ו','ט\”ז','י\”ז','י\”ח','י\”ט','כ\’','כ\”א','כ\”ב','כ\”ג','כ\”ד','כ\”ה','כ\”ו','כ\”ז','כ\”ח','כ\”ט','ל\’']
	if (y==2004)
	{
	if ((m==6 && d>=20)||(m==7 && d<=18)) {if (m==6) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+11];}he_date = he_date + " " + "בתמוז ה\’תשס\”ד";}
	else if ((m==7 && d>=19)||(m==8 && d<=17)) {if (m==7) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+13];}he_date = he_date + " " + "באב ה\’תשס\”ד";}
	else if ((m==8 && d>=18)||(m==9 && d<=15)) {if (m==8) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "באלול ה\’תשס\”ד";}
	else if ((m==9 && d>=16)||(m==10 && d<=15)) {if (m==9) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+15];}he_date = he_date + " " + "בתשרי ה\’תשס\”ה";}
	else if ((m==10 && d>=16)||(m==11 && d<=13)) {if (m==10) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "בחשון ה\’תשס\”ה";}
	else if ((m==11 && d>=14)||(m==12 && d<=12)) {if (m==11) {he_date = he_date + day[d-13];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "בכסלו ה\’תשס\”ה";}
	else if (m==12 && d>=13) {he_date = he_date + day[d-12]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	}
	else if (y==2005)
	{
	if (m==1 && d<=10) {he_date = he_date + day[d+19]; he_date = he_date + " " + "בטבת ה\’תשס\”ה";}
	else if ((m==1 && d>=11)||(m==2 && d<=9)) {if (m==1) {he_date = he_date + day[d-10];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בשבט ה\’תשס\”ה";}
	else if ((m==2 && d>=10)||(m==3 && d<=11)) {if (m==2) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+19];}he_date = he_date + " " + "באדר א\’ ה\’תשס\”ה";}
	else if ((m==3 && d>=12)||(m==4 && d<=9)) {if (m==3) {he_date = he_date + day[d-11];}else {he_date = he_date + day[d+20];}he_date = he_date + " " + "באדר ב\’ ה\’תשס\”ה";}
	else if ((m==4 && d>=10)||(m==5 && d<=9)) {if (m==4) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+21];}he_date = he_date + " " + "בניסן ה\’תשס\”ה";}
	else if ((m==5 && d>=10)||(m==6 && d<=7)) {if (m==5) {he_date = he_date + day[d-9];}else {he_date = he_date + day[d+22];}he_date = he_date + " " + "באייר ה\’תשס\”ה";}
	else if ((m==6 && d>=8)||(m==7 && d<=7)) {if (m==6) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+23];}he_date = he_date + " " + "בסיון ה\’תשס\”ה";}
	else if ((m==7 && d>=8)||(m==8 && d<=5)) {if (m==7) {he_date = he_date + day[d-7];}else {he_date = he_date + day[d+24];}he_date = he_date + " " + "בתמוז ה\’תשס\”ה";}
	else if ((m==8 && d>=6)||(m==9 && d<=4)) {if (m==8) {he_date = he_date + day[d-5];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באב ה\’תשס\”ה";}
	else if ((m==9 && d>=5)||(m==10 && d<=3)) {if (m==9) {he_date = he_date + day[d-4];}else {he_date = he_date + day[d+26];}he_date = he_date + " " + "באלול ה\’תשס\”ה";}
	else if ((m==10 && d>=4)||(m==11 && d<=2)) {if (m==10) {he_date = he_date + day[d-3];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בתשרי ה\’תשס\”ו";}
	else if ((m==11 && d>=3)||(m==12 && d<=1)) {if (m==11) {he_date = he_date + day[d-2];}else {he_date = he_date + day[d+28];}he_date = he_date + " " + "בחשון ה\’תשס\”ו";}
	else if (m==12 && d>=2) {he_date = he_date + day[d-1]; he_date = he_date + " " + "בכסלו ה\’תשס\”ו";}
	}
	else if (y==2006)
	{
	if (m==1 && d>=1 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "בטבת ה\’תשס\”ו";}
	else if ((m==1 && d>=30)||(m==2 && d<=28)) {if (m==1) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בשבט ה\’תשס\”ו";}
	else if (m==3 && d<=29) {he_date = he_date + day[d]; he_date = he_date + " " + "באדר ה\’תשס\”ו";}
	else if ((m==3 && d>=30)||(m==4 && d<=28)) {if (m==3) {he_date = he_date + day[d-29];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "בניסן ה\’תשס\”ו";}
	else if ((m==4 && d>=29)||(m==5 && d<=27)) {if (m==4) {he_date = he_date + day[d-28];}else {he_date = he_date + day[d+2];}he_date = he_date + " " + "באייר ה\’תשס\”ו";}
	else if ((m==5 && d>=28)||(m==6 && d<=26)) {if (m==5) {he_date = he_date + day[d-27];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בסיון ה\’תשס\”ו";}
	else if ((m==6 && d>=27)||(m==7 && d<=25)) {if (m==6) {he_date = he_date + day[d-26];}else {he_date = he_date + day[d+4];}he_date = he_date + " " + "בתמוז ה\’תשס\”ו";}
	else if ((m==7 && d>=26)||(m==8 && d<=24)) {if (m==7) {he_date = he_date + day[d-25];}else {he_date = he_date + day[d+6];}he_date = he_date + " " + "באב ה\’תשס\”ו";}
	else if ((m==8 && d>=25)||(m==9 && d<=22)) {if (m==8) {he_date = he_date + day[d-24];}else {he_date = he_date + day[d+7];}he_date = he_date + " " + "באלול ה\’תשס\”ו";}
	else if ((m==9 && d>=23)||(m==10 && d<=22)) {if (m==9) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+8];}he_date = he_date + " " + "בתשרי ה\’תשס\”ז";}
	else if ((m==10 && d>=23)||(m==11 && d<=21)) {if (m==10) {he_date = he_date + day[d-22];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בחשון ה\’תשס\”ז";}
	else if ((m==11 && d>=22)||(m==12&& d<=21)) {if (m==11) {he_date = he_date + day[d-21];}else {he_date = he_date + day[d+9];}he_date = he_date + " " + "בכסלו ה\’תשס\”ז";}
	else if (m==12 && d>=22) {he_date = he_date + day[d-21]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	}
	else if (y==2007)
	{
	if (m==1 && d<=19) {he_date = he_date + day[d+10]; he_date = he_date + " " + "בטבת ה\’תשס\”ז";}
	else if ((m==1 && d>=20)||(m==2 && d<=18)) {if (m==1) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בשבט ה\’תשס\”ז";}
	else if ((m==2 && d>=19)||(m==3 && d<=19)) {if (m==2) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+10];}he_date = he_date + " " + "באדר ה\’תשס\”ז";}
	else if ((m==3 && d>=20)||(m==4 && d<=18)) {if (m==3) {he_date = he_date + day[d-19];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "בניסן ה\’תשס\”ז";}
	else if ((m==4 && d>=19)||(m==5 && d<=17)) {if (m==4) {he_date = he_date + day[d-18];}else {he_date = he_date + day[d+12];}he_date = he_date + " " + "באייר ה\’תשס\”ז";}
	else if ((m==5 && d>=18)||(m==6 && d<=16)) {if (m==5) {he_date = he_date + day[d-17];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בסיון ה\’תשס\”ז";}
	else if ((m==6 && d>=17)||(m==7 && d<=15)) {if (m==6) {he_date = he_date + day[d-16];}else {he_date = he_date + day[d+14];}he_date = he_date + " " + "בתמוז ה\’תשס\”ז";}
	else if ((m==7 && d>=16)||(m==8 && d<=14)) {if (m==7) {he_date = he_date + day[d-15];}else {he_date = he_date + day[d+16];}he_date = he_date + " " + "באב ה\’תשס\”ז";}
	else if ((m==8 && d>=15)||(m==9 && d<=12)) {if (m==8) {he_date = he_date + day[d-14];}else {he_date = he_date + day[d+17];}he_date = he_date + " " + "באלול ה\’תשס\”ז";}
	else if ((m==9 && d>=13)||(m==10 && d<=12)) {if (m==9) {he_date = he_date + day[d-12];}else {he_date = he_date + day[d+18];}he_date = he_date + " " + "בתשרי ה\’תשס\”ח";}	
	}
	document.write (he_date + " " + <%=Hour(PostedAt)%> + ":" + <%=minute(PostedAt)%>);
	</script>
	<!--סיום תאריך עברי-->
		<%
		Response.Write file & "</font>&nbsp;" & nada  & "&nbsp;" & newmes &"&nbsp;"
		end if
		
		Response.Write "</tr></td>"
		Response.Write "</b>"
		Response.Write "</tr></td>"
		Response.Write "</b>"
		
		 call ToDispMess(layer+1,mesid)
		RsFix.movenext
	loop
	
	RsFix.close
	set RsFix=nothing
End Sub	

%>



































