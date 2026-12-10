import 'package:against/quiz_screen.dart';
import 'package:flutter/material.dart';

class Deck {
  const Deck(this.id, this.title, this.category, this.icon, this.questions);
  final String id, title, category;
  final IconData icon;
  final List<Question> questions;
}

const decks = [
  Deck('dart', 'Dart & Flutter', 'Mobile', Icons.flutter_dash, [
    Question('Which widget animates a switch between two children?', ['AnimatedSwitcher', 'SafeArea', 'RichText', 'Opacity'], 0,
        'AnimatedSwitcher animates from the old child to the new one.'),
    Question('What does setState do?', ['Saves data to disk', 'Schedules a rebuild', 'Disposes the widget', 'Opens a route'], 1,
        'It marks the State as changed so build runs again.'),
    Question('Difference between final and const?', ['No difference', 'final is faster', 'const is fixed at compile time', 'const can change once'], 2,
        'final is set once at runtime. const must be known at compile time.'),
    Question('Where should you dispose a controller?', ['build', 'initState', 'main', 'dispose'], 3,
        'dispose runs when the State is removed for good, which prevents leaks.'),
    Question('What does a Future represent?', ['A value available later', 'A widget tree', 'A background color', 'A loop'], 0,
        'Use await or then to get its result.'),
    Question('Which widget fills the remaining space in a Row?', ['Center', 'Expanded', 'Align', 'Wrap'], 1,
        'Expanded takes the free space along the main axis.'),
    Question('What does the ? mean in String? name', ['Required', 'Private', 'Can be null', 'Constant'], 2,
        'Dart null safety only allows null in nullable types.'),
    Question('What does hot reload keep?', ['Nothing', 'Only assets', 'Only main', 'The app state'], 3,
        'It injects new code while keeping the current State objects.'),
    Question('Which is best for a long scrolling list?', ['ListView.builder', 'Column', 'Stack', 'Row'], 0,
        'builder creates items only as they are needed.'),
    Question('What does BuildContext give access to?', ['The database', 'The widget position in the tree', 'The CPU', 'The Git history'], 1,
        'It is used to look up Theme, Navigator and other ancestors.'),
  ]),
  Deck('algo', 'Algorithms', 'Computer Science', Icons.account_tree, [
    Question('Time complexity of binary search?', ['O(n)', 'O(log n)', 'O(n^2)', 'O(1)'], 1,
        'Each step halves the range of a sorted list.'),
    Question('Which structure is First In, First Out?', ['Stack', 'Tree', 'Queue', 'Graph'], 2,
        'A queue removes the oldest item first.'),
    Question('Which sort is O(n log n) even in the worst case?', ['Merge sort', 'Bubble sort', 'Quick sort', 'Insertion sort'], 0,
        'Quick sort can fall to O(n^2). Merge sort does not.'),
    Question('A function that calls itself uses?', ['Iteration', 'Hashing', 'Sorting', 'Recursion'], 3,
        'It needs a base case to stop.'),
    Question('Average lookup time in a hash table?', ['O(n)', 'O(1)', 'O(log n)', 'O(n log n)'], 1,
        'The hash points almost directly to the item.'),
    Question('Which structure is Last In, First Out?', ['Queue', 'Heap', 'Stack', 'Set'], 2,
        'The undo button works like a stack.'),
    Question('Shortest path in an unweighted graph?', ['DFS', 'Bubble sort', 'Binary search', 'BFS'], 3,
        'BFS explores level by level.'),
    Question('Which algorithm finds shortest paths with non-negative weights?', ['Dijkstra', 'Kruskal', 'Prim', 'Merge sort'], 0,
        'Dijkstra always expands the closest unvisited node.'),
    Question('Dynamic programming mainly avoids?', ['Using memory', 'Repeating subproblems', 'Using loops', 'Sorting data'], 1,
        'It stores results and reuses them.'),
    Question('In-order traversal of a binary search tree gives?', ['Random order', 'Reverse levels', 'Sorted values', 'Only leaves'], 2,
        'It visits left, node, then right.'),
  ]),
  Deck('tech', 'General Tech', 'Technology', Icons.memory, [
    Question('What does CPU stand for?', ['Central Processing Unit', 'Computer Power Unit', 'Core Program Utility', 'Central Print Unit'], 0,
        'The CPU executes program instructions.'),
    Question('Which memory is lost when power is off?', ['SSD', 'RAM', 'ROM', 'Flash drive'], 1,
        'RAM is volatile.'),
    Question('Which protocol secures web pages?', ['FTP', 'SMTP', 'HTTPS', 'DHCP'], 2,
        'HTTPS encrypts HTTP with TLS.'),
    Question('Git is mainly used for?', ['Design', 'Hosting', 'Databases', 'Version control'], 3,
        'It tracks changes and restores versions.'),
    Question('What does DNS do?', ['Translates names to IP addresses', 'Encrypts disks', 'Compiles code', 'Cools servers'], 0,
        'It is the address book of the internet.'),
    Question('How many bits are in a byte?', ['4', '8', '16', '32'], 1,
        '8 bits give 256 possible values.'),
    Question('HTTP status 404 means?', ['Server error', 'Success', 'Not found', 'Redirect'], 2,
        'The server could not find the requested resource.'),
    Question('Which one is a relational database?', ['Redis', 'HTML', 'JSON', 'PostgreSQL'], 3,
        'It stores data in related tables and uses SQL.'),
    Question('What does API stand for?', ['Application Programming Interface', 'Applied Program Internet', 'Auto Process Input', 'App Page Index'], 0,
        'It lets programs talk to each other.'),
    Question('Which is open source?', ['Windows', 'Linux', 'Photoshop', 'iOS'], 1,
        'Anyone can read and change the Linux kernel code.'),
  ]),
];
