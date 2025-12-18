#!/bin/bash

# Detect Java version
JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}' | cut -d. -f1)

echo "═══════════════════════════════════════════════"
echo "  PandaSpigot - Java $JAVA_VERSION"
echo "═══════════════════════════════════════════════"

# Base JVM flags
JVM_FLAGS="-Xmx2G -Xms2G -XX:+UseG1GC -XX:+ParallelRefProcEnabled"
JVM_FLAGS="$JVM_FLAGS -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions"
JVM_FLAGS="$JVM_FLAGS -XX:+DisableExplicitGC -XX:G1NewSizePercent=30"
JVM_FLAGS="$JVM_FLAGS -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M"
JVM_FLAGS="$JVM_FLAGS -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5"
JVM_FLAGS="$JVM_FLAGS -XX:G1MixedGCCountTarget=4"
JVM_FLAGS="$JVM_FLAGS -XX:InitiatingHeapOccupancyPercent=15"
JVM_FLAGS="$JVM_FLAGS -XX:G1MixedGCLiveThresholdPercent=90"
JVM_FLAGS="$JVM_FLAGS -XX:G1RSetUpdatingPauseTimePercent=5"
JVM_FLAGS="$JVM_FLAGS -XX:SurvivorRatio=32 -XX:+PerfDisableSharedMem"
JVM_FLAGS="$JVM_FLAGS -XX:MaxTenuringThreshold=1"

# Java 9+ module flags
if [ "$JAVA_VERSION" -ge 9 ]; then
    JVM_FLAGS="$JVM_FLAGS --add-opens java.base/java.lang=ALL-UNNAMED"
    JVM_FLAGS="$JVM_FLAGS --add-opens java.base/java.io=ALL-UNNAMED"
    JVM_FLAGS="$JVM_FLAGS --add-opens java.base/java.util=ALL-UNNAMED"
    JVM_FLAGS="$JVM_FLAGS --add-opens java.rmi/sun.rmi.transport=ALL-UNNAMED"
    echo "✓ Java 9+ module flags enabled"
fi

# Java 17+ optimizations
if [ "$JAVA_VERSION" -ge 17 ]; then
    echo "✓ Java 17+ detected - Using optimized G1GC"
fi

echo "═══════════════════════════════════════════════"

# Start server
java $JVM_FLAGS -jar paperclip.jar nogui
