import 'package:fabioo/model/dependencies_model/dependencies_types_model.dart';
import 'package:fabioo/theme/color.dart';
import 'package:fabioo/utility/constants.dart';
import 'package:fabioo/widgets/addnew_appbar.dart';
import 'package:flutter/material.dart';
import 'package:fabioo/component/popupmenu/addnewpopup.dart';

class AddNew extends StatefulWidget {
  final Function callback;
  final String title;

  const AddNew({required this.title, required this.callback, super.key});

  @override
  State<AddNew> createState() => _AddNewState();
}

class _AddNewState extends State<AddNew> {
  String enteredText = '';

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AddnewAppBar(
        title: widget.title,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.shortestSide < 600
                    ? 1 * screenWidth
                    : 1 * screenWidth,
                height: MediaQuery.of(context).size.shortestSide < 600
                    ? 0.001 * screenHeight
                    : 0.05 * screenHeight,
                color: AppColors.line,
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 35,
                  top: 15,
                ),
                child: Wrap(
                  alignment: WrapAlignment.start,
                  spacing: 10,
                  runSpacing: 15,
                  children: [
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return MyPopupContent(
                              onAdd: (text) {
                                setState(() {
                                  enteredText = text;
                                });
                              },
                            );
                          },
                        );
                      },
                      child: Container(
                        width: 100,
                        height: 80,
                        color: Colors.black,
                        child: Center(
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: const BoxDecoration(
                              color: Colors.blue, // Change color as needed
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                    ),
                    for(int i=0 ; i< DependenciesTypes().dependencyTypes.length; i++)
                      Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                DependenciesTypes().dependencyTypes[i][DependenciesTypes().dependencyTypes[i].keys.first] =
                                    DependenciesTypes().dependencyTypes[i][DependenciesTypes().dependencyTypes[i].keys.first]! + 1;
                                List depens = Constants.myLocalDB.get('dependencies');
                                depens.add( {'name' :'${DependenciesTypes().dependencyTypes[i].keys.first} ${DependenciesTypes().dependencyTypes[i].values.first}'});
                                Constants.myLocalDB.put('dependencies', depens);

                                Constants.myLocalDB.put('DependenciesTypes', DependenciesTypes().dependencyTypes);

                                widget.callback();
                              });
                            },
                            child: Container(
                              width: 100,
                              height: 80,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                              ),
                              child: Center(
                                  child: Text(DependenciesTypes().dependencyTypes[i].keys.first)
                              ),
                            ),
                          ),
                          if(DependenciesTypes().dependencyTypes[i].values.first > 0)
                            Positioned(
                              top: 0,
                              left: 0,
                              child: Container(
                                height: 25,
                                width: 30,
                                decoration: const BoxDecoration(
                                  color: Color.fromRGBO(35, 35, 35, 0.15),
                                  border: Border(
                                    top: BorderSide(color: Colors.grey),
                                    left: BorderSide(color: Colors.grey)
                                  ),
                                ),
                                child: Center(
                                  child: Text(DependenciesTypes().dependencyTypes[i].values.first.toString())
                                ),
                              ),
                            ),
                          // Positioned(
                          //   top: 0,
                          //   right: 0,
                          //   child: GestureDetector(
                          //     onTap: () {
                          //       DependenciesTypes().dependencyTypes.removeAt(i);
                          //       setState(() {});
                          //     },
                          //     child: Container(
                          //       height: 25,
                          //       width: 30,
                          //       decoration: BoxDecoration(
                          //         color: Colors.red.withOpacity(0.1),
                          //         border: const Border(
                          //             top: BorderSide(color: Colors.grey),
                          //             right: BorderSide(color: Colors.grey)
                          //         ),
                          //       ),
                          //       child: const Center(
                          //         child: Icon(
                          //           Icons.delete,
                          //           size: 18,
                          //           color: Colors.red,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      )

                  ],
                ),

              ),
              const SizedBox(height: 15)
            ],
          ),
        ),
      ),
    );
  }
}
