Class Demo.Data Extends (%Persistent, %Populate, %JSON.Adaptor)
{

Property Title As %String;

Property Name As %String;

Property SSN As %String;

Property Company As %String;

Property City As %String;

Storage Default
{
<Data name="DataDefaultData">
<Value name="1">
<Value>%%CLASSNAME</Value>
</Value>
<Value name="2">
<Value>Title</Value>
</Value>
<Value name="3">
<Value>Name</Value>
</Value>
<Value name="4">
<Value>SSN</Value>
</Value>
<Value name="5">
<Value>Company</Value>
</Value>
<Value name="6">
<Value>City</Value>
</Value>
</Data>
<DataLocation>^Demo.DataD</DataLocation>
<DefaultData>DataDefaultData</DefaultData>
<IdLocation>^Demo.DataD</IdLocation>
<IndexLocation>^Demo.DataI</IndexLocation>
<StreamLocation>^Demo.DataS</StreamLocation>
<Type>%Storage.Persistent</Type>
}

}
