Class Domain.Patients Extends (%Persistent, %JSON.Adaptor, %Populate)
{

Property Fullname As %String(MAXLEN = 250) [ Required ];

ClassMethod Add(fullname As %String) As %Status
{
    set patient = ..%New()
    set patient.Fullname = fullname
    set status = patient.%Save()
    return status
}

ClassMethod Delete(ID As %Integer) As %Status
{
    set status = ..%DeleteId(ID)
    return status
}

ClassMethod All(Output status As %Status) As %DynamicArray
{
    set result = []
    set stmt = ##class(%SQL.Statement).%New()
    set status = stmt.%Prepare("SELECT * FROM ""Domain"".Patients")
    if ($$$ISERR(status)) {
        return status
    }
    
    set rows = stmt.%Execute()
    while (rows.%Next(.status)) {
        set patient = {}
        set patient.ID = rows.%Get("ID")
        set patient.Fullname = rows.%Get("Fullname")
        do result.%Push(patient)
    }

    return result
}

Storage Default
{
<Data name="PatientsDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Fullname</Value>
</Value>
<Value name="3">
<Value>PropertyName</Value>
</Value>
<Value name="4">
<Value>Age</Value>
</Value>
</Data>
<DataLocation>^Domain.PatientsD</DataLocation>
<DefaultData>PatientsDefaultData</DefaultData>
<IdLocation>^Domain.PatientsD</IdLocation>
<IndexLocation>^Domain.PatientsI</IndexLocation>
<StreamLocation>^Domain.PatientsS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
