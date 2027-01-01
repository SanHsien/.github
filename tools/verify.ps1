#requires -Version 7.0
[CmdletBinding()]
param(
    [string]$FundingFile = (Join-Path $PSScriptRoot '../.github/FUNDING.yml')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Pin both destinations. Reading exact lines also rejects extra or duplicate YAML keys.
$expected = @(
    'ko_fi: SanHsien'
    'custom: ["https://p.ecpay.com.tw/C93537C"]'
)
$actual = @(Get-Content -LiteralPath $FundingFile -Encoding utf8)
if ($actual.Count -ne $expected.Count) {
    throw 'Expected exactly two funding entries. Review the global sponsor destinations.'
}
for ($i = 0; $i -lt $expected.Count; $i++) {
    if (-not [string]::Equals($actual[$i], $expected[$i], [StringComparison]::Ordinal)) {
        throw "Unexpected funding entry at line $($i + 1). Review the destination before updating the test."
    }
}
Write-Output 'Verified both global sponsor destinations.'
