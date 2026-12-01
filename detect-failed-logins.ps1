# Windows Brute Force Detection
# Detect repeated failed login attempts (Event ID 4625)

$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4625
} -MaxEvents 500

$results = foreach ($event in $events) {
    $xml = [xml]$event.ToXml()
    $data = @{}

    foreach ($item in $xml.Event.EventData.Data) {
        $data[$item.Name] = $item.'#text'
    }

    [PSCustomObject]@{
        TimeCreated = $event.TimeCreated
        Account     = $data['TargetUserName']
        SourceIP    = $data['IpAddress']
        LogonType   = $data['LogonType']
    }
}

$results |
Group-Object Account |
Where-Object { $_.Count -ge 5 } |
Select-Object Name, Count
