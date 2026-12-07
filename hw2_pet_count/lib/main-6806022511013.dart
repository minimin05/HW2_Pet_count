import 'package:flutter/material.dart';

void main() {
  runApp(const PetCountApp());
}

class PetCountApp extends StatelessWidget {
  const PetCountApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pet Count',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 255, 0, 21)),
        useMaterial3: true,
      ),
      home: const PetCounterPage(),
    );
  }
}

class PetCounterPage extends StatefulWidget {
  const PetCounterPage({super.key});

  @override
  State<PetCounterPage> createState() => _PetCounterPageState();
}

class _PetCounterPageState extends State<PetCounterPage> {
  String selectedPet = 'dog';

  int dogCount = 0;
  int catCount = 0;

  final String dogImageUrl =
      'https://images.unsplash.com/photo-1543466835-00a7907e9de1?auto=format&fit=crop&w=500&q=80';
  final String catImageUrl =
      'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=500&q=80';

  void _incrementPet() {
    setState(() {
      if (selectedPet == 'dog') {
        dogCount++;
      } else {
        catCount++;
      }
    });
  }

  void _decrementPet() {
    setState(() {
      if (selectedPet == 'dog' && dogCount > 0) {
        dogCount--;
      } else if (selectedPet == 'cat' && catCount > 0) {
        catCount--;
      }
    });
  }

  void _resetAll() {
    setState(() {
      dogCount = 0;
      catCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    int totalPets = dogCount + catCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('App นับสัตว์เลี้ยง'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              'กำลังเลือก: ${selectedPet == 'dog' ? 'สุนัข (Dog)' : 'แมว (Cat)'}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),


            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                selectedPet == 'dog' ? dogImageUrl : catImageUrl,
                width: 240,
                height: 240,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 240,
                  height: 240,
                  color: Colors.grey[300],
                  child: const Icon(Icons.pets, size: 80, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 24),


            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Text('สุนัข', style: TextStyle(fontSize: 18)),
                            Text(
                              '$dogCount',
                              style: const TextStyle(
                                  fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const Text('แมว', style: TextStyle(fontSize: 18)),
                            Text(
                              '$catCount',
                              style: const TextStyle(
                                  fontSize: 28, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text(
                      'จำนวนรวมทั้งหมด: $totalPets ตัว',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton.extended(
                  heroTag: 'btnDog',
                  onPressed: () {
                    setState(() {
                      selectedPet = 'dog';
                    });
                  },
                  backgroundColor:
                      selectedPet == 'dog' ? Colors.teal : Colors.grey[300],
                  foregroundColor:
                      selectedPet == 'dog' ? Colors.white : Colors.black87,
                  icon: const Icon(Icons.pets),
                  label: const Text('สุนัข'),
                ),
                const SizedBox(width: 20),
                FloatingActionButton.extended(
                  heroTag: 'btnCat',
                  onPressed: () {
                    setState(() {
                      selectedPet = 'cat';
                    });
                  },
                  backgroundColor:
                      selectedPet == 'cat' ? Colors.teal : Colors.grey[300],
                  foregroundColor:
                      selectedPet == 'cat' ? Colors.white : Colors.black87,
                  icon: const Icon(Icons.cruelty_free),
                  label: const Text('แมว'),
                ),
              ],
            ),
          ],
        ),
      ),


      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            FloatingActionButton(
              heroTag: 'btnDecrement',
              onPressed: _decrementPet,
              tooltip: 'ลดจำนวน',
              backgroundColor: const Color.fromARGB(255, 146, 1, 105),
              foregroundColor: Colors.white,
              child: const Icon(Icons.remove),
            ),

            FloatingActionButton(
              heroTag: 'btnReset',
              onPressed: _resetAll,
              tooltip: 'รีเซ็ตทั้งหมด',
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              child: const Icon(Icons.refresh),
            ),

            FloatingActionButton(
              heroTag: 'btnIncrement',
              onPressed: _incrementPet,
              tooltip: 'เพิ่มจำนวน',
              backgroundColor: const Color.fromARGB(255, 76, 78, 175),
              foregroundColor: Colors.white,
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}