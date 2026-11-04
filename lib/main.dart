import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 252, 252, 252),
        body: Row(
          children: [
            SideBar(),

            Expanded(
              flex: 1,
              child: Container(
                height: MediaQuery.of(context).size.height,
                width: 1338,
                padding: EdgeInsets.all(24),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          'Kittymail',
                          style: TextStyle(
                            fontSize: 64,
                            color: Color.fromARGB(255, 114, 50, 114),
                          )
                        ),

                        Spacer(),

                        Container(
                          height: 62,
                          width: 62,
                          decoration: BoxDecoration(
                            color: Color.fromARGB(255, 192, 112, 208),
                            borderRadius: BorderRadius.circular(50)
                          ),
                        )
                      ]
                    ),

                    MailList()
                  ]
                )
              )
            )

          ],
        )
      ),
    );
  }
}

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Container(
        width: 102,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 224, 196, 230),
        ),
        child: Column(
          spacing: 20,
          children: [
            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 192, 112, 208),
              ),
              child: Icon(
                Icons.inbox_outlined,
                color: Color.fromARGB(255, 255, 255, 255)
              )
            ),

            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Icon(
                Icons.send_outlined,
                color: Color.fromARGB(255, 114, 50, 114)
              )
            ),

            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Icon(
                Icons.warning_outlined,
                color: Color.fromARGB(255, 114, 50, 114)
              )
            ),

            Container(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Icon(
                Icons.file_copy_outlined,
                color: Color.fromARGB(255, 114, 50, 114)
              )
            ),

            Spacer(),

            Container(
              height: 62,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Color.fromARGB(255, 255, 255, 255),
              ),
              child: Center(
                child: Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color.fromARGB(255, 192, 112, 208),
                  ),
                  child: Icon(
                    Icons.add,
                    color: Color.fromARGB(255, 255, 255, 255)
                  )
                )
              )
            )
          ],
        ),
      ),
    );
  }
}

class ProfilePicture extends StatelessWidget {
  const ProfilePicture({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 192, 112, 208),
        borderRadius: BorderRadius.circular(22)
      ),
    );
  }
}

class Mail extends StatelessWidget {
  final Map mailPreview;

  const Mail(this.mailPreview, {super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: constraints.maxWidth,
          height: 76,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: Color.fromARGB(255, 230, 189, 230),
              width: 1
            ),

            borderRadius: BorderRadius.circular(16)
          ),

          child: Row(
            spacing: 12,
            children: [
              ProfilePicture(),

              Column(
                children: [
                  Text(
                    mailPreview['sender'],
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight(600),
                      fontSize: 16,
                      color: Color.fromARGB(255, 114, 50, 114)
                    ),
                  ),

                  Text(
                    mailPreview['title'],
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight(600),
                      fontSize: 13,
                      color: Color.fromARGB(255, 114, 50, 114)
                    ),
                  ),
                ],
              ),
            
              Spacer(),

              Text(
                'Date',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight(400),
                  fontSize: 13,
                  color: Color.fromARGB(255, 100, 93, 102)
                )
              )
            ],
          ),
        );
      },
    );
  }
}

class MailList extends StatelessWidget {
  MailList({super.key});

  final List<Map> mailPreviewList = [
    {
      'mail_id': 1,
      'sender': 'Example Sender 1',
      'title': 'Example Title 1'
    },
    {
      'mail_id': 2,
      'sender': 'Example Sender 2',
      'title': 'Example Title 2'
    },
    {
      'mail_id': 3,
      'sender': 'Example Sender 3',
      'title': 'Example Title 3'
    },
    {
      'mail_id': 5,
      'sender': 'Example Sender 5',
      'title': 'Example Title 5'
    }
  ];

  List<Widget> createMailPreviews(List<Map> mailPreviewList) {
    List<Widget> mailPreviews = [];

    for(var i = 0; i < mailPreviewList.length; i++) {
      mailPreviews.add(Mail(mailPreviewList[i]));
    }

    return mailPreviews;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: BoxBorder.all(
            color: Color.fromARGB(255, 230, 189, 230),
            width: 1
          )
        ),
        child: Column(
          spacing: 12,
          children: [
            Row(
              children: [
                Text(
                  'Odebrano',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight(600),
                    fontSize: 20,
                    color: Color.fromARGB(255, 114, 50, 114)
                  ),
                ),

                Spacer(),

                Text(
                  'xxx nieprzeczytane',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight(400),
                    fontSize: 14,
                    color: Color.fromARGB(255, 100, 93, 102)
                  ),
                ),
              ],

            ),

            Column(
              spacing: 12,
              children: createMailPreviews(mailPreviewList),
            )
          ]
        )
      )
    );
  }
}
