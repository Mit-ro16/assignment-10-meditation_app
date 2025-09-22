import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Widget categoryCard({
    required String title,
    required String subtitle,
    required String time,
    required Color color,
    required Image image,
  }) {
    return Container(
      height: 200,
      width: 174,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(height: 60, width: 60, child: image),
            ],
          ),

          Text(
            subtitle,
            style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70),
          ),
          const Spacer(),

          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                time,
                style: GoogleFonts.poppins(fontSize: 12, color: Colors.white70),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: const Size(60, 30),
                ),
                onPressed: () {},
                child: Text(
                  "START",
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }