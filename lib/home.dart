import 'package:flutter/material.dart';

String? name;
String? email;
String? branch;
String? college;
String? phone;
String? tenth;
String? twleveth;
String? ugValue;
String? pgValue;
String? location;
String? internship;
String? internshipTime;
String? payment;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeState();
  }
}

class _HomeState extends State<Home> {
  String initalText =
      'Use the side Menu Drawer to fill the form for the Internship';
  String finalText =
      "Thank you for filling the form, We'll get back to you soon.";
  String? submittedText;

  @override
  void initState() {
    submittedText = initalText;
    super.initState();
  }

  void _navigateToFormPage() async {
    final result = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (ctx) => const Forms(selectedItem: ''),
        ));

    if (result != null && result is String) {
      setState(() {
        submittedText = finalText;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'Software Development',
        'icon': Icons.laptop_chromebook_rounded
      },
      {'title': 'Full Stack Developer', 'icon': Icons.settings_applications},
      {'title': 'Mean Stack Developer', 'icon': Icons.web},
      {'title': 'Web Development', 'icon': Icons.devices},
      {'title': 'App Development', 'icon': Icons.apps_rounded},
      {'title': 'Data Science', 'icon': Icons.equalizer},
      {'title': 'IOT', 'icon': Icons.wifi},
      {'title': 'Cyber Security', 'icon': Icons.security_rounded},
      {'title': 'HR', 'icon': Icons.person},
      {'title': 'Content Writer', 'icon': Icons.description_rounded},
      {'title': 'Process Associate', 'icon': Icons.business_center_rounded},
      {'title': 'Digital Marketing', 'icon': Icons.campaign_rounded},
      {'title': 'UI/UX Design', 'icon': Icons.palette_rounded},
      {'title': 'Business Development', 'icon': Icons.business_center_rounded},
      {'title': 'Marketing', 'icon': Icons.group_rounded},
      {'title': 'Telecaller', 'icon': Icons.call},
      {'title': 'Email Marketing', 'icon': Icons.email_outlined},
      {'title': 'SMS Marketing', 'icon': Icons.message_rounded},
      {'title': 'Photographer / Videographer', 'icon': Icons.videocam_rounded},
      {'title': 'Film Maker', 'icon': Icons.movie_creation_rounded},
      {'title': 'Digital Content Creator', 'icon': Icons.camera_alt_outlined},
      {'title': 'Social Media Promotor', 'icon': Icons.share},
    ];

    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      appBar: AppBar(
        title: const Text(
          'Exposys',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      drawer: Drawer(
        backgroundColor: Colors.blue,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  'Select the Domain you are interested in',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
            ...menuItems.map((item) {
              return ListTile(
                leading: Icon(item['icon']),
                title: Text(
                  item['title'],
                  style: const TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _navigateToFormPage();
                },
              );
            }),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Text(submittedText!),
        ),
      ),
    );
  }
}

class Forms extends StatefulWidget {
  const Forms({super.key, required this.selectedItem});

  final String selectedItem;
  @override
  State<Forms> createState() => _FormStateState();
}

