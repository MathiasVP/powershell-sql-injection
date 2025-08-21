param(
    [string]$userinput
)

# BAD: The user input is directly interpolated into the SQL query string
$query1 = "SELECT * FROM users WHERE name = '$userinput'"
Invoke-Sqlcmd -ServerInstance "MyServer" -Database "MyDatabase" -Query $query