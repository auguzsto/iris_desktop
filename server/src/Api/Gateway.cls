Class Api.Gateway Extends %CSP.REST
{

XData UrlMap [ XMLNamespace = "http://www.intersystems.com/urlmap" ]
{
<Routes>
<Route Url="/gateway" Method="POST" Call="Execute" Cors="false"/>
</Routes>
}


ClassMethod Execute() As %Status
{
    do %response.SetHeader("content-type", "application/json")
    set return = {"errors": [], "result": {}}
    set body = {}.%FromJSON(%request.Content)
    set classname = body.classname
    set method = body.method
    set args = $ZSTRIP(body.args.%ToJSON(), "<>", "[]")
    

    set isClassnameExists = (##class(%Dictionary.CompiledClass).%ExistsId(classname))
    if ('isClassnameExists) {
        do return.errors.%Push({"error": "Classname does not exist."})
    }

    set result = $XECUTE("return ##class("_classname_")."_method_"("_args_")")
    set return.result = result
    write return.%ToJSON()
    return $$$OK
}

}
