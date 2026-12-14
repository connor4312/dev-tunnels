# Copyright (c) Microsoft Corporation.
# Licensed under the MIT license.

param([switch]$NoRestore)
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\Environment.ps1"
$project = "$PSScriptRoot\SdkHost.csproj"
$properties = @("-p:DirectoryBuildPropsPath=$PSScriptRoot\Directory.Build.props", '-p:TargetFrameworks=net10.0')
if (!$NoRestore) {
	dotnet restore $project @properties --source https://www.nuget.org/api/v2/ --nologo --verbosity quiet
	if ($LASTEXITCODE -ne 0) { throw 'dotnet restore failed' }
}
dotnet build $project @properties --no-restore --nologo --verbosity quiet
if ($LASTEXITCODE -ne 0) { throw 'dotnet build failed' }
