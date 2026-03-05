Imports System.Web.SessionState
Public Class RM_Resume
    Inherits WebPages.Template.WhizTemplate
    Public m_PKToken_FromString As String = ""
    Public m_PrevPKToken_FromString As String = ""
    'Commented and added by riddhesh on 08 May 2024
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        MyBase.ApplySecurity(True)
        'added by imran on 06-02-2023  
        Dim strstring As String
        strstring = Session("intUserID").ToString
        'End of comment by imran on 06-02-2023 

        Dim userAgent As String = Request.UserAgent & DateTime.Now.ToString() & Guid.NewGuid().ToString()

        Dim EmployeeID = Trim(Request.QueryString("EmployeeID") & "")
        Dim PkToken = Trim(Request.QueryString("PkToken") & "")
        m_PrevPKToken_FromString = PkToken
        'ValidateTokenForResume()
        m_PKToken_FromString = GeneratePK_TokenResumePage(EmployeeID)
        ' m_PrevPKToken_FromString = Session("PreviousToken")
        ValidatePK_TokenResumePage(EmployeeID, m_PKToken_FromString, m_PrevPKToken_FromString)
        ' Session("PreviousToken") = m_PKToken_FromString
    End Sub

    'Protected Sub ValidateTokenForResume()
    '    m_PKToken_FromString = Trim(Request.QueryString("PKToken") & "")
    '    Dim EmployeeID = Trim(Request.QueryString("EmployeeID") & "")
    '    Dim TagID = Trim(Request.QueryString("TagID") & "")

    '    If (((m_PKToken_FromString = "") And (HttpContext.Current.Session("intUserID").ToString <> "0")) Or (CommonFunctions.Security.Token.ValidateToken(TagID + EmployeeID + CType(Session("intUserID"), String), m_PKToken_FromString) = False)) Then

    '        System.Web.HttpContext.Current.Response.Redirect("../../General/CommonPage.aspx?MasterTagID=1836")

    '    End If
    'End Sub


    <System.Web.Services.WebMethod()>
    Public Shared Function GeneratePK_TokenResumePage(ByVal EmployeeID As String) As String
        'Dim userAgent As String = Request.UserAgent
        Dim m_PKToken_FromResumeList As String
        m_PKToken_FromResumeList = CommonFunctions.Security.Token.GetToken("0" + EmployeeID + CType(HttpContext.Current.Session("intUserID"), String))

        Return m_PKToken_FromResumeList
    End Function

    <System.Web.Services.WebMethod()>
    Public Shared Function ValidatePK_TokenResumePage(ByVal EmployeeID As String, ByVal PKToken As String, ByVal PrevPKToken As String) As Boolean
        Try
            If (((PKToken = "") And (HttpContext.Current.Session("intUserID").ToString <> "0")) Or (CommonFunctions.Security.Token.ValidateToken("0" + EmployeeID + CType(HttpContext.Current.Session("intUserID"), String), PKToken) = False)) Then
                System.Web.HttpContext.Current.Response.Redirect("../../General/CommonPage.aspx?MasterTagID=1836")

            ElseIf PrevPKToken <> "" Then
                If PrevPKToken <> PKToken Then
                    System.Web.HttpContext.Current.Response.Redirect("../../General/CommonPage.aspx?MasterTagID=1836")
                Else Return True
                End If
            Else
                Return True
            End If

        Catch ex As Exception
            Return False
        End Try
    End Function
    'End of Commented and added by riddhesh on 08 May 2024
End Class