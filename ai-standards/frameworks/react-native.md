# React Native

Applies on top of `frameworks/react.md`.

- Detect Expo vs bare from the project; do not add native modules or change native config without asking (L2; production/native config changes L3).
- Use RN primitives (`View`, `Text`, `Pressable`) and the project's styling approach (`StyleSheet`, NativeWind, etc.). No DOM elements or CSS-only features.
- Lists: `FlatList`/`SectionList` (or the project's list lib) with `keyExtractor`, stable item components, no inline heavy renderers; avoid `ScrollView` for long data.
- Handle both iOS and Android; use `Platform` checks sparingly and note platform-specific behaviour.
- Safe areas, keyboard avoidance, and different screen sizes/orientations must work.
- Touch targets at least 44x44pt; use `accessibilityLabel`, `accessibilityRole`, `accessibilityState`.
- Navigation: use the project's existing navigator and typed route params; don't add another.
- Animations: prefer the animation library already in use; keep work on the native driver/UI thread.
- Images: right-sized, cached, with placeholders. Avoid large JSON/bridge traffic in render paths.
- Secrets/tokens go in secure storage, not AsyncStorage (`quality/security.md`).
- Cannot verify on device? Say so in the final report.
