# Notice 101 implementation and handoff

This plan records the current assessment checkpoint. See the [requirements checklist](ASSESSMENT_REQUIREMENTS.md) for evidence and the [physical-phone guide](SUBMISSION_GUIDE.md) for remaining submission work.

## Completed implementation

| Milestone | Scope |
| --- | --- |
| Flutter configuration | Platform scaffolding, committed Gradle wrapper, locked dependencies, local artifact exclusions. |
| Mock API and persistence | Bilingual JSON, local Dio adapter, repository contract, deterministic failures, SharedPreferences read flags. |
| Notice state | Canonical list, derived unread count and filters, optimistic updates, bulk rollback, Retry. |
| Presentation | Single GoRouter route, bilingual UI, theme switching, skeleton, empty and error states, inline cards, swipe and attachment bonuses. |
| Regression fixes | Ordered refresh and save requests, correct overlapping rollback, retained expansion, and a scrollable 200% text layout. |
| Documentation preparation | Reviewer README, requirements evidence, AI disclosure, phone capture instructions, and reconnected iOS starter test source. |

The five existing commits organize implementation and verification work for review. Their order reflects repository preparation.

## Remaining submission tasks

1. Run the debug APK on one physical Android phone. Check loading, empty and caught-up states, failure and Retry after a real disconnect, and persistence after force-stop and relaunch.
2. Capture the screenshot matrix and 30-second recording from that phone. Add the real files and verify they open locally.
3. Inspect Bengali glyphs and the 200% scale flow on the phone. Check light and dark contrast and screen-reader announcements if time permits.
4. Review the documentation changes and Git status before committing, then verify the final repository and submit the requested link.
5. If iOS verification is needed, build and run the Runner scheme on macOS with Xcode. The original XCTest source is a scaffold and carries no behavioral assertions.

## Follow-up engineering work

Add device-level integration coverage, test recovery from a failed local storage write, migrate Android to built-in Kotlin when upgrading Flutter, and investigate the Cupertino icon-font warning. The current release APK uses debug signing for assessment installation.
