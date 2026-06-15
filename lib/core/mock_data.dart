class MockData {
  // Profile
  static const String userName = 'Arjun Sharma';
  static const String userHandle = '@arjun_rides';
  static const String userAvatar =
      'https://i.pravatar.cc/150?img=11';
  static const int userLevel = 12;
  static const String userLevelName = 'Road Warrior';
  static const double userExpProgress = 0.65;
  static const String userTier = 'Gold';

  // Stats
  static const double totalDistance = 4820.5;
  static const int totalRides = 143;
  static const double thisMonthDistance = 342.8;
  static const int thisMonthRides = 11;
  static const double avgSpeed = 67.4;
  static const int totalElevation = 18640;

  // Challenges
  static const List<Map<String, dynamic>> challenges = [
    {
      'title': 'Weekend Warrior',
      'emoji': '🚴',
      'description': 'Ride 200km this weekend',
      'current': 130.0,
      'target': 200.0,
      'timeLeft': '2 days left',
      'unit': 'km',
    },
    {
      'title': 'Early Bird',
      'emoji': '☀️',
      'description': 'Complete 5 rides before 8 AM',
      'current': 3.0,
      'target': 5.0,
      'timeLeft': 'This week',
      'unit': 'rides',
    },
    {
      'title': 'Mountain Climber',
      'emoji': '⛰️',
      'description': 'Climb 1000m elevation this month',
      'current': 740.0,
      'target': 1000.0,
      'timeLeft': '12 days left',
      'unit': 'm',
    },
  ];

  // Recent Rides
  static const List<Map<String, dynamic>> recentRides = [
    {
      'name': 'Lonavala Weekend Ride',
      'date': 'Sun, 11 May 2026',
      'distance': '87.4 km',
      'duration': '2h 34m',
      'avgSpeed': '34.2 km/h',
      'image': 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      'elevation': '820 m',
    },
    {
      'name': 'Pune City Loop',
      'date': 'Fri, 9 May 2026',
      'distance': '42.1 km',
      'duration': '1h 18m',
      'avgSpeed': '32.6 km/h',
      'image': 'https://images.unsplash.com/photo-1568702846914-96b305d2aaeb?w=400',
      'elevation': '210 m',
    },
    {
      'name': 'Sahyadri Trail Blast',
      'date': 'Sun, 4 May 2026',
      'distance': '124.6 km',
      'duration': '3h 42m',
      'avgSpeed': '33.7 km/h',
      'image': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
      'elevation': '1240 m',
    },
  ];

  // Groups
  static const List<Map<String, dynamic>> groups = [
    {
      'name': 'Pune Riders Club',
      'members': 47,
      'nextRide': 'Sat, 17 May 2026',
      'image': 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300',
      'description': 'Weekend warriors from Pune exploring the Sahyadris',
      'distance': '320 km total',
    },
    {
      'name': 'Mumbai Highway Gang',
      'members': 23,
      'nextRide': 'Sun, 18 May 2026',
      'image': 'https://images.unsplash.com/photo-1568702846914-96b305d2aaeb?w=300',
      'description': 'Fast rides on empty highways at dawn',
      'distance': '890 km total',
    },
    {
      'name': 'Ghat Riders',
      'members': 15,
      'nextRide': 'Sat, 24 May 2026',
      'image': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=300',
      'description': 'Mountain pass specialists — all ghats, all weather',
      'distance': '1240 km total',
    },
    {
      'name': 'Deccan Explorers',
      'members': 31,
      'nextRide': 'Sun, 25 May 2026',
      'image': 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=300',
      'description': 'Long distance tourers across the Deccan plateau',
      'distance': '2100 km total',
    },
  ];

  // Split Trips
  static List<Map<String, dynamic>> splitTrips = [
    {
      'id': '1',
      'name': 'Goa Road Trip',
      'total': 14850.0,
      'members': ['Arjun', 'Priya', 'Rohan', 'Sneha'],
      'expenses': <Map<String, dynamic>>[
        {
          'id': 'e1',
          'title': 'Hotel Stay - Night 1',
          'amount': 4800.0,
          'paidBy': 'Arjun',
          'date': '2026-05-10',
          'category': 'stay',
          'participants': ['Arjun', 'Priya', 'Rohan', 'Sneha'],
        },
        {
          'id': 'e2',
          'title': 'Fuel - Pune to Goa',
          'amount': 3200.0,
          'paidBy': 'Rohan',
          'date': '2026-05-10',
          'category': 'fuel',
          'participants': ['Arjun', 'Priya', 'Rohan', 'Sneha'],
        },
        {
          'id': 'e3',
          'title': 'Lunch at Mapusa',
          'amount': 1650.0,
          'paidBy': 'Priya',
          'date': '2026-05-10',
          'category': 'food',
          'participants': ['Arjun', 'Priya', 'Rohan', 'Sneha'],
        },
        {
          'id': 'e4',
          'title': 'Toll Charges',
          'amount': 840.0,
          'paidBy': 'Sneha',
          'date': '2026-05-11',
          'category': 'toll',
          'participants': ['Arjun', 'Priya', 'Rohan', 'Sneha'],
        },
        {
          'id': 'e5',
          'title': 'Beach Shack Dinner',
          'amount': 2200.0,
          'paidBy': 'Arjun',
          'date': '2026-05-11',
          'category': 'food',
          'participants': ['Arjun', 'Priya', 'Rohan', 'Sneha'],
        },
        {
          'id': 'e6',
          'title': 'Fuel - Return',
          'amount': 2160.0,
          'paidBy': 'Rohan',
          'date': '2026-05-12',
          'category': 'fuel',
          'participants': ['Arjun', 'Priya', 'Rohan', 'Sneha'],
        },
      ],
    },
    {
      'id': '2',
      'name': 'Lonavala Weekend',
      'total': 5640.0,
      'members': ['Arjun', 'Karan', 'Meera'],
      'expenses': <Map<String, dynamic>>[
        {
          'id': 'e7',
          'title': 'Resort Stay',
          'amount': 3600.0,
          'paidBy': 'Karan',
          'date': '2026-05-03',
          'category': 'stay',
          'participants': ['Arjun', 'Karan', 'Meera'],
        },
        {
          'id': 'e8',
          'title': 'Fuel',
          'amount': 1200.0,
          'paidBy': 'Arjun',
          'date': '2026-05-03',
          'category': 'fuel',
          'participants': ['Arjun', 'Karan', 'Meera'],
        },
        {
          'id': 'e9',
          'title': 'Dinner',
          'amount': 840.0,
          'paidBy': 'Meera',
          'date': '2026-05-03',
          'category': 'food',
          'participants': ['Arjun', 'Karan', 'Meera'],
        },
      ],
    },
  ];

  // Social posts
  static const List<Map<String, dynamic>> posts = [
    {
      'user': 'Priya Nair',
      'handle': '@priya_rides',
      'avatar': 'https://i.pravatar.cc/150?img=5',
      'time': '2h ago',
      'text': 'Epic sunrise ride on the Expressway this morning! 🌅 Nothing beats that early morning wind. Hit 140 kmph for the first time!',
      'image': 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      'likes': 47,
      'comments': 8,
    },
    {
      'user': 'Rohan Verma',
      'handle': '@rohan_moto',
      'avatar': 'https://i.pravatar.cc/150?img=8',
      'time': '5h ago',
      'text': 'Just completed the Pune to Kolhapur solo run. 240km in under 4 hours. The RE Interceptor absolutely killed it on the ghats 🏍️⚡',
      'image': 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
      'likes': 89,
      'comments': 14,
    },
    {
      'user': 'Sneha Patil',
      'handle': '@sneha_explorer',
      'avatar': 'https://i.pravatar.cc/150?img=9',
      'time': '1d ago',
      'text': 'Weekend ghat ride with the crew 🚴‍♀️ Tamhini Ghat never disappoints. Green, misty, and absolutely beautiful.',
      'image': 'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=400',
      'likes': 124,
      'comments': 22,
    },
  ];

  // Achievements
  static const List<Map<String, dynamic>> achievements = [
    {
      'title': 'First 100km',
      'description': 'Completed your first 100km ride',
      'emoji': '🏅',
      'earned': true,
      'date': 'Jan 2026',
    },
    {
      'title': 'Night Rider',
      'description': 'Completed a ride after midnight',
      'emoji': '🌙',
      'earned': true,
      'date': 'Feb 2026',
    },
    {
      'title': 'Ghat Master',
      'description': 'Climbed 5000m total elevation',
      'emoji': '⛰️',
      'earned': true,
      'date': 'Mar 2026',
    },
    {
      'title': 'Speed Demon',
      'description': 'Reached 150 kmph top speed',
      'emoji': '💨',
      'earned': true,
      'date': 'Apr 2026',
    },
    {
      'title': '1000km Club',
      'description': 'Ride 1000km in a single month',
      'emoji': '🏆',
      'earned': false,
      'date': null,
    },
    {
      'title': 'Iron Rider',
      'description': 'Complete 30 consecutive days of riding',
      'emoji': '⚙️',
      'earned': false,
      'date': null,
    },
  ];

  // Saved Routes
  static const List<Map<String, dynamic>> savedRoutes = [
    {
      'name': 'Tamhini Ghat Loop',
      'distance': '94 km',
      'duration': '2h 45m',
      'difficulty': 'Hard',
      'rating': 4.8,
    },
    {
      'name': 'Pune Expressway Run',
      'distance': '148 km',
      'duration': '1h 30m',
      'difficulty': 'Easy',
      'rating': 4.5,
    },
    {
      'name': 'Sinhagad Valley Trail',
      'distance': '62 km',
      'duration': '2h 10m',
      'difficulty': 'Medium',
      'rating': 4.7,
    },
  ];
}
