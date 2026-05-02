@REM ----------------------------------------------------------------------------
@REM Licensed to the Apache Software Foundation (ASF) under one
@REM or more contributor license agreements.  See the NOTICE file
@REM distributed with this work for additional information
@REM regarding copyright ownership.  The ASF licenses this file
@REM to you under the Apache License, Version 2.0 (the
@REM "License"); you may not use this file except in compliance
@REM with the License.  You may obtain a copy of the License at
@REM
@REM    http://www.apache.org/licenses/LICENSE-2.0
@REM
@REM Unless required by applicable law or agreed to in writing,
@REM software distributed under the License is distributed on an
@REM "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
@REM KIND, either express or implied.  See the License for the
@REM specific language governing permissions and limitations
@REM under the License.
@REM ----------------------------------------------------------------------------

@REM
@REM Maven startup script for Windows
@REM

@setlocal

set ERROR_CODE=0

@REM To isolate internal variables from possible post scripts, we use setlocal
setlocal

@REM ==== START VALIDATION ====
if not "%JAVA_HOME%" == "" goto OkJHome

echo.
echo ERROR: JAVA_HOME not found in your environment. Please set the JAVA_HOME variable in your system.
echo We cannot execute %0 correctly without it.
echo.
goto error

:OkJHome
if exist "%JAVA_HOME%\bin\java.exe" goto init

echo.
echo ERROR: JAVA_HOME is set to an invalid directory: %JAVA_HOME%
echo Please set the JAVA_HOME variable in your environment to match the
echo location of your Java installation.
echo.
goto error

@REM ==== END VALIDATION ====

:init

@REM Find the project base dir, i.e., the directory that contains the folder ".mvn".
@REM Fallback to current working directory if not found.

set MAVEN_PROJECTBASEDIR=%MAVEN_BASEDIR%
IF "%MAVEN_PROJECTBASEDIR%"=="" set MAVEN_PROJECTBASEDIR=%CD%

@REM Extension to allow automatically downloading the maven-wrapper.jar from Maven-central
@REM This allows using the maven wrapper in projects that prohibit checking in binary data.
if exist %MAVEN_PROJECTBASEDIR%\.mvn\wrapper\maven-wrapper.jar (
    if "%MVNW_VERBOSE%" == "true" (
        echo Found .mvn\wrapper\maven-wrapper.jar
    )
) else (
    if not "%MVNW_REPOURL%" == "" (
        SET DOWNLOAD_URL=%MVNW_REPOURL%/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar
    ) else (
        SET DOWNLOAD_URL=https://repo.maven.apache.org/maven2/org/apache/maven/wrapper/maven-wrapper/3.2.0/maven-wrapper-3.2.0.jar
    )

    if "%MVNW_VERBOSE%" == "true" (
        echo Couldn't find %MAVEN_PROJECTBASEDIR%\.mvn\wrapper\maven-wrapper.jar, downloading it ...
        echo Downloading from: %DOWNLOAD_URL%
    )

    powershell -Command "&{"^
		"$webclient = new-object System.Net.WebClient;"^
		"if (-not ([string]::IsNullOrEmpty('%MVNW_USERNAME%') -and [string]::IsNullOrEmpty('%MVNW_PASSWORD%'))) {"^
		"$webclient.Credentials = new-object System.Net.NetworkCredential('%MVNW_USERNAME%', '%MVNW_PASSWORD%');"^
		"}"^
		"[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $webclient.DownloadFile('%DOWNLOAD_URL%', '%MAVEN_PROJECTBASEDIR%\.mvn\wrapper\maven-wrapper.jar')"^
		"}"
    if "%ERRORLEVEL%" == "0" (
        if "%MVNW_VERBOSE%" == "true" (
            echo Successfully downloaded %MAVEN_PROJECTBASEDIR%\.mvn\wrapper\maven-wrapper.jar
        )
    ) else (
        if "%MVNW_VERBOSE%" == "true" (
            echo Failed to download %MAVEN_PROJECTBASEDIR%\.mvn\wrapper\maven-wrapper.jar
        )
        echo Error downloading Maven wrapper. Trying cached or system Maven.
    )
)

@REM Provide a "standardized" way to retrieve the CLI args that will
@REM work with both Windows and non-Windows executions.
if "%OS%" == "Windows_NT" setlocal

for /F "tokens=1,* delims= " %%A in ('findstr /B /C:"distributionUrl=" "%MAVEN_PROJECTBASEDIR%\.mvn\wrapper\maven-wrapper.properties"') do set DOWNLOAD_URL=%%B

@REM For old Maven this needs to be set to the full path to JAVA_HOME
if "%JAVA_HOME%" == "" (
    for /F "tokens=1-4 delims=. " %%j in ('java -fullversion 2^>^&1') do (
        set "JAVA_VERSION=%%j"
    )
) else (
    set "JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8"
)

setlocal enabledelayedexpansion
for /F "usebackq delims=" %%F in (`dir /b /s "%JAVA_HOME%\bin\java.exe" 2^>nul`) do (
    set "JAVA_EXE=%%F"
    goto run
)

if "%JAVA_EXE%"=="" (
    echo.
    echo ERROR: JAVA_HOME is not properly configured to run this script
    echo.
    goto error
)

:run
@REM Reaching here means variables are set and arguments have been captured
setlocal

"%JAVA_EXE%" ^
  -classpath "%MAVEN_PROJECTBASEDIR%\.mvn\wrapper\maven-wrapper.jar" ^
  "-Dmaven.multiModuleProjectDirectory=%MAVEN_PROJECTBASEDIR%" ^
  org.apache.maven.wrapper.MavenWrapperMain %*

if ERRORLEVEL 1 goto error
goto end

:error
set ERROR_CODE=1

:end
@endlocal & set ERROR_CODE=%ERROR_CODE%

if not "%FORK_MODE%"=="" (
    "%COMSPEC%" /C "exit /B %ERROR_CODE%"
)

exit /B %ERROR_CODE%
