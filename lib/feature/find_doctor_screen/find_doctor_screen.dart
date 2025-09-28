import 'package:doctor_hunt/core/app_assets/app_assets.dart';
import 'package:doctor_hunt/feature/find_doctor_screen/find_doctor_screen.dart';
import 'package:doctor_hunt/feature/find_doctor_screen/model/find_doctor_model.dart';
import 'package:doctor_hunt/feature/find_doctor_screen/select_time.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FindDoctorsScreen extends StatefulWidget {
  @override
  _FindDoctorsScreenState createState() => _FindDoctorsScreenState();
}

class _FindDoctorsScreenState extends State<FindDoctorsScreen> {
  final TextEditingController searchController = TextEditingController();
  List<Doctor> filteredDoctors = [];

  final List<Doctor> allDoctors = [
    Doctor(
      id: 1,
      name: "Dr. Shruti Kedia",
      specialty: "Tooths Dentist",
      experience: "7 Years experience",
      rating: 87,
      patientStories: 69,
      nextAvailable: "10:00 AM tomorrow",
      image: AppAssets.findDr1,
      isFavorite: true,
    ),
    Doctor(
      id: 2,
      name: "Dr. Watamaniuk",
      specialty: "Tooths Dentist",
      experience: "9 Years experience",
      rating: 74,
      patientStories: 78,
      nextAvailable: "12:00 AM tomorrow",
      image: AppAssets.findDr2,
      isFavorite: false,
    ),
    Doctor(
      id: 3,
      name: "Dr. Sarah Johnson",
      specialty: "Tooths Dentist",
      experience: "12 Years experience",
      rating: 92,
      patientStories: 156,
      nextAvailable: "02:00 PM tomorrow",
      image: AppAssets.findDr3,
      isFavorite: false,
    ),
    Doctor(
      id: 4,
      name: "Dr. Ahmed Hassan",
      specialty: "Tooths Dentist",
      experience: "8 Years experience",
      rating: 89,
      patientStories: 124,
      nextAvailable: "04:30 PM tomorrow",
      image: AppAssets.findDr4,
      isFavorite: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    searchController.text = "Dentist";
    filterDoctors("Dentist");
  }

  void filterDoctors(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredDoctors = allDoctors;
      } else {
        filteredDoctors =
            allDoctors
                .where(
                  (doctor) =>
                      doctor.name.toLowerCase().contains(query.toLowerCase()) ||
                      doctor.specialty.toLowerCase().contains(
                        query.toLowerCase(),
                      ),
                )
                .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8FFFE),
      appBar: AppBar(
        backgroundColor: Color(0xFFF8FFFE),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black, size: 20.sp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Find Doctors",
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: searchController,
              onChanged: filterDoctors,
              decoration: InputDecoration(
                hintText: "Dentist",
                hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16.sp),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.grey[400],
                  size: 24.sp,
                ),
                suffixIcon:
                    searchController.text.isNotEmpty
                        ? IconButton(
                          icon: Icon(
                            Icons.close,
                            color: Colors.grey[400],
                            size: 20.sp,
                          ),
                          onPressed: () {
                            searchController.clear();
                            filterDoctors("");
                          },
                        )
                        : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 16.h,
                ),
              ),
              style: TextStyle(fontSize: 16.sp, color: Colors.black),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              itemCount: filteredDoctors.length,
              itemBuilder: (context, index) {
                final doctor = filteredDoctors[index];
                return buildDoctorCard(doctor);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDoctorCard(Doctor doctor) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 80.w,
                height: 80.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  image: DecorationImage(
                    image: AssetImage(doctor.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(width: 16.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            doctor.name,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              doctor.isFavorite = !doctor.isFavorite;
                            });
                          },
                          child: Icon(
                            doctor.isFavorite
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color: doctor.isFavorite ? Colors.red : Colors.grey,
                            size: 24.sp,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 4.h),

                    Text(
                      doctor.specialty,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xFF0EBE7F),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 4.h),

                    Text(
                      doctor.experience,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.grey[600],
                      ),
                    ),

                    SizedBox(height: 12.h),

                    Row(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 8.w,
                              height: 8.h,
                              decoration: BoxDecoration(
                                color: Color(0xFF0EBE7F),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              "${doctor.rating}%",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: 20.w),

                        Row(
                          children: [
                            Container(
                              width: 8.w,
                              height: 8.h,
                              decoration: BoxDecoration(
                                color: Color(0xFF0EBE7F),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              "${doctor.patientStories} Patient Stories",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Next Available",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Color(0xFF0EBE7F),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      doctor.nextAvailable,
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingScreen(doctor: doctor),
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 12.h,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFF0EBE7F),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    "Book Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
