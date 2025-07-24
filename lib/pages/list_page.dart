import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_app/pages/home_page.dart';
import 'package:state_app/provider/list_map_provider.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key, required this.title});

  final String title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Consumer<ListMapProvider>(
        builder: (ctx, provider, _) {
          var allData = provider.getData();
          return allData.isNotEmpty
              ? ListView.builder(
                  itemCount: allData.length,
                  itemBuilder: (_, index) {
                    var item = allData[index];
                    return ListTile(
                      title: Text(item['name']),
                      subtitle: Text(item['mobNo']),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MyHomePage(
                                    title: 'Home',
                                    isUpdate: true,
                                    editIdx: index,
                                    initialName: item['name'],
                                    initialNumber: item['mobNo'],
                                  ),
                                ),
                              );
                            },
                            icon: Icon(Icons.edit_square),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<ListMapProvider>().deleteData(index);
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ],
                      ),
                    );
                  },
                )
              : Center(child: Text('No Data Available'));
        },
      ),
    );
  }
}
