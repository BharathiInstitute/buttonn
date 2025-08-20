import 'package:flutter/material.dart';

// Entry point of the application
void main() {
  runApp(const MainApp());
}

// Main application widget
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        // Use a Stack to position widgets freely on the screen
        body: Stack(
          children: [
            // Centered "Hello World!" text
            Center(
              child: Text('Hello World!'),
            ),
            // Centered column with a filled button and a warning icon button
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FilledButton(
                    onPressed: () {
                      // Action for middle center button
                      print('Middle Center button pressed');
                    },
                    child: Text('Middle Center'),
                  ),
                  const SizedBox(height: 16),
                  IconButton(
                    icon: Icon(Icons.warning, color: Colors.orange, size: 36),
                    onPressed: () {
                      // Action for center warning button
                      print('Warning button pressed');
                    },
                    tooltip: 'Warning',
                  ),
                ],
              ),
            ),
            // Share button at the top right corner
            Positioned(
              top: 16,
              right: 16,
              child: IconButton(
                icon: Icon(Icons.share, color: Colors.green),
                onPressed: () {
                  // Action for top right share button
                  print('Share button pressed');
                },
                tooltip: 'Share',
              ),
            ),
            // Settings button at the center right
            Positioned(
              right: 16,
              top: 0,
              bottom: 0,
              child: Center(
                child: IconButton(
                  icon: Icon(Icons.settings, color: Colors.blue),
                  onPressed: () {
                    // Action for center right settings button
                    print('Settings (Center Right) button pressed');
                  },
                  tooltip: 'Settings (Center Right)',
                ),
              ),
            ),
            // Elevated button at the top left corner
            Positioned(
              top: 16,
              left: 16,
              child: ElevatedButton(
                onPressed: () {
                  // Action for top left button
                  print('Left Button pressed');
                },
                child: Text('Left Button'),
              ),
            ),
            // Warning button to the right of the Left Button
            Positioned(
              top: 16,
              left: 72, // Offset to the right of the Left Button
              child: IconButton(
                icon: Icon(Icons.warning, color: Colors.orange),
                onPressed: () {
                  // Action for top left warning button
                  print('Top Left Warning button pressed');
                },
                tooltip: 'Top Left Warning',
              ),
            ),
            // Elevated button at the top center
            Positioned(
              top: 16,
              left: 0,
              right: 0,
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Action for top center button
                    print('Top Center button pressed');
                  },
                  child: Text('Top Center'),
                ),
              ),
            ),
            // Favorite button at the bottom left
            Positioned(
              bottom: 16,
              left: 16,
              child: IconButton(
                icon: Icon(Icons.favorite, color: Colors.red),
                onPressed: () {
                  // Action for bottom left favorite button
                  print('Favorite button pressed');
                },
                tooltip: 'Favorite',
              ),
            ),
            // Settings button at the bottom right
            Positioned(
              bottom: 16,
              right: 16,
              child: IconButton(
                icon: Icon(Icons.settings, color: Colors.blue),
                onPressed: () {
                  // Action for bottom right settings button
                  print('Settings button pressed');
                },
                tooltip: 'Settings',
              ),
            ),
            // Star button at the bottom center
            Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Center(
                child: IconButton(
                  icon: Icon(Icons.star, color: Colors.amber),
                  onPressed: () {
                    // Action for bottom center star button
                    print('Star button pressed');
                  },
                  tooltip: 'Star',
                ),
              ),
            ),
            // Elevated button at the center left
            Positioned(
              left: 16,
              top: 0,
              bottom: 0,
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Action for center left button
                    print('Center Left button pressed');
                  },
                  child: Text('Center Left'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
