import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:kittymail/side_bar.dart';
import 'package:kittymail/profile_picture.dart';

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
                          Container(
                            height: 70,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 1,
                                  color: Theme.of(context).colorScheme.primary
                                )
                              ),
                              borderRadius: BorderRadius.circular(20)
                            ),
                            child: Row(
                              children: [
                                
                              ],
                            ),
                          ),

                          Expanded(
                            flex: 1,
                            child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Column(
                                spacing: 10,
                                children: [
                                  TextField(
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1)
                                      ),
                                      labelText: 'Topic:'
                                    ),
                                  ),

                                  TextField(
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1)
                                      ),
                                      labelText: 'DW:'
                                    ),
                                  ),

                                  TextField(
                                    decoration: InputDecoration(
                                      enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1)
                                      ),
                                      labelText: 'UDW:'
                                    ),
                                  ),

                                  Expanded(
                                    flex: 1,
                                    child: TextField(
                                      maxLines: null,
                                      minLines: null,
                                      expands: true,

                                      decoration: InputDecoration(
                                        border: UnderlineInputBorder(borderSide: BorderSide.none)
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