# Lab 1A Boilerplate: File Structuring | Design Pattern

Starter code for Laboratory Activity 1A. Copy these files into your
Flutter project (folder `surname_mobprog`), replacing `surname` with
your own surname.

## Files

- `pubspec.yaml` - project name, flutter_screenutil 5.9.3, provider 6.1.5.
- `lib/main.dart` - app entry: ScreenUtilInit (360x690), MaterialApp,
  routes `/home` and `/newsfeed`.
- `lib/constants.dart` - colors used in many places (Facebook blue).
- `lib/screens/home_screen.dart` - "facebook" app bar, bottom navigation
  (Home, Notifications).
- `lib/screens/newsfeed_screen.dart` - the list of two posts, and the
  `Post` model.
- `lib/widgets/custom_text.dart` - reusable text widget (DRY).
- `lib/widgets/newsfeed_card.dart` - one post card: avatar, name, date,
  post text, optional image, like/comment/share, "Write a comment...".

## Your TODOs

1. In `pubspec.yaml`, replace `surname` with your own surname.
2. In `newsfeed_screen.dart`, Post 1 is YOUR post: replace 'Your Name'
   with your own name and write your own post text. Post 2 is by a
   CLASSMATE you pick: replace "Classmate's Name" with their name.
3. An image file named `post_image.png` is already in `assets/images/`
   (a placeholder). Replace it with your own image, or change the
   `imageAsset` path to your own image. If the file is missing, the card
   shows a grey placeholder instead of crashing.
   Fonts are optional: the font lines in `pubspec.yaml` are commented out.
   Add your font files to `assets/fonts/` and uncomment them to use them.
4. Do the three enhancements (image widget, avatar, widget-based
   like/comment buttons). Each one is marked with a TODO in the code.

## Run it

```
flutter pub get
flutter run
```

## Submit

Follow the Requirements for Submission in the activity file: the
discussion answer in README.md, screenshots before and after the
enhancement, and the link to your GitHub project repository.

---

## Lab Activity 1: Discussion

**How did you integrate the Image into `newsfeed_card.dart` and make it
dynamic whether it has an image or not?**

1. **Data first.** Each `Post` has an optional field `String? imageAsset`.
   If the post has a picture, it holds the asset path
   (`'assets/images/post_image.png'`); if not, it is `null`.
   `NewsFeedScreen` passes that value to `NewsFeedCard`.
2. **Declare the asset.** `assets/images/` is listed under `flutter: assets:`
   in `pubspec.yaml`, so Flutter bundles the image with the app.
3. **Use the `Image` widget.** In `NewsFeedCard`, `Image.asset(imageAsset!)`
   draws the picture. It is wrapped in `ClipRRect` for rounded corners and
   uses `width: double.infinity`, a fixed `height` and `fit: BoxFit.cover`
   so every image fills the card the same way.
4. **Make it dynamic with collection-if.** The image area is written as
   `if (imageAsset != null) ...[ ClipRRect(...), SizedBox(...) ]`.
   When `imageAsset` is `null`, the whole block (image and its spacing) is
   not built, so a text-only post has no empty gap. When it has a value,
   the image appears. One widget handles both kinds of post.
5. **Safe fallback.** `errorBuilder` shows a grey placeholder box if the
   file path is wrong, so the app does not crash.

**Other enhancements**

- *Avatar:* `CircleAvatar` with `backgroundImage: AssetImage(avatarAsset!)`
  (`owl.jpg`); if `avatarAsset` is `null` it shows the `Icons.person` icon.
- *Buttons:* Like, Comment and Share are one reusable widget,
  `_ActionButton` (a `TextButton.icon`), instead of repeated icon code.

**Fonts (from `assets.rar`):** `Klavika` (`KlavikaBoldBold.otf`) is used for
the "facebook" logo text; `Frutiger` (`FrutigerLTStd-Roman.otf`) is the app
default through `ThemeData(fontFamily: 'Frutiger')` and `CustomText`.
