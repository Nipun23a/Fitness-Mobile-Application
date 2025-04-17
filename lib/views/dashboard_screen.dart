import 'package:firebase_auth/firebase_auth.dart';
import 'package:fitness_buddy_mobile/core/helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constant.dart';
import '../core/routes.dart';

class DashboardScreen extends StatefulWidget{
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with SingleTickerProviderStateMixin{
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late String _userName;
  late String _userGender;
  late double _userWeight;
  late double _userHeight;
  late int _userAge;
  late String _userProfileImage;




  int _currentIndex = 0;

  final List<Map<String,dynamic>> _featureCards = [
    {
      'title': 'Personalized Workouts',
      'description': 'Custom workouts based on your goals',
      'icon': Icons.fitness_center,
      'color': AppColors.primaryPurple,
      'route': Routes.workouts, // You'll need to define these routes
    },
    {
      'title': 'AI Coach',
      'description': 'Get instant fitness guidance',
      'icon': Icons.chat_bubble_outline,
      'color': AppColors.accentPink,
      'route': Routes.chatbot,
    },
    {
      'title': 'Progress Tracker',
      'description': 'See your fitness journey stats',
      'icon': Icons.bar_chart,
      'color': AppColors.primaryBlue,
      'route': Routes.progress,
    },
    {
      'title': 'BMI Calculator',
      'description': 'Monitor your health metrics',
      'icon': Icons.health_and_safety_outlined,
      'color': AppColors.accentTeal,
      'route': Routes.bmiCalculator,
    },
    {
      'title': 'Fitness Resources',
      'description': 'Tutorials and music playlists',
      'icon': Icons.video_library_outlined,
      'color': AppColors.primaryPurple,
      'route': Routes.resources,
    }
  ];

  @override
  void initState(){
    super.initState();
    _animationController = AnimationController(vsync: this,duration: const Duration(milliseconds: 800));

    _fadeAnimation = Tween<double>(begin: 0.0,end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn)
    );

    _animationController.forward();
    _loadUserData();
  }
  @override
  void dispose(){
    _animationController.dispose();
    super.dispose();
  }

