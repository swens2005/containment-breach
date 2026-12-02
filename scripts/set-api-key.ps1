<#
.SYNOPSIS
    Stores the model API key for live runs on this computer (story 16).

.DESCRIPTION
    Run this yourself, in your own terminal, from the repo root:

        powershell -ExecutionPolicy Bypass -File scripts\set-api-key.ps1

    It asks for the key with hidden input and stores it as the user
    environment variable ANTHROPIC_API_KEY. Nothing is printed and
    nothing is written to this repo.

    Where it is kept: in your Windows user profile. Every program you
    run can read it, so set a spending limit for the key in the
    vendor's console too. The suite has its own caps on top of that
    (a token limit, a cap per run, a cap per month).

    To take the key away again:

        powershell -ExecutionPolicy Bypass -File scripts\set-api-key.ps1 -Remove
#>

param([switch] $Remove)

$ErrorActionPreference = 'Stop'
$name = 'ANTHROPIC_API_KEY'

if ($Remove) {
    [Environment]::SetEnvironmentVariable($name, $null, 'User')
    Write-Host "$name is removed from your user profile."
    exit 0
}

$secure = Read-Host -Prompt 'API key (input is hidden)' -AsSecureString
$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
try { $key = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr) }
finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }

if ($null -eq $key) { $key = '' }
$key = $key.Trim()

if ($key -eq '') { throw 'The key cannot be empty. Nothing was stored.' }
if ($key -notmatch '^sk-ant-[A-Za-z0-9_\-]{20,}$') {
    throw 'That does not look like a key of this vendor (it should start with "sk-ant-"). Nothing was stored.'
}

[Environment]::SetEnvironmentVariable($name, $key, 'User')
$key = $null

Write-Host "$name is stored in your user profile. Nothing was printed or saved in this repo."
Write-Host 'Set a spending limit for this key in the vendor console as well.'
