import Foundation

enum FavoritesLibrary {
    static let items: [FavoriteItem] = [
        FavoriteItem(
            title: "Bench Press",
            subtitle: "Chest · Barbell",
            imageName: "bench-press",
            rating: 5,
            details:
                "Lying on a flat bench, you lower the barbell to your mid-chest and press it back up to lockout. It's the classic upper-body strength lift, working the chest, front delts and triceps together. Keeping the shoulder blades pinched and the feet planted makes it both stronger and easier on the shoulders."
        ),
        FavoriteItem(
            title: "Incline Dumbbell Press",
            subtitle: "Upper chest · Dumbbells",
            imageName: "incline-db-press",
            rating: 4,
            details:
                "Performed on a bench set to about 30 degrees, this press shifts more of the work to the upper chest. Dumbbells let each arm move on its own, which evens out strength imbalances and allows a deeper stretch at the bottom. It's a great second pressing movement after the flat bench."
        ),
        FavoriteItem(
            title: "Dips",
            subtitle: "Chest & triceps · Bodyweight",
            imageName: "dips",
            rating: 4,
            details:
                "Supporting yourself on parallel bars, you lower your body until the shoulders are just below the elbows and push back up. Leaning forward puts more work on the chest, while staying upright targets the triceps. Once bodyweight gets easy, a dip belt with extra plates keeps the progress going."
        ),
        FavoriteItem(
            title: "Push-ups",
            subtitle: "Chest · Bodyweight",
            imageName: "pushups",
            rating: 3,
            details:
                "The push-up is the simplest pressing exercise there is, needing nothing but the floor. Keeping the body in a straight line from head to heels turns it into a core exercise as well. Elevating the feet, adding a pause or wearing a loaded backpack makes it harder as you get stronger."
        ),

        FavoriteItem(
            title: "Pull-ups",
            subtitle: "Back · Bodyweight",
            imageName: "pullups",
            rating: 5,
            details: """
                Hanging from a bar with an overhand grip, you pull yourself up until your chin clears it. It's one of the best tests of relative strength and builds a wide, strong back.

                The lats do most of the work, helped by the biceps, rear delts and the muscles between the shoulder blades. Because you lift your whole body, the core and grip get stronger along the way too.

                Good form starts from a dead hang with the arms fully straight. Pull the shoulder blades down first, then drive the elbows toward your ribs instead of just bending the arms. Keep the legs still and lower yourself slowly. Swinging and half reps make the numbers look better, but they build less strength.

                Resistance bands are a great way to build up to full bodyweight reps: start with a thick band and switch to thinner ones as you get stronger. Slow negatives, jumping to the top and lowering for three to five seconds, work well too. Once ten clean reps feel easy, a dip belt with a small plate keeps the progress going.
                """
        ),
        FavoriteItem(
            title: "Lat Pulldown",
            subtitle: "Lats · Cable",
            imageName: "lat-pulldown",
            rating: 4,
            details:
                "Seated at a cable station, you pull a wide bar down to your upper chest while keeping the torso tall. It trains the same muscles as the pull-up, but the weight can be adjusted in small steps. That makes it ideal both for building up to pull-ups and for adding extra back volume."
        ),
        FavoriteItem(
            title: "Wide-Grip Pulley Row",
            subtitle: "Upper back · Cable",
            imageName: "wide-grip-pulley-row",
            rating: 4,
            details:
                "Sitting at a low cable with a wide bar, you row the handle to your lower chest and squeeze the shoulder blades together. The wide grip emphasizes the upper back and rear delts more than the lats. Controlling the weight on the way back out is where most of the benefit comes from."
        ),
        FavoriteItem(
            title: "Face Pulls",
            subtitle: "Rear delts · Cable",
            imageName: "face-pulls",
            rating: 3,
            details:
                "Using a rope on a high cable, you pull toward your face while spreading the rope ends apart. The movement strengthens the rear delts and the small muscles that stabilize the shoulder. It balances out all the pressing work and helps keep the shoulders healthy and the posture upright."
        ),

        FavoriteItem(
            title: "Seated Dumbbell Shoulder Press",
            subtitle: "Shoulders · Dumbbells",
            imageName: "db-seated-shoulder-press",
            rating: 4,
            details:
                "Sitting on an upright bench, you press two dumbbells from shoulder height to overhead. The back support removes most of the balance demand, so you can focus purely on the shoulders and triceps. Lowering the dumbbells slowly to ear level gives a full range of motion."
        ),
        FavoriteItem(
            title: "Dumbbell Lateral Raise",
            subtitle: "Side delts · Dumbbells",
            imageName: "db-lateral-raise",
            rating: 3,
            details:
                "Holding light dumbbells at your sides, you raise them out to shoulder height with slightly bent elbows. It isolates the side delts, the muscle that makes the shoulders look wider. Strict form with a lighter weight beats swinging a heavy one every time."
        ),

        FavoriteItem(
            title: "Seated Incline Dumbbell Biceps Curl",
            subtitle: "Biceps · Dumbbells",
            imageName: "seated-Incline-db-biceps-curl",
            rating: 4,
            details:
                "Sitting back on an incline bench lets the arms hang behind the body, putting the biceps in a deep stretch. Curling from that position challenges the muscle through its full length. Because momentum is almost impossible here, even light dumbbells feel heavy."
        ),
        FavoriteItem(
            title: "Hammer Curl",
            subtitle: "Biceps & forearms · Dumbbells",
            imageName: "hammer-curl",
            rating: 3,
            details:
                "With the palms facing each other, you curl the dumbbells up as if swinging a hammer. This neutral grip works the brachialis and forearms along with the biceps. It's usually a bit stronger than a regular curl and adds thickness to the arms."
        ),
        FavoriteItem(
            title: "Skull Crusher",
            subtitle: "Triceps · EZ bar",
            imageName: "skull-crusher",
            rating: 3,
            details:
                "Lying on a bench, you lower an EZ bar toward your forehead by bending only at the elbows, then extend back up. It isolates the triceps, especially the long head, which makes up most of the upper arm's size. Lowering the bar slightly behind the head increases the stretch and keeps the elbows comfortable."
        ),

        FavoriteItem(
            title: "Squats",
            subtitle: "Quads & glutes · Barbell",
            imageName: "squats",
            rating: 5,
            details:
                "With a barbell across the upper back, you bend at the hips and knees until the thighs are at least parallel to the floor, then stand back up. It's often called the king of leg exercises because it trains the quads, glutes and core at once. A braced core and knees tracking over the toes are the keys to good form."
        ),
        FavoriteItem(
            title: "Deadlift",
            subtitle: "Posterior chain · Barbell",
            imageName: "deadlift",
            rating: 5,
            details:
                "You lift a loaded barbell from the floor to a standing position, keeping it close to your legs the whole way. It trains nearly the entire back of the body, from the hamstrings and glutes to the upper back and grip. Few lifts let you move as much weight, which makes progress on it especially satisfying."
        ),
        FavoriteItem(
            title: "Barbell Romanian Deadlift",
            subtitle: "Hamstrings · Barbell",
            imageName: "bb-rdl",
            rating: 4,
            details:
                "Starting from standing, you push the hips back and slide the barbell down your thighs until you feel a strong hamstring stretch. Unlike the regular deadlift, the bar doesn't touch the floor between reps. It's one of the best exercises for building the hamstrings and glutes."
        ),
        FavoriteItem(
            title: "Leg Extension",
            subtitle: "Quads · Machine",
            imageName: "leg-extension",
            rating: 3,
            details:
                "Sitting in a machine with a pad on your shins, you straighten your knees against the resistance. It's the only common exercise that isolates the quadriceps completely. A short pause at the top makes every rep count."
        ),
        FavoriteItem(
            title: "Seated Leg Curl",
            subtitle: "Hamstrings · Machine",
            imageName: "seated-leg-curl",
            rating: 3,
            details:
                "In a seated machine, you pull the pad down and back by bending your knees. Because the hips are bent while seated, the hamstrings are trained in a stretched position. It pairs well with the leg extension to balance the front and back of the thighs."
        ),
        FavoriteItem(
            title: "Standing Calf Raise",
            subtitle: "Calves · Machine",
            imageName: "standing-calf-raise",
            rating: 2,
            details:
                "Standing on the edge of a platform, you rise up on your toes as high as possible and lower slowly into a stretch. Calves carry you all day, so they respond best to a full range of motion and plenty of reps. A one-second pause at the bottom removes the bounce and makes the exercise far more effective."
        ),

        FavoriteItem(
            title: "Reverse Crunch",
            subtitle: "Abs · Bodyweight",
            imageName: "reverse-crunch",
            rating: 2,
            details:
                "Lying on your back with the knees bent, you curl your hips off the floor toward your chest. The movement targets the lower part of the abs without straining the neck. Moving slowly and not swinging the legs keeps the tension on the core."
        ),
    ]
}