  // Need to fetch data from the shared presences
  Future<void> _loadUserData() async {
    try{
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        _userName = prefs.getString('fullName') ?? 'Fitness Buddy';
        _userGender = prefs.getString('gender') ?? '';
        _userHeight = prefs.getDouble('height') ?? 170.44;
        _userWeight = prefs.getDouble('weight') ?? 70.55;
        _userAge = prefs.getInt('age') ?? 22;
      });
    }catch (error){
      print('Error loading user data from Shared Prefer : $error');
    }
  }
  // Sign out function
  Future<void> _signOut() async{
    try{
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      await FirebaseAuth.instance.signOut();
      Navigator.pushReplacementNamed(context, Routes.login);
      Helper.showSnackBar(context, "Signed out successfully");
    }catch(error){
      Helper.showSnackBar(context, "Sign out failed: ${error.toString()}");
    }
  }

  Widget build (BuildContext context){
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0XFF121212),
                  Color(0XFF1E1E2E),
                ],
              ),
            ),
          ),

          // Background Shapes
          Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                      colors: AppColors.purpleGradient,
                      begin : Alignment.topLeft,
                      end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryPurple.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              ),
          ),
          Positioned(
            bottom: -120,
            left: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                    colors: AppColors.accentGradient,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accentPink.withOpacity(0.3),
                    blurRadius: 30,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),
          ),
          // Dashboard Content
          SafeArea(
              child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    children: [
                      _buildAppBar(),
                      Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildWelcomeSection(),
                                const SizedBox(height: 24),
                                _buildTodayWorkoutCard(),
                                const SizedBox(height: 24),
                                _buildSectionTitle("Features"),
                                const SizedBox(height: 16),
                                _buildFeatureCards(),
                                const SizedBox(height: 24),
                                _buildSectionTitle('Quick Stats'),
                                const SizedBox(height: 16),
                                _buildStatsRow(),
                                const SizedBox(height: 50),
                              ],
                            ),
                          )
                      )
                    ],

                  ),
              )
          )
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "FITNESS BUDDY",
            style: GoogleFonts.josefinSans(
              color: AppColors.textPrimary,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary),
                onPressed: () {
                  // Handle notifications
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Welcome back,",
          style: GoogleFonts.montserrat(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        Text(
          _userName,
          style: GoogleFonts.josefinSans(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Let's crush your fitness goals today!",
          style: GoogleFonts.montserrat(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTodayWorkoutCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: AppColors.purpleGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "TODAY'S WORKOUT",
                    style: GoogleFonts.montserrat(
                      color: Colors.white.withOpacity(0.8),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Upper Body Focus",
                    style: GoogleFonts.josefinSans(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.fitness_center,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildWorkoutStat("25", "minutes"),
              _buildWorkoutStat("8", "exercises"),
              _buildWorkoutStat("320", "calories"),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TextButton(
              onPressed: () {
                // Navigate to workout details
                //Navigator.pushNamed(context, Routes.workoutDetails);
              },
              child: Text(
                "START WORKOUT",
                style: GoogleFonts.montserrat(
                  color: AppColors.primaryPurple,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutStat(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.montserrat(
            color: Colors.white.withOpacity(0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.josefinSans(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.bold,
        fontSize: 20,
      ),
    );
  }

  Widget _buildFeatureCards() {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _featureCards.length,
        itemBuilder: (context, index) {
          return _buildFeatureCard(
            title: _featureCards[index]['title'],
            description: _featureCards[index]['description'],
            icon: _featureCards[index]['icon'],
            color: _featureCards[index]['color'],
            onTap: () {
              Navigator.pushNamed(context, _featureCards[index]['route']);
            },
          );
        },
      ),
    );
  }

  Widget _buildFeatureCard({
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: GoogleFonts.josefinSans(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: GoogleFonts.montserrat(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: "Week Streak",
            value: "4",
            icon: Icons.local_fire_department,
            color: AppColors.accentPink,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            title: "Calories Burned",
            value: "2,540",
            icon: Icons.whatshot,
            color: AppColors.primaryBlue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            title: "Workouts",
            value: "12",
            icon: Icons.fitness_center,
            color: AppColors.accentTeal,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                title,
                style: GoogleFonts.montserrat(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.josefinSans(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          // Handle navigation or page switching
          switch (index) {
            case 0:
            // Already on home
              break;
            case 1:
              Navigator.pushNamed(context, Routes.workouts);
              break;
            case 2:
              Navigator.pushNamed(context, Routes.chatbot);
              break;
            case 3:
              Navigator.pushNamed(context, Routes.progress);
              break;
            case 4:
            // Show profile options
              _showProfileOptionsBottomSheet(context);
              break;
          }
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryPurple,
        unselectedItemColor: AppColors.textSecondary,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: GoogleFonts.montserrat(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: GoogleFonts.montserrat(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center_outlined),
            activeIcon: Icon(Icons.fitness_center),
            label: 'Workouts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Coach',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            activeIcon: Icon(Icons.bar_chart),
            label: 'Progress',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _showProfileOptionsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.person, color: AppColors.primaryPurple),
                title: Text(
                  'My Profile',
                  style: GoogleFonts.montserrat(color: AppColors.textPrimary),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, Routes.profile);
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined, color: AppColors.textSecondary),
                title: Text(
                  'Settings',
                  style: GoogleFonts.montserrat(color: AppColors.textPrimary),
                ),
                onTap: () {
                  Navigator.pop(context);
                  //Navigator.pushNamed(context, Routes.settings);
                },
              ),
              ListTile(
                leading: const Icon(Icons.health_and_safety_outlined, color: AppColors.accentTeal),
                title: Text(
                  'BMI Calculator',
                  style: GoogleFonts.montserrat(color: AppColors.textPrimary),
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, Routes.bmiCalculator);
                },
              ),
              ListTile(
                leading: const Icon(Icons.help_outline, color: AppColors.textSecondary),
                title: Text(
                  'Help & Support',
                  style: GoogleFonts.montserrat(color: AppColors.textPrimary),
                ),
                onTap: () {
                  Navigator.pop(context);
                  //Navigator.pushNamed(context, Routes.help);
                },
              ),
              const Divider(color: AppColors.darkCard),
              ListTile(
                leading: const Icon(Icons.logout, color: AppColors.accentPink),
                title: Text(
                  'Sign Out',
                  style: GoogleFonts.montserrat(color: AppColors.accentPink),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _signOut();
                },
              ),
            ],
          ),
        );
      },
    );
  }

}