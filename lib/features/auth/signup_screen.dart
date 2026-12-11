import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:withus_app/core/theme/withus_theme.dart';
import 'package:withus_app/features/auth/auth_provider.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nicknameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _nicknameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await ref.read(authProvider.notifier).signup(
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text,
          nickname: _nicknameCtrl.text.trim(),
        );
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('회원가입이 완료되었습니다!')),
      );
      context.go('/companion');
    } else {
      final err = ref.read(authProvider).error ?? '회원가입에 실패했습니다.';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.canPop() ? context.pop() : context.go('/login'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  '함께 떠날 준비,\n지금 시작해요',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: WithusColors.ink,
                    height: 1.25,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 24),
                const Text('닉네임', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _nicknameCtrl,
                  decoration: const InputDecoration(
                    hintText: '여행에서 사용할 닉네임',
                    prefixIcon: Icon(LucideIcons.user, size: 18),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().length < 2) ? '닉네임을 2자 이상 입력해주세요.' : null,
                ),
                const SizedBox(height: 16),
                const Text('이메일', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'traveler@withus.kr',
                    prefixIcon: Icon(LucideIcons.mail, size: 18),
                  ),
                  validator: (v) =>
                      (v == null || !v.contains('@')) ? '올바른 이메일을 입력해주세요.' : null,
                ),
                const SizedBox(height: 16),
                const Text('비밀번호', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _passwordCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(
                    hintText: '8자 이상 비밀번호',
                    prefixIcon: Icon(LucideIcons.lock, size: 18),
                  ),
                  validator: (v) =>
                      (v == null || v.length < 8) ? '비밀번호를 8자 이상 입력해주세요.' : null,
                ),
                const SizedBox(height: 28),
                SunsetButton(
                  label: auth.isLoading ? '가입 중...' : '가입하고 시작하기',
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  onPressed: auth.isLoading ? null : _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