class _FormStateState extends State<Forms> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _branchController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _collegeController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _tenthController = TextEditingController();
  final TextEditingController _twelvethController = TextEditingController();
  final TextEditingController _loactionController = TextEditingController();
  final TextEditingController _paymentController = TextEditingController();

  final _formData = GlobalKey<FormState>();

  String? _selectedOption;
  String? _selectedUg;

  final List<String> ugOptions = [
    'BE/Btech',
    'BSC Computers',
    'BCA',
    'BBA',
    'Others',
  ];

  String? _selectedPg;
  final List<String> pgOptions = [
    'ME/M.Tech/MCA',
    'MBA IT',
    'MBA',
    'MS',
    'MS(Computers)',
    'None',
  ];

  String? _selectedTime;
  final List<String> timeOptions = [
    '1W',
    '2W',
    '3W',
    '4W',
    '5W',
    '6W',
  ];

  String? _internship;
  final List<String> internshipOptions = [
    'Software Development',
    'Full Stack Developer',
    'Mean Stack Developer',
    'Web Development',
    'App Development',
    'Data Science',
    'IOT',
    'Cyber Security',
    'HR',
    'Content Writer',
    'Process Associate',
    'Digital Marketing',
    'UI/UX Design',
    'Business Development',
    'Marketing',
    'Telecaller',
    'Email Marketing',
    'SMS Marketing',
    'Photographer / Videographer',
    'Film Maker',
    'Digital Content Creator',
    'Social Media Promotor',
  ];

  @override
  void initState() {
    super.initState();
    _setDropdownOptions();
  }

  void _setDropdownOptions() {
    switch (widget.selectedItem) {
      default:
    }
  }

  void _submitForm() {
    final _isValid = _formData.currentState!.validate();
    if (!_isValid) {
      return;
    }
    
    _formData.currentState!.save();

    name = _nameController.text;
    branch = _branchController.text;
    email = _emailController.text;
    college = _collegeController.text;
    phone = _phoneController.text;
    tenth = _tenthController.text;
    twleveth = _twelvethController.text;
    ugValue = _selectedUg;
    pgValue = _selectedPg;
    location = _loactionController.text;
    internship = _selectedOption;
    internshipTime = _selectedTime;
    payment = _paymentController.text;

    Navigator.pop(context, _nameController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: const Text(
          'Please fill the Form',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          color: Colors.lightBlueAccent,
          margin: const EdgeInsets.only(bottom: 3),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Form(
                key: _formData,
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Name :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _nameController,
                              keyboardType: TextInputType.name,
                              style: const TextStyle(
                                  fontSize: 16, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'Branch :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _branchController,
                              keyboardType: TextInputType.text,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter branch';
                                }
                                return null;
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'Email :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your email';
                                }
                                return null;
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'College :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _collegeController,
                              keyboardType: TextInputType.text,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your college';
                                }
                                return null;
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'Phone :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your mobile number';
                                }
                                return null;
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          '10th Percentage :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _tenthController,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your 10th Percentage';
                                }
                                return null;
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          '12th Percentage :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _twelvethController,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your 12th Percentage';
                                }
                                return null;
                              },
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'UG :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        DropdownButton<String>(
                          hint: const Text(
                            'select the option',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _selectedUg,
                          dropdownColor: Colors.lightBlueAccent,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedUg = newValue;
                            });
                          },
                          items: ugOptions.map((String item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'PG :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        DropdownButton<String>(
                          hint: const Text(
                            'select the option',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _selectedPg,
                          dropdownColor: Colors.lightBlueAccent,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedPg = newValue;
                            });
                          },
                          items: pgOptions.map((String item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'Location :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _loactionController,
                              keyboardType: TextInputType.text,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your loaction';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'Internship :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        DropdownButton<String>(
                          hint: const Text(
                            'select the option',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _internship,
                          dropdownColor: Colors.lightBlueAccent,
                          onChanged: (newValue) {
                            setState(() {
                              _internship = newValue;
                            });
                          },
                          items: internshipOptions.map((String item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'Internship Loking for(months) :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        DropdownButton<String>(
                          hint: const Text(
                            'select',
                            style: TextStyle(color: Colors.white),
                          ),
                          value: _selectedTime,
                          dropdownColor: Colors.lightBlueAccent,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedTime = newValue;
                            });
                          },
                          items: timeOptions.map((String item) {
                            return DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const Text(
                          'Payment ID :',
                          style: TextStyle(fontSize: 20, color: Colors.white),
                        ),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _paymentController,
                              keyboardType: TextInputType.text,
                              style: const TextStyle(
                                  fontSize: 18, color: Colors.white),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Payment ID';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: _submitForm,
                      child: const Text('Submit'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
