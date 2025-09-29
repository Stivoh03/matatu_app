buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath("com.android.tools.build:gradle:7.3.0")
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:1.7.10")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}

// Set build directory
val buildDir = File(rootProject.projectDir, "build")
if (!buildDir.exists()) {
    buildDir.mkdirs()
}
rootProject.buildDir = buildDir

subprojects {
    project.buildDir = File(rootProject.buildDir, project.name)
}
