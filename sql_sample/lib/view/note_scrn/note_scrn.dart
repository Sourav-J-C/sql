import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:sql_sample/controller/notescrn_controller.dart';
import 'package:sql_sample/view/addnote_scrn/addnote_scrn.dart';
import 'package:sql_sample/view/notedetails_scrn/notedetails_scrn.dart';

class NoteScrn extends StatefulWidget {
  const NoteScrn({super.key});

  @override
  _NoteScreenState createState() => _NoteScreenState();
}

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        await NotescrnController.getAllNotes();
        setState(() {});
      },
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.black,
          elevation: 10,
          onPressed: () async {
            await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => AddnoteScrn(),
                ));

            log("added a note " as num);
            setState(() {});
          },
          foregroundColor: Colors.white,
          child: Icon(
            Icons.add,
            size: 45,
          ),
        ),
        endDrawer: Drawer(),
        appBar: AppBar(
          leading: Center(child: CircleAvatar()),
          title: Text(
            "Shihab",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          backgroundColor: Colors.transparent,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Text(
                "My Notes",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
            ),
            // Center(
            //   child: TabBar(
            //     tabAlignment: TabAlignment.center,
            //     unselectedLabelColor: Colors.white,
            //     labelColor: Colors.black,
            //     isScrollable: true,
            //     indicatorPadding: EdgeInsets.zero,
            //     labelPadding: EdgeInsets.symmetric(horizontal: 10),
            //     padding: EdgeInsets.zero,
            //     labelStyle:
            //         TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            //     indicator: BoxDecoration(
            //         borderRadius: BorderRadius.circular(100),
            //         color: Colors.white),
            //     indicatorSize: TabBarIndicatorSize.label,
            //     dividerHeight: 0,
            //     tabs: [
            //       Container(
            //           padding: EdgeInsets.symmetric(horizontal: 10),
            //           decoration: BoxDecoration(
            //             border: Border.all(color: Colors.white),
            //             borderRadius: BorderRadius.circular(100),
            //           ),
            //           child: Tab(text: "cat 1", height: 30)),
            //       Container(
            //           padding: EdgeInsets.symmetric(horizontal: 10),
            //           decoration: BoxDecoration(
            //             border: Border.all(color: Colors.white),
            //             borderRadius: BorderRadius.circular(100),
            //           ),
            //           child: Tab(text: "cat 1", height: 30)),
            //       Container(
            //           padding: EdgeInsets.symmetric(horizontal: 10),
            //           decoration: BoxDecoration(
            //             border: Border.all(color: Colors.white),
            //             borderRadius: BorderRadius.circular(100),
            //           ),
            //           child: Tab(text: "cat 1", height: 30)),
            //       Container(
            //           padding: EdgeInsets.symmetric(horizontal: 10),
            //           decoration: BoxDecoration(
            //             border: Border.all(color: Colors.white),
            //             borderRadius: BorderRadius.circular(100),
            //           ),
            //           child: Tab(text: "cat 1", height: 30)),
            //     ],
            //   ),
            // ),
            Expanded(
              child: MasonryGridView.builder(
                itemCount: NotescrnController.notesList.length,
                padding: EdgeInsets.symmetric(horizontal: 20),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2),
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NotedetailsScrn(),
                        ));
                  },
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: Colors.greenAccent.shade100,
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                NotescrnController.notesList[index]["title"],
                                maxLines: 1,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            IconButton(
                                onPressed: () async {
                                  await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AddnoteScrn(
                                          isEdit: true,
                                          noteId: NotescrnController
                                              .notesList[index]["id"],
                                          noteTitle: NotescrnController
                                              .notesList[index]["title"],
                                          date: NotescrnController
                                              .notesList[index]["date"],
                                          des: NotescrnController
                                              .notesList[index]["des"],
                                          category: NotescrnController
                                              .notesList[index]["category"],
                                        ),
                                      ));

                                  log("updated a note " as num);
                                  setState(() {});
                                },
                                icon: Icon(Icons.edit)),
                          ],
                        ),
                        Text(
                          NotescrnController.notesList[index]["des"],
                          textAlign: TextAlign.justify,
                          maxLines: index + 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                                onPressed: () async {
                                  var noteid = NotescrnController
                                      .notesList[index]["id"];

                                  await NotescrnController.deleteNote(noteid);

                                  setState(() {});
                                },
                                icon: Icon(Icons.delete)),
                            Spacer(),
                            Icon(Icons.date_range),
                            Text(
                              NotescrnController.notesList[index]["date"],
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}