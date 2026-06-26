Class Config.Api.Gateway Extends %RegisteredObject
{

ClassMethod Create() As %Status
{
    set $Namespace = "%SYS"
    set webAppPath = "/csp/user/api"
    
    if ('##class(Security.Applications).Exists(webAppPath)) {
        set props("AutheEnabled") = 64
        set props("NameSpace") = "USER"
        set props("IsNameSpaceDefault") = 1
        set props("DispatchClass") = "Api.Gateway"
        set props("MatchRoles")=":%All"
        
        set status = ##class(Security.Applications).Create(webAppPath, .props)
        if $$$ISERR(status) {
            do $System.Status.DisplayError(status)
            return status
        }

        write "Web application ", webAppPath, " created successfully.", !
    }
    
    return $$$OK
}

}
