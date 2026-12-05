# Gson guarda y lee estos modelos mediante reflexión.
# Conservar sus campos y nombres para que la caché JSON sea estable.
-keepclassmembers,allowoptimization class dev.terry1921.nenektrivia.model.honor.HonorModel {
    <fields>;
}

-keepclassmembers,allowoptimization class dev.terry1921.nenektrivia.model.category.leaderboard.PlayerScore {
    <fields>;
}
