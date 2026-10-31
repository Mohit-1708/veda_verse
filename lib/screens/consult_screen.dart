import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/ayur_ui.dart';

class ConsultScreen extends StatefulWidget {
  const ConsultScreen({super.key});

  @override
  State<ConsultScreen> createState() => _ConsultScreenState();
}

class _ConsultScreenState extends State<ConsultScreen> {
  String? _selectedService;
  String? _selectedType;
  String? _selectedDate;
  String? _selectedTime;
  bool _agreePolicy = false;

  final List<Map<String, dynamic>> _experts = [
    {
      "name": "Dr. Priya Sharma",
      "role": "Ayurvedic Physician",
      "rating": 4.9,
      "reviews": 210,
    },
    {
      "name": "Yogi Raj",
      "role": "Yoga & Meditation Expert",
      "rating": 4.7,
      "reviews": 155,
    },
    {
      "name": "Dr. Alok Singh",
      "role": "Holistic Nutritionist",
      "rating": 4.8,
      "reviews": 180,
    },
  ];

  final List<String> _services = [
    "Ayurveda Consultation",
    "Yoga & Pranayama Session",
    "Diet & Lifestyle Coaching",
    "Mental Wellness Support",
  ];

  final List<String> _consultationTypes = [
    "Video Call (30 min)",
    "Video Call (60 min)",
    "In-Person (Clinic visit)",
    "Chat Consultation",
  ];

  final List<String> _availableDates = [
    "Mon, Oct 21",
    "Tue, Oct 22",
    "Wed, Oct 23",
    "Thu, Oct 24",
    "Fri, Oct 25"
  ];

  final Map<String, List<String>> _timeSlots = {
    "Wed, Oct 23": ["09:00 AM", "10:30 AM", "02:00 PM", "04:30 PM"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Center(
                child: Column(
                  children: [
                    Text(
                      "Book a Consultation",
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(color: AppColors.primaryDark),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Guidance from trusted Vaidyas and yoga teachers",
                      style:
                          TextStyle(color: AppColors.textMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    const OrnamentDivider(width: 100),
                  ],
                ),
              ),
              const SizedBox(height: 26),

              // 🌿 Meet Our Experts
              const SectionHeader(
                title: "Meet Our Experts",
                subtitle: "Find the right holistic practitioner for you.",
                icon: Icons.people_outline,
              ),
              const SizedBox(height: 14),

              SizedBox(
                height: 250,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _experts.length,
                  itemBuilder: (context, index) {
                    final doc = _experts[index];
                    return Container(
                      width: 175,
                      margin: const EdgeInsets.only(right: 14, bottom: 6),
                      child: AyurCard(
                        onTap: () {},
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(3),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    AppColors.saffron,
                                    AppColors.terracotta
                                  ],
                                ),
                              ),
                              child: const CircleAvatar(
                                radius: 32,
                                backgroundColor: AppColors.primaryLight,
                                child: Icon(Icons.person,
                                    size: 36, color: AppColors.primary),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              doc["name"],
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            Text(
                              doc["role"],
                              style: const TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.star,
                                    color: AppColors.saffron, size: 16),
                                const SizedBox(width: 4),
                                Text(
                                  "${doc["rating"]} (${doc["reviews"]})",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 4),
                                visualDensity: VisualDensity.compact,
                              ),
                              onPressed: () {},
                              child: const Text(
                                "View Profile",
                                style: TextStyle(fontSize: 12),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text("View All Experts"),
                ),
              ),

              const SizedBox(height: 20),

              // 🌸 Select Service
              const SectionHeader(
                title: "Select Your Service",
                subtitle: "What kind of consultation do you need?",
                icon: Icons.medical_services_outlined,
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _services.map((service) {
                  final selected = _selectedService == service;
                  return ChoiceChip(
                    label: Text(service),
                    selected: selected,
                    onSelected: (val) =>
                        setState(() => _selectedService = service),
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: "Consultation Type",
                  prefixIcon:
                      Icon(Icons.videocam_outlined, color: AppColors.saffron),
                ),
                items: _consultationTypes
                    .map((type) =>
                        DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (v) => setState(() => _selectedType = v),
              ),

              const SizedBox(height: 28),

              // 🗓 Choose Slot
              const SectionHeader(
                title: "Choose Your Slot",
                subtitle: "When would you like to meet?",
                icon: Icons.calendar_month_outlined,
              ),
              const SizedBox(height: 14),

              SizedBox(
                height: 64,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _availableDates.length,
                  itemBuilder: (context, index) {
                    final date = _availableDates[index];
                    final selected = _selectedDate == date;
                    final parts = date.split(", ");
                    return GestureDetector(
                      onTap: () => setState(() => _selectedDate = date),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 74,
                        margin: const EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color:
                              selected ? AppColors.primary : AppColors.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color:
                                selected ? AppColors.primary : AppColors.sand,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              parts.first,
                              style: TextStyle(
                                fontSize: 12,
                                color: selected
                                    ? AppColors.saffronLight
                                    : AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              parts.last,
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : AppColors.primaryDark,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),
              if (_selectedDate != null)
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _timeSlots["Wed, Oct 23"]!.map((time) {
                    final selected = _selectedTime == time;
                    return ChoiceChip(
                      label: Text(time),
                      selected: selected,
                      avatar: Icon(Icons.access_time,
                          size: 16,
                          color: selected ? Colors.white : AppColors.saffron),
                      showCheckmark: false,
                      onSelected: (val) => setState(() => _selectedTime = time),
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppColors.text,
                      ),
                    );
                  }).toList(),
                ),

              const SizedBox(height: 8),
              const Text(
                "All times are in your local timezone.",
                style: TextStyle(color: AppColors.textMuted, fontSize: 12),
              ),

              const SizedBox(height: 28),

              // 🧘 Summary
              const SectionHeader(
                title: "Summary & Payment",
                subtitle: "Your appointment details.",
                icon: Icons.receipt_long_outlined,
              ),
              const SizedBox(height: 14),
              AyurCard(
                child: Column(
                  children: [
                    _summaryTile("Doctor", "Dr. Priya Sharma"),
                    _summaryTile(
                        "Service", "Ayurveda Consultation (Video Call, 30 min)"),
                    _summaryTile("Date & Time", "Wed, Oct 25, 2:00 PM"),
                    const Divider(height: 20),
                    _summaryTile("Price", "₹49.00", highlight: true),
                  ],
                ),
              ),

              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: _agreePolicy,
                    onChanged: (val) => setState(() => _agreePolicy = val!),
                  ),
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        text: "I agree to the ",
                        style: TextStyle(color: AppColors.text),
                        children: [
                          TextSpan(
                            text: "cancellation policy.",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.saffron,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    elevation: 4,
                  ),
                  onPressed: _agreePolicy ? () {} : null,
                  icon: const Icon(Icons.calendar_today),
                  label: const Text(
                    "Confirm Booking",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryTile(String label, String value, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, color: AppColors.textMuted)),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                color: highlight ? AppColors.terracotta : AppColors.text,
                fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
                fontSize: highlight ? 17 : 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
