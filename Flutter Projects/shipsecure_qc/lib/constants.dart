import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';


String baseUrl = "http://192.168.1.143:8000";

String pythonUrl = "http://208.115.124.12:8001";

String getRandomMessage(List<String> messages) {
  final random = Random();
  return messages[random.nextInt(messages.length)];
}

final List<String> punchInMessages = [
  "Today you will do a great job!",
  "Believe in yourself, success is yours!",
  "Hard work always pays off!",
  "Your efforts today will shape your future!",
  "Keep pushing forward, you are doing great!",
  "Every day is a new opportunity!",
  "Stay positive, stay productive!",
  "Good things are coming your way!",
  "Your dedication will be rewarded!",
  "Make today amazing!",
  "Your journey to success starts today!",
  "Your energy and dedication will bring great results!",
  "You are capable of achieving great things!",
  "Success is the sum of small efforts repeated daily!",
  "Stay focused and keep striving for greatness!",
  "Your hard work will inspire others!",
  "Believe in your dreams and work hard for them!",
  "Small progress is still progress!",
  "You are stronger than you think!",
  "Your work makes a difference every day!",
  "Today is a step closer to your goals!",
  "Focus on progress, not perfection!",
  "Your mindset determines your success!",
  "Rise and shine, make today count!",
  "You are capable of more than you know!",
  "Success starts with self-discipline!",
  "Your potential is limitless!",
  "Every effort counts towards your success!",
  "Great things take time, keep going!",
  "You are in charge of your own success!",
  "Each day is a fresh start!",
  "The best way to predict your future is to create it!",
  "Your enthusiasm will drive your success!",
  "Stay motivated, stay strong!",
  "Hard work beats talent when talent doesn’t work hard!",
  "Your best days are ahead!",
  "You are unstoppable today!",
  "Keep your eyes on the prize!",
  "Opportunities multiply as you grab them!",
  "Every moment is a chance to grow!",
  "A positive attitude brings positive results!",
  "Your determination will lead you to success!",
  "Today is your day to shine!",
  "Dream big, work hard, stay focused!",
  "Consistency is the key to success!",
  "You are making a difference!",
  "Stay disciplined, stay dedicated!",
  "Challenges make you stronger!",
  "Your hard work will open new doors!",
  "Keep pushing, success is near!",
  "Dare to be different, dare to be great!",
  "Your potential is waiting to be unlocked!",
  "Never underestimate your ability!",
  "Do your best and let success follow!",
  "Your future self will thank you for today’s efforts!",
  "You are on the right track!",
  "Stay confident, stay focused!",
  "Your work ethic defines your success!",
  "Success is built one day at a time!",
  "What you do today shapes your tomorrow!",
  "A new day, a new beginning!",
  "Strive for progress, not perfection!",
  "You are closer to your dreams than you think!",
  "The harder you work, the luckier you get!",
  "Your dreams are worth the effort!",
  "Success is a journey, enjoy it!",
  "Stay strong, stay positive!",
  "You have everything it takes to succeed!",
  "Never stop learning, never stop growing!",
  "Your work matters, your efforts count!",
  "Wake up with determination, go to bed with satisfaction!",
  "Your perseverance will pay off!",
  "Step out of your comfort zone and shine!",
  "Be proud of how far you’ve come!",
  "A small step today leads to a big success tomorrow!",
  "You are more powerful than you think!",
  "Focus on solutions, not problems!",
  "Work hard in silence, let success make the noise!",
  "Your journey is unique, embrace it!",
  "Keep growing, keep achieving!",
  "Believe in your skills and abilities!",
  "Your dreams deserve your efforts!",
  "Stay hungry, stay driven!",
  "You are shaping your own destiny!",
  "Put in the work, reap the rewards!",
  "Every great achievement starts with a decision to try!",
  "Your hustle will pay off!",
  "Stay motivated, keep thriving!",
  "Nothing is impossible with determination!",
  "Be bold, be brave, be brilliant!",
  "Success is just a step away!",
  "Your attitude determines your altitude!",
  "Show up, work hard, make it happen!",
  "Focus on your strengths, improve your weaknesses!",
  "You have what it takes to succeed!",
  "Make today better than yesterday!",
  "Each challenge is an opportunity to grow!",
  "Great things happen to those who never give up!",
  "Stay inspired, stay unstoppable!",
  "Your work is valuable and appreciated!",
  "Success is a mindset, own it!",
  "Be productive, be proud!",
  "Your efforts today will build your success tomorrow!"
];

final List<String> punchOutMessages = [
  "Great job today! Now it's time to rest and recharge. See you tomorrow!",
  "Another productive day in the books! Have a relaxing evening!",
  "You gave it your best today! Enjoy your time off and come back stronger!",
  "Your dedication makes a difference! Have a wonderful rest of your day!",
  "Success isn't just about work—take time to rest and enjoy life too!",
  "You made today count! Now go and enjoy the well-earned break!",
  "Today's efforts bring tomorrow’s success. See you fresh and energized!",
  "Signing off from work but not from success. Keep shining!",
  "Your hard work inspires! Wishing you a peaceful and joyful time ahead!",
  "Clocking out, but your impact stays! Have a fantastic rest of your day!"
];

Color? secondaryClr = Colors.purple;
Color? primaryClr = Colors.blue.shade50;
Color? primaryClrDark = Colors.blue.shade200;

toastMessage({String message = ""}) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.CENTER,
      timeInSecForIosWeb: 1,
      fontSize: 16.0);
}
