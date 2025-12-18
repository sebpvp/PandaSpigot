# PandaSpigot - Java 11/17 Support

This fork adds Java 11 and Java 17 compatibility to PandaSpigot 1.8.8.

## ✅ Supported Java Versions

- **Java 8** (LTS) - Original support
- **Java 11** (LTS) - Fully tested
- **Java 17** (LTS) - Fully tested ⭐ **Recommended**

## 🔨 Building

**Requirements:**
- JDK 17 (for building)
- Git
- Bash

**Build commands:**
```bash
# Setup workspace
./panda setup

# Build server JAR
./panda jar
```

The final JAR (`paperclip.jar`) is compatible with Java 8, 11, and 17.

## 🚀 Running

**Java 8:**
```bash
java -Xmx2G -Xms2G -jar paperclip.jar nogui
```

**Java 11/17:**
```bash
java -Xmx2G -Xms2G \
  --add-opens java.base/java.lang=ALL-UNNAMED \
  --add-opens java.base/java.io=ALL-UNNAMED \
  --add-opens java.base/java.util=ALL-UNNAMED \
  -jar paperclip.jar nogui
```

**Or use the optimized startup script:**
```bash
./start.sh
```

## 🎯 Performance

Java 17 offers ~10-15% better performance than Java 8 on 1.8.8 servers.

## 📝 Changes

- Added Java 9+ module access flags
- Updated Gradle configuration for multi-version support
- Netty 4.1.x already included (from upstream)
- Optimized JVM flags for G1GC

## 🙏 Credits

Based on [PandaSpigot](https://github.com/hpfxd/PandaSpigot) by hpfxd.
Java 11/17 compatibility by sebpvp.
