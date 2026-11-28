$s = [System.IO.File]::ReadAllText('index.html', [System.Text.Encoding]::UTF8)
$names = [regex]::Matches($s, 'unidade: "([^"]+)"') | ForEach-Object { $_.Groups[1].Value }
$distinct = $names | Sort-Object -Unique
Write-Host 'distinct unidade in dadosAulas:'
$distinct | ForEach-Object { Write-Host ('  [' + $_ + ']') }
$nomes = [regex]::Matches($s, 'nome: "([^"]+)"') | ForEach-Object { $_.Groups[1].Value }
Write-Host 'nome in unidadesInfo:'
$nomes | ForEach-Object { Write-Host ('  [' + $_ + ']') }
# check period strings
$periods = [regex]::Matches($s, '"(Manh[^"]*)", "(Tarde)", "(Noite)", "(Hor[^"]*)"') 
Write-Host 'period literal search done'
# Check if periodFromHorario strings match
Write-Host 'contains Manha with tilde in period array:'
$s.Contains('"Manh' + [char]0x00E3 + 'a"')