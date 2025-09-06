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
   if LEFT(RsFix("PostedAt"),8) = LEFT(now(),8)  then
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
		<%
		str= spaceing & Cimage  & "<a href='adminShowMessage.asp?id=" & mesid & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject &"</a>--&nbsp;" & file & "&nbsp;"  & name &"<font size=1>" & PostedAt & "</font>&nbsp;"& nada &newmes
		str=str&"</td><TD><a style=""color: #FF0000; font-size: 10pt; font-weight: bold"" href=adminDel.asp?Fnumber="&Fnumber&"&id=" & mesID &"&SunId="&SunId&">מחק</a>"
		Response.Write str 
		%>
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
		mesid=RsFix("id")
		name=RsFix("name")
		SenderEmail=RsFix("SenderEmail")
		subject=RsFix("subject")
		PostedAt=RsFix("PostedAt")
		Fnumber=RsFix("forumID")
		SunId=RsFix("ActualSunId")
		image="<img src='images/SunBall.gif' border=0>"
		str=""
		spaceing=""
		for MessageSpacing=1 to layer
			spaceing=spaceing & "&nbsp;&nbsp;&nbsp;"
		next
		
		str= "<tr align=right><td>"
		if cint(mesid)=cint(idFromq) then 
			str=str  & ImgHere & "&nbsp;<font size=1>" & PostedAt & "</font>&nbsp;"  & "-- <a href='ShowMessage.asp?id=" & mesid & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject & "</a>" & name
		else
			str=str  & "<font size=1>" & PostedAt & "</font>&nbsp;" & "&nbsp;<a href='adminShowMessage.asp?id=" & mesid & "&Fnumber="&Fnumber&"&SunId="&SunId&"'>" & subject & "</a>--"  & name
		end if
		str=str& "&nbsp;" & image & spaceing
		str=str& "</tr></td>"
		str=str & "</b>"
		str=str& "</tr></td>"
		str=str & "</b>"
		
		Response.Write str 
		 call ToDispMess(layer+1,mesid)
		RsFix.movenext
	loop
	
	RsFix.close
	set RsFix=nothing
End Sub	

Dim NumToCut
Dim LineLen 
Dim TextLine 
Dim MyString 
Dim New_Start 

Dim Start_Number 
Dim End_Number 


Function LineBreak(ManyString,NumToCut) ' פונקציה שחותכת את השורות  
Dim TempString 
Dim ManyTempString 

Dim OneLetter 

Dim Mylen 
Dim Postion 
Dim LastPostion 
Dim Oreh 

Mylen = Len(ManyString)
ManyTempString=""

Oreh = 0
LastPostion = 1

For Postion = 1 To Mylen
   TempString = ""
   Oreh = Oreh + 1
   OneLetter = Mid(ManyString, Postion, 2)

  If OneLetter = vbCrLf Then '<br> במקרה שהשורה נשברת הוספת    
      TempString = Mid(ManyString, LastPostion, Oreh - 1)
      ManyTempString=ManyTempString & TempString & "<br>" & vbCrLf
      LastPostion = Postion + 2
      Postion = Postion + 1
      Oreh = 0
  End If

   'במקרה שלא בחרנו את מספר התווים שמהם אנחנו רוצים לשבור את השורה
   If NumToCut = "" then NumToCut = 60 

      'response.write NumToCut
   If Oreh = NumToCut Then 'במקרה שהשורה יותר ארוכה ממספר התווים שבחרנו השורה תשבר
        
 For I = Postion To LastPostion Step -1
         OneLetter = Mid(ManyString, I, 1)

    If OneLetter = " " Then '<br> במקרה של רווח במקום שבו רצינו לשבור את השורה נוסיף את ה 
            TempString = Mid(ManyString, LastPostion, I - LastPostion)
            ManyTempString=ManyTempString & TempString & "<br>" & vbCrLf
            LastPostion = I + 1
            Postion = I
            Oreh = 0
 Exit For
      
     End If

 Next

    End If
      
 Next

 If Mylen > LastPostion Then 'אם יש עוד תווים אחרי ששברנו את השורה
   TempString = Mid(ManyString, LastPostion, Mylen - LastPostion + 1)
   ManyTempString=ManyTempString & TempString & "<br>" & vbCrLf
 End If

LineBreak=ManyTempString


End Function

%>





















