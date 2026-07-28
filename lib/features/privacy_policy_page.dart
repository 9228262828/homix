import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  static const String effectiveDate = 'July 2026';
  static const String supportEmail = 'hammedspace4@gmail.com';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 36),
        children: const [
          _IntroCard(),
          SizedBox(height: 18),
          _PolicySection(
            number: '1',
            title: 'Overview',
            body:
                'Homix is an offline home inventory application. It helps you organize rooms, household items, purchase details, warranty dates, model numbers, values, quantities and personal notes. This policy explains how information is handled when you use the app.',
          ),
          _PolicySection(
            number: '2',
            title: 'Information you enter',
            body:
                'You may voluntarily enter information about your belongings, including item names, room names, categories, prices, quantities, purchase dates, warranty dates, model numbers and notes. This information is created by you and is used only to provide the app’s inventory features.',
          ),
          _PolicySection(
            number: '3',
            title: 'Local storage',
            body:
                'Homix stores app data locally on your device using local application storage. The app does not require an account and does not send your inventory to a Homix server. Your information remains under your control on the device where the app is installed.',
          ),
          _PolicySection(
            number: '4',
            title: 'No account or cloud database',
            body:
                'Homix does not provide user registration, login, online profiles or cloud synchronization in this version. We do not operate a remote database containing your home inventory.',
          ),
          _PolicySection(
            number: '5',
            title: 'Internet access',
            body:
                'The core inventory features are designed to work without an internet connection. The app does not need the internet to create, view, edit, search or delete rooms and items.',
          ),
          _PolicySection(
            number: '6',
            title: 'Personal information',
            body:
                'Homix does not ask for your name, physical address, telephone number, precise location, contacts, account credentials or government identifiers. Please avoid entering sensitive personal information in item names or notes unless you are comfortable storing it on your device.',
          ),
          _PolicySection(
            number: '7',
            title: 'Analytics, advertising and tracking',
            body:
                'This version of Homix does not include advertising SDKs, behavioral tracking, third-party analytics or cross-app tracking. We do not create advertising profiles based on your activity.',
          ),
          _PolicySection(
            number: '8',
            title: 'Permissions',
            body:
                'The current version does not require access to contacts, location, microphone or phone calls. Future features, such as attaching item photos or scanning barcodes, may require optional camera or media permissions. Any such permission will be requested only when the related feature is used.',
          ),
          _PolicySection(
            number: '9',
            title: 'Data sharing',
            body:
                'We do not sell, rent or share your inventory data with advertisers, data brokers or other companies. Because the app stores information locally and does not upload it to our servers, we generally cannot view or retrieve your inventory.',
          ),
          _PolicySection(
            number: '10',
            title: 'Data retention and deletion',
            body:
                'Your data remains on your device until you delete individual records, use the “Delete all local data” option, clear the app’s storage through your device settings, or uninstall the app. Uninstalling the app may permanently remove locally stored data unless your operating system independently restores application data.',
          ),
          _PolicySection(
            number: '11',
            title: 'Backups and device services',
            body:
                'Your device manufacturer or operating system may offer system-level backup or restore features. These services are controlled by their own terms and privacy policies. Homix does not control whether your device includes app data in a system backup.',
          ),
          _PolicySection(
            number: '12',
            title: 'Security',
            body:
                'We use the protections provided by the mobile operating system and application sandbox. However, no storage method is completely risk-free. Protect your device with a strong passcode, keep the operating system updated and avoid sharing an unlocked device with untrusted people.',
          ),
          _PolicySection(
            number: '13',
            title: 'Children’s privacy',
            body:
                'Homix is a general utility application and is not specifically directed to children. The app does not knowingly collect children’s personal information through an online service.',
          ),
          _PolicySection(
            number: '14',
            title: 'International users',
            body:
                'Because Homix is designed to store inventory data locally rather than transmit it to our servers, your records ordinarily remain on your device regardless of where you use the app.',
          ),
          _PolicySection(
            number: '15',
            title: 'Changes to this policy',
            body:
                'We may update this Privacy Policy when app features or legal requirements change. The revised policy will show a new effective date. Continued use of the app after an update means the revised policy applies to future use.',
          ),
          _PolicySection(
            number: '16',
            title: 'Contact',
            body:
                'For privacy questions, feedback or support, contact: hammedspace4@gmail.com',
          ),
          SizedBox(height: 8),
          Text(
            'Effective date: July 2026',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _IntroCard extends StatelessWidget {
  const _IntroCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              Icons.shield_outlined,
              size: 46,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              'Your inventory stays yours',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Homix is designed as an offline app. Your rooms and items are stored locally on your device.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _PolicySection extends StatelessWidget {
  const _PolicySection({
    required this.number,
    required this.title,
    required this.body,
  });

  final String number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            child: Text(number, style: const TextStyle(fontSize: 12)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 6),
                Text(body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
