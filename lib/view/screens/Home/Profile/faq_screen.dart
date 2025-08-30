import 'package:flutter/material.dart';

class FAQPage extends StatefulWidget {
  const FAQPage({Key? key}) : super(key: key);

  @override
  State<FAQPage> createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  static const Color blue = Color(0xff407CE2);
  static const Color lightBlue = Color(0xffE6EEFB);
  static const Color grey = Color(0xff7A7979);
  static const Color lightGrey = Color(0xffF5F5F5);
  static const Color white = Color(0xffFFFFFF);
  static const Color darkText = Color(0xff1A1A1A);

  List<int> expandedItems = [];

  final List<Map<String, String>> faqItems = [
    {
      'question': 'How do I book an appointment with a doctor?',
      'answer':
          'You can book an appointment by going to the "Top Doctors" section, selecting your preferred doctor, choosing an available time slot, and confirming your booking. You\'ll receive a confirmation notification once your appointment is scheduled.',
    },
    {
      'question': 'Can I cancel or reschedule my appointment?',
      'answer':
          'Yes, you can cancel or reschedule your appointment up to 2 hours before the scheduled time. Go to "My Appointments" in your profile, select the appointment you want to modify, and choose your preferred action.',
    },
    {
      'question': 'How do I order medicines from the pharmacy?',
      'answer':
          'Navigate to the Pharmacy section, search for your required medicines, add them to cart, and proceed to checkout. You can upload your prescription if required. We offer both home delivery and pickup options.',
    },
    {
      'question': 'Is my health data secure and private?',
      'answer':
          'Absolutely. We use bank-level encryption to protect all your health information. Your data is stored securely and is only accessible by your authorized healthcare providers. We never share your personal health information with third parties.',
    },
    {
      'question': 'What payment methods do you accept?',
      'answer':
          'We accept all major credit cards, debit cards, UPI payments, digital wallets, and net banking. You can also save your preferred payment method for faster checkout in future transactions.',
    },
    {
      'question': 'How can I access my medical reports?',
      'answer':
          'All your medical reports are available in the "Reports" section of your profile. You can view, download, and share your reports with your healthcare providers. Reports are organized by date and type for easy access.',
    },
    {
      'question': 'Do you offer emergency consultation services?',
      'answer':
          'Yes, we provide 24/7 emergency consultation services. Look for the "Emergency" button on the home screen or call our emergency helpline. Our qualified doctors are available round the clock for urgent medical consultations.',
    },
    {
      'question': 'How do I update my profile information?',
      'answer':
          'Go to your Profile section, tap on "Edit Profile", update your information including personal details, emergency contacts, and medical history. Don\'t forget to save your changes before exiting.',
    },
    {
      'question': 'Can I get medicine delivered to my home?',
      'answer':
          'Yes, we offer home delivery for all medicines in your cart. Standard delivery takes 2-4 hours within city limits. Express delivery (1-2 hours) is also available for urgent requirements with additional charges.',
    },
    {
      'question': 'How do I contact customer support?',
      'answer':
          'You can reach our customer support team through the in-app chat feature, email us at support@healthcare.com, or call our helpline. Our support team is available 24/7 to assist you with any queries or issues.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: darkText, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'FAQs',
          style: TextStyle(
            color: darkText,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: lightBlue,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: blue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.help_outline, color: white, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Frequently Asked Questions',
                              style: TextStyle(
                                color: darkText,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Find answers to common questions',
                              style: TextStyle(color: grey, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search FAQs...',
                  hintStyle: TextStyle(color: grey),
                  prefixIcon: Icon(Icons.search, color: grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                _buildCategoryChip('All', true),
                const SizedBox(width: 8),
                _buildCategoryChip('Appointments', false),
                const SizedBox(width: 8),
                _buildCategoryChip('Pharmacy', false),
              ],
            ),

            const SizedBox(height: 20), 

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: faqItems.length,
              itemBuilder: (context, index) {
                final isExpanded = expandedItems.contains(index);

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      title: Text(
                        faqItems[index]['question']!,
                        style: TextStyle(
                          color: darkText,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: isExpanded ? blue : lightBlue,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Icon(
                          isExpanded ? Icons.remove : Icons.add,
                          color: isExpanded ? white : blue,
                          size: 16,
                        ),
                      ),
                      onExpansionChanged: (expanded) {
                        setState(() {
                          if (expanded) {
                            expandedItems.add(index);
                          } else {
                            expandedItems.remove(index);
                          }
                        });
                      },
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            faqItems[index]['answer']!,
                            style: TextStyle(
                              color: grey,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.support_agent, color: blue, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    'Still need help?',
                    style: TextStyle(
                      color: darkText,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Our support team is here to help you 24/7',
                    style: TextStyle(color: grey, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue,
                      foregroundColor: white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      'Contact Support',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? blue : white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? blue : grey.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? white : grey,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
