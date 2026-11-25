import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:kittymail/widgets/date_time_picker.dart';

import 'package:kittymail/widgets/profile_picture.dart';
import 'package:kittymail/widgets/send_button.dart';

final QuillController bodyController = QuillController.basic();
final TextEditingController subjectController = TextEditingController();
final TextEditingController recipientController = TextEditingController();
final TextEditingController dateTimeController = TextEditingController();

class DraftPage extends StatefulWidget {
  final String? initialTopic;
  final Document? initialContent;

  const DraftPage({
    super.key,
    this.initialTopic,
    this.initialContent,
  });

  @override
  State<DraftPage> createState() => _DraftPageState();
}

class _DraftPageState extends State<DraftPage> {
  late QuillController bodyController;
  late TextEditingController subjectController;
  late TextEditingController recipientController;

  @override
  void initState() {
    super.initState();

    subjectController = TextEditingController(
      text: widget.initialTopic ?? '',
    );

    recipientController = TextEditingController();

    bodyController = QuillController(
      document: widget.initialContent ?? Document()..insert(0, ''),
      selection: const TextSelection.collapsed(offset: 0),
    );
  }

  @override
  void dispose() {
    subjectController.dispose();
    recipientController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        spacing: 16,
        children: [
          Row(
            children: [
              Hero(
                tag: 'title',
                child: Text(
                  'Kittymail',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary)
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
                          controller: bodyController,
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
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        spacing: 10,
                        children: [
                          CustomTextField(title: 'Topic', controller: subjectController),

                          CustomTextField(title: 'To', controller: recipientController),

                          DateTimeField(
                            label: 'Send at',
                            onChanged: (dt) => print(dt),
                            controller: dateTimeController,
                          ),

                          Expanded(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: ScrollConfiguration(
                                    behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
                                    child: QuillEditor.basic(
                                      controller: bodyController,
                                      config: const QuillEditorConfig(
                                        expands: true,
                                        enableInteractiveSelection: true,
                                        scrollable: true
                                      ),  
                                    )
                                  )
                                ),
                                
                                SendButton(
                                  subjectController: subjectController,
                                  recipientController: recipientController,
                                  bodyController: bodyController,
                                  dateTimeController: dateTimeController
                                )  
                              ]
                            )
                          )

                        ],
                      )
                    ),
                  ),
                ],
              ),
            )
          )
        ],
      )
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  const CustomTextField({super.key, required this.title, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1)
          ),
          labelText: '$title:'
        ),
      )
    );
  }
}
