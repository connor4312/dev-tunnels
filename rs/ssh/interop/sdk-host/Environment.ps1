# Copyright (c) Microsoft Corporation.
# Licensed under the MIT license.

$env:DOTNET_CLI_HOME = "$PSScriptRoot\obj\dotnet-home"
$env:DOTNET_CLI_TELEMETRY_OPTOUT = '1'
$env:DOTNET_GENERATE_ASPNET_CERTIFICATE = 'false'
$env:DOTNET_SKIP_FIRST_TIME_EXPERIENCE = '1'
$env:NUGET_PACKAGES = "$PSScriptRoot\obj\packages"
$env:NUGET_HTTP_CACHE_PATH = "$PSScriptRoot\obj\nuget-http-cache"
$env:NUGET_SCRATCH = "$PSScriptRoot\obj\nuget-scratch"
$env:NUGET_PLUGINS_CACHE_PATH = "$PSScriptRoot\obj\nuget-plugins"
