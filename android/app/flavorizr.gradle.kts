import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.apoorva.visaworldmap.development"
            resValue(type = "string", name = "app_name", value = "Visado Dev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.apoorva.visaworldmap.staging"
            resValue(type = "string", name = "app_name", value = "Visado Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.apoorva.visaworldmap"
            resValue(type = "string", name = "app_name", value = "Visado")
        }
    }

    buildFeatures.resValues = true
}