import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:gameapp/core/constants/layout_constants.dart';
import 'package:gameapp/core/extension/context_extension.dart';
import 'package:gameapp/core/services/logger_service.dart';
import 'package:gameapp/product/constants/product_constants.dart';
import 'package:gameapp/product/providers/general_provider.dart';
import 'package:provider/provider.dart';
import 'package:stacked/stacked.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/services/navigation_service.dart';
import 'settings_view_model.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool _isMusicPlaying = true;
  bool _isSoundEnabled = true;

  static const Color _textColor = Colors.white;
  static const Color _buttonColor = Colors.white;
  static const Color _buttonTextColor = Colors.blue;
  static const Color _containerColor = Colors.blue;
  static const Color _activeButtonColor = Colors.white;
  static const Color _inactiveButtonColor = Colors.grey;
  static const double _dialogBorderRadius = 20.0;
  static const double _iconSize = 60.0;
  static const double _closeIconSize = 45.0;
  static const double _suffixIconSize = 40.0;

  final Uri _privacyPolicyUrl = Uri.parse('https://google.com');
  final Uri _supportUrl = Uri.parse('https://google.com');

  @override
  void initState() {
    super.initState();
    _initializeAudioState();
  }

  void _initializeAudioState() {
    _isMusicPlaying = true;
    _isSoundEnabled = true;
  }

  Future<void> _launchUrl(Uri url) async {
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        if (mounted) {
          ScaffoldMessenger.of(NavigationService.instance.context).showSnackBar(
            SnackBar(content: Text('Could not open ${url.toString()}')),
          );
        }
      }
    } catch (e, stackTrace) {
      LoggerService.instance.error(
        'Failed to launch URL: ${url.toString()}',
        error: e,
        stackTrace: stackTrace,
        tag: 'SettingsView',
      );
      if (mounted) {
        ScaffoldMessenger.of(NavigationService.instance.context).showSnackBar(
          const SnackBar(content: Text('Error opening URL')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SettingsViewModel>.reactive(
      viewModelBuilder: () => SettingsViewModel(),
      builder: _buildView,
    );
  }

  Widget _buildView(
      BuildContext context, SettingsViewModel viewModel, Widget? child) {
    final user = context.watch<GeneralProvider>().user;

    return Center(
      child: SingleChildScrollView(
        child: SizedBox(
          width: context.width / 1.4,
          height: context.height / 1.4,
          child: Material(
            color: _containerColor,
            borderRadius: BorderRadius.circular(_dialogBorderRadius),
            child: Column(
              children: [
                LayoutConstants.midEmptyHeight,
                _buildHeader(viewModel),
                _buildUsernameField(user?.username),
                _buildAudioControls(context),
                _buildActionButtons(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(SettingsViewModel viewModel) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const Text(
          'SETTINGS',
          style: TextStyle(
            color: _textColor,
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
        IconButton(
          icon: const Icon(
            Icons.cancel_presentation_outlined,
            color: _textColor,
            size: _closeIconSize,
          ),
          onPressed: viewModel.returnBack,
        ),
      ],
    );
  }

  Widget _buildUsernameField(String? username) {
    return Padding(
      padding: LayoutConstants.midAllPadding,
      child: TextField(
        readOnly: true,
        enabled: false,
        style: const TextStyle(
          fontSize: 30,
          color: _textColor,
        ),
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          suffixIcon: const Icon(
            Icons.transit_enterexit_rounded,
            size: _suffixIconSize,
            color: _textColor,
          ),
          hintText: username ?? 'username',
          hintStyle: const TextStyle(
            fontSize: 30,
            color: _textColor,
          ),
          labelStyle: const TextStyle(
            fontSize: 30,
            color: _textColor,
          ),
        ),
      ),
    );
  }

  Widget _buildAudioControls(BuildContext context) {
    return Padding(
      padding: LayoutConstants.midAllPadding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildMusicControl(context),
          _buildSoundControl(),
        ],
      ),
    );
  }

  Widget _buildMusicControl(BuildContext context) {
    return Column(
      children: [
        IconButton(
          icon: Icon(
            _isMusicPlaying ? Icons.music_note_outlined : Icons.music_off,
            color: _isMusicPlaying ? _activeButtonColor : _inactiveButtonColor,
            size: _iconSize,
          ),
          onPressed: () => _toggleMusic(context),
        ),
        LayoutConstants.midEmptyHeight,
        const Text(
          'Music',
          style: TextStyle(
            fontSize: 25,
            color: _textColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSoundControl() {
    return Column(
      children: [
        IconButton(
          icon: Icon(
            _isSoundEnabled
                ? Icons.volume_up_outlined
                : Icons.volume_off_outlined,
            color: _isSoundEnabled ? _activeButtonColor : _inactiveButtonColor,
            size: _iconSize,
          ),
          onPressed: _toggleSound,
        ),
        LayoutConstants.midEmptyHeight,
        const Text(
          'Sound',
          style: TextStyle(
            fontSize: 25,
            color: _textColor,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        ElevatedButton(
          style: ButtonStyle(
            backgroundColor: MaterialStateColor.resolveWith(
              (states) => _buttonColor,
            ),
          ),
          onPressed: () => _launchUrl(_privacyPolicyUrl),
          child: const Text(
            'Privacy Policy',
            style: TextStyle(
              color: _buttonTextColor,
              fontSize: 20,
            ),
          ),
        ),
        ElevatedButton(
          style: ButtonStyle(
            backgroundColor: MaterialStateColor.resolveWith(
              (states) => _buttonColor,
            ),
          ),
          onPressed: () => _launchUrl(_supportUrl),
          child: const Text(
            'Support',
            style: TextStyle(
              color: _buttonTextColor,
              fontSize: 20,
            ),
          ),
        ),
      ],
    );
  }

  void _toggleMusic(BuildContext context) {
    setState(() {
      _isMusicPlaying = !_isMusicPlaying;
      final audioPlayer = NavigationService.instance.context
          .read<GeneralProvider>()
          .audioPlayer;

      if (_isMusicPlaying) {
        audioPlayer
            .play(AssetSource(ProductConstants.instance.backgroundSound));
      } else {
        audioPlayer.pause();
      }
    });
  }

  void _toggleSound() {
    setState(() {
      _isSoundEnabled = !_isSoundEnabled;
    });
  }
}
