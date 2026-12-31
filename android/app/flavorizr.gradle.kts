import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.wherelog.development"
            resValue(type = "string", name = "app_name", value = "Wherelog Dev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.wherelog.staging"
            resValue(type = "string", name = "app_name", value = "Wherelog Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.wherelog"
            resValue(type = "string", name = "app_name", value = "Wherelog")
        }
    }

    buildFeatures.resValues = true
}