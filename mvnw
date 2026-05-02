#!/bin/sh
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

if [ -z "$JAVA_HOME" ] ; then
  echo "ERROR: JAVA_HOME is not set and no 'java' command could be found in your PATH."
  exit 1
fi

JAVA_EXE="$JAVA_HOME/bin/java"

if [ ! -x "$JAVA_EXE" ] ; then
  echo "ERROR: JAVA_HOME is set to an invalid directory: $JAVA_HOME"
  echo "Please set the JAVA_HOME variable in your environment to match the"
  echo "location of your Java installation."
  exit 1
fi

# Resolve links - $0 may be a softlink
PRG="$0"
while [ -h "$PRG" ] ; do
  ls=`ls -ld "$PRG"`
  link=`expr "$ls" : '.*-> \(.*\)$'`
  if expr "$link" : '/.*' > /dev/null; then
    PRG="$link"
  else
    PRG=`dirname "$PRG"`/"$link"
  fi
done

PRGDIR=`dirname "$PRG"`
BASEDIR=`cd "$PRGDIR" > /dev/null && pwd`

MAVEN_PROJECTBASEDIR="${MAVEN_BASEDIR:-$BASEDIR}"

if [ ! -d "$MAVEN_PROJECTBASEDIR/.mvn/wrapper" ] ; then
    echo "ERROR: Maven wrapper directory not found: $MAVEN_PROJECTBASEDIR/.mvn/wrapper"
    exit 1
fi

MAVEN_WRAPPER_JAR="$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.jar"
MAVEN_WRAPPER_PROPERTIES="$MAVEN_PROJECTBASEDIR/.mvn/wrapper/maven-wrapper.properties"

# Get distribution URL
DOWNLOAD_URL=$(grep distributionUrl "$MAVEN_WRAPPER_PROPERTIES" | cut -d '=' -f 2)

if [ ! -f "$MAVEN_WRAPPER_JAR" ] ; then
    echo "Downloading Maven from: $DOWNLOAD_URL"
    mkdir -p "$MAVEN_PROJECTBASEDIR/.mvn/wrapper"
    curl -fsSL "$DOWNLOAD_URL" -o "$MAVEN_WRAPPER_JAR" || wget -q "$DOWNLOAD_URL" -O "$MAVEN_WRAPPER_JAR"
fi

exec "$JAVA_EXE" \
  -classpath "$MAVEN_WRAPPER_JAR" \
  "-Dmaven.multiModuleProjectDirectory=$MAVEN_PROJECTBASEDIR" \
  org.apache.maven.wrapper.MavenWrapperMain "$@"
