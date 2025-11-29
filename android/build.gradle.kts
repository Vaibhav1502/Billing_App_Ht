allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // --- FORCE PLUGINS CONFIGURATION START ---
    afterEvaluate {
        // This block runs for every plugin (isar, path_provider, etc.)
        val android = extensions.findByName("android")
        if (android != null) {
            try {
                // 1. Force ALL plugins to compile with SDK 36
                // This fixes the 'lStar not found' error
                val setCompileSdkVersion = android.javaClass.getMethod(
                    "setCompileSdkVersion",
                    Int::class.javaPrimitiveType
                )
                setCompileSdkVersion.invoke(android, 36)
            } catch (e: Exception) {
                println("Failed to force compileSdk for ${project.name}: $e")
            }

            // 2. Specific fix for Isar Namespace (Gradle 8.0 requirement)
            if (project.name == "isar_flutter_libs") {
                try {
                    val setNamespace =
                        android.javaClass.getMethod("setNamespace", String::class.java)
                    setNamespace.invoke(android, "dev.isar.isar_flutter_libs")
                } catch (e: Exception) {
                    println("Failed to set namespace for Isar: $e")
                }
            }
        }
    }
}

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

