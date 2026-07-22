plugins {
    id("java")
    application
}

group = "io.qpointz.mill"
version = "1.0-SNAPSHOT"

application {
    mainClass.set("io.qpointz.mill.examples.Main")
}

repositories {
    mavenCentral()
}

dependencies {
    implementation("io.qpointz.mill:mill-jdbc-driver:0.7.0")
    testImplementation(platform("org.junit:junit-bom:5.10.0"))
    testImplementation("org.junit.jupiter:junit-jupiter")
    testRuntimeOnly("org.junit.platform:junit-platform-launcher")
}

tasks.test {
    useJUnitPlatform()
}