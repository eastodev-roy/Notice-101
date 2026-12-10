import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../../../core/providers/debug_settings_provider.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/snackbar_helper.dart';
import '../providers/notice_provider.dart';

/// Debug-only control sheet exposing deterministic one-shot failure switches,
/// empty simulation, and mock/storage reset.
class NoticeDebugPanel extends ConsumerWidget {
  const NoticeDebugPanel({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => const NoticeDebugPanel(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debugState = ref.watch(debugSettingsControllerProvider);
    final debugController = ref.read(debugSettingsControllerProvider.notifier);
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          0,
          AppSpacing.md,
          AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.debugControlsTitle.tr(),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugFailNextLoad.tr()),
              value: debugState.failNextLoadOnce,
              onChanged: debugController.setFailNextLoadOnce,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugFailNextSave.tr()),
              value: debugState.failNextSaveOnce,
              onChanged: debugController.setFailNextSaveOnce,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.debugSimulateEmpty.tr()),
              value: debugState.simulateEmptyResponse,
              onChanged: (value) async {
                debugController.setSimulateEmptyResponse(value);
                await ref
                    .read(noticeControllerProvider.notifier)
                    .refreshNotices();
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.restore_rounded),
                label: Text(LocaleKeys.debugResetData.tr()),
                onPressed: () async {
                  debugController.resetAll();
                  Navigator.of(context).pop();
                  await ref
                      .read(noticeControllerProvider.notifier)
                      .resetAllData();
                  if (context.mounted) {
                    SnackbarHelper.showInfo(
                      context,
                      LocaleKeys.debugResetDone.tr(),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
