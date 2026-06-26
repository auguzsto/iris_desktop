Class Api.Gateway Extends %CSP.REST
{

Parameter CONTENTTYPE = "application/json";

XData UrlMap [ XMLNamespace = "http://www.intersystems.com/urlmap" ]
{
<Routes>
<Route Url="/gateway" Method="POST" Call="Execute" Cors="false"/>
</Routes>
}


ClassMethod Execute() As %Status
{
    set return = {"errors": [], "result": {}}

    Try {
        set body = {}.%FromJSON(%request.Content)
        set classname = body.classname
        set method = body.method
        set args = $ZSTRIP(body.args.%ToJSON(), "<>", "[]")

        set result = $XECUTE("return ##class("_classname_")."_method_"("_args_")")
        set return.result = result
        write return.%ToJSON()
        return $$$OK
    }
    Catch ex {
        set %response.Status = 400
        set status = ex.AsStatus()
        do return.errors.%Push($SYSTEM.Status.GetErrorText(status))
        write return.%ToJSON()
        return $$$OK
    }
}

}
