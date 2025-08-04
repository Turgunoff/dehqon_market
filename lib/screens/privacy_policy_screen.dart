// lib/screens/privacy_policy_screen.dart

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Maxfiylik Siyosati',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.arrow_back_ios,
              size: 18,
              color: Colors.black87,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.blue[50]!,
                    Colors.blue[100]!.withOpacity(0.3),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[600],
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.privacy_tip,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Maxfiylik Siyosati',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'So\'nggi yangilanish: 04-avgust, 2025-yil',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Content Cards
            _buildContentCard(
              title: '1. Kirish',
              icon: Icons.info_outline,
              content:
                  'Ushbu Maxfiylik siyosati "Musaffo Sut" mobil ilovasi ("Ilova") foydalanuvchilaridan olingan ma\'lumotlarni qanday yig\'ishimiz, ishlatishimiz va himoya qilishimizni tushuntiradi. Ilovadan foydalanish orqali siz ushbu siyosat shartlariga rozilik bildirasiz.',
            ),

            _buildContentCard(
              title: '2. Biz to\'playdigan ma\'lumotlar',
              icon: Icons.data_usage,
              content:
                  'Biz sizdan faqat buyurtmani amalga oshirish uchun zarur bo\'lgan minimal ma\'lumotlarni yig\'amiz. Bu ma\'lumotlar siz ilovada doimiy profil yaratmaganingiz uchun hech qanday akkauntga bog\'lanmaydi.',
              items: [
                'Ism va Familiya',
                'Telefon raqami',
                'Yetkazib berish manzili',
              ],
            ),

            _buildContentCard(
              title: '3. Ma\'lumotlardan qanday foydalanamiz',
              icon: Icons.manage_accounts,
              content:
                  'Siz taqdim etgan ma\'lumotlardan quyidagi maqsadlarda foydalaniladi:',
              items: [
                'Buyurtmalaringizni qayta ishlash va yetkazib berish.',
                'Buyurtma holati bo\'yicha siz bilan bog\'lanish (operatorlar tomonidan).',
                'Xizmat sifatini yaxshilash.',
              ],
              additionalContent:
                  'Biz sizning shaxsiy ma\'lumotlaringizni uchinchi shaxslarga sotmaymiz yoki ijaraga bermaymiz.',
            ),

            _buildContentCard(
              title: '4. Ma\'lumotlar xavfsizligi',
              icon: Icons.security,
              content:
                  'Biz sizning ma\'lumotlaringizni ruxsatsiz kirish, o\'zgartirish yoki yo\'q qilishdan himoya qilish uchun zarur texnik va tashkiliy choralarni ko\'ramiz. Barcha buyurtma ma\'lumotlari xavfsiz serverlarda saqlanadi.',
            ),

            _buildContentCard(
              title: '5. Siyosatga o\'zgartirishlar',
              icon: Icons.edit_note,
              content:
                  'Biz ushbu maxfiylik siyosatini vaqti-vaqti bilan yangilashimiz mumkin. Har qanday o\'zgarishlar ushbu sahifada e\'lon qilinadi.',
            ),

            _buildContentCard(
              title: '6. Biz bilan bog\'lanish',
              icon: Icons.contact_support,
              content:
                  'Ushbu maxfiylik siyosati bo\'yicha savollaringiz bo\'lsa, biz bilan bog\'laning:',
              items: [
                'Email: info@dehqonmarket.uz',
                'Telefon: +998 90 189 22 78',
              ],
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildContentCard({
    required String title,
    required IconData icon,
    required String content,
    List<String>? items,
    String? additionalContent,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 20, color: Colors.blue[700]),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Colors.grey[700],
            ),
            textAlign: TextAlign.justify,
          ),
          if (items != null) ...[
            const SizedBox(height: 12),
            ...items.map((item) => _buildListItem(item)).toList(),
          ],
          if (additionalContent != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Text(
                additionalContent,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.orange[800],
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildListItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6, right: 12),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.blue[600],
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
