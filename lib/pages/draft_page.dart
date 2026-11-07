import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';

import 'package:kittymail/side_bar.dart';
import 'package:kittymail/profile_picture.dart';

final QuillController controller = QuillController.basic();

class DraftPage extends StatelessWidget {
  const DraftPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Hero(
            tag: 'side_bar',
            child: SideBar(active_id: 4),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                spacing: 16,
                children: [
                  Row(
                    children: [
                      Hero(
                        tag: 'title',
                        child: Text(
                          'Kittymail',
                          style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary)
                        )
                      ),

                      Spacer(),

                      Hero(
                        tag: 'profile_picture', 
                        child: ProfilePicture(size: 62)
                      )
                    ]
                  ),

                  Expanded(
                    flex: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        border: BoxBorder.all(
                          width: 1,
                          color: Theme.of(context).colorScheme.primary
                        ),
                        borderRadius: BorderRadius.circular(20)
                      ),

                      child: Column(
                        children: [
                          LayoutBuilder(
                            builder: (context, constraints) {
                              return Container(
                                width: constraints.maxWidth,
                                decoration: BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      width: 1,
                                      color: Theme.of(context).colorScheme.primary
                                    )
                                  ),
                                  borderRadius: BorderRadius.circular(20)
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: QuillSimpleToolbar(
                                  controller: controller,
                                  config: QuillSimpleToolbarConfig(
                                    color: Colors.transparent,
                                    multiRowsDisplay: false,
                                    toolbarSize: 58,
                                    buttonOptions: QuillSimpleToolbarButtonOptions(
                                      base: QuillToolbarBaseButtonOptions(
                                        iconSize: 15,
                                        iconButtonFactor: 1.2,
                                        iconTheme: QuillIconTheme(
                                        iconButtonUnselectedData: IconButtonData(
                                          color: Theme.of(context).colorScheme.tertiary,
                                        ),
                                      ),
                                      )
                                    )
                                  ),
                                )
                              );
                            } 
                          ),

                          Expanded(
                            flex: 1,
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                spacing: 10,
                                children: [
                                  CustomTextField(title: 'Topic'),

                                  CustomTextField(title: 'DW'),

                                  CustomTextField(title: 'UDW'),

                                  Expanded(
                                    flex: 1,
                                    child: QuillEditor.basic(
                                      controller: controller,
                                      config: const QuillEditorConfig(
                                        enableInteractiveSelection: true
                                      ),  
                                    )
                                  )
                                ],
                              )
                            ),
                          )
                        ],
                      ),
                    )
                  )
                ],
              ) 
            )
          )
        ],
      )
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String title;
  const CustomTextField({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1)
        ),
        labelText: '$title:'
      ),
    );
  }
}