import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:web3dart/web3dart.dart';
import 'reown.dart';
import 'Web3.dart';
import 'PDF.dart';


class Page2 extends StatefulWidget {
  const Page2({super.key});


  @override
  State<Page2> createState() => _MPSsState_Write();
}

class _MPSsState_Write extends State<Page2> {

  final TextEditingController amountController = TextEditingController();
  final TextEditingController tag1 = TextEditingController();
  final TextEditingController tag2 = TextEditingController();
  final TextEditingController tag3 = TextEditingController();
  final TextEditingController tag4 = TextEditingController();
  final TextEditingController tag_name = TextEditingController();
  final TextEditingController tag_reciever = TextEditingController();

  late String tag1_s = "",tag2_s = "",tag3_s = "",tag4_s ="", tag_name_s = "", reciever = "";
  String? generatedUri;
  int amount = 0;
  bool isShow = false;
  bool isTag = false;

  late DateTime? deadline = null;

  late String s_isCompany = "様";


  String URI2(String tag, String Address, String wei){
    String uri = 'chocotanaka.tanakasenki-subpay.jp/?&id=$tag&address=$Address&wei=$wei';
    return uri;
  }

  bool GotStatus_send(){
    if(tag1_s == "" || tag2_s == "" || tag3_s == "" || tag4_s ==""){
      return false;
    }
    if(amount == 0){
      return false;
    }
    if(deadline == null){
      return false;
    }
    return true;
  }

  String GettxError(String txHash){

    if (txHash.startsWith('__ERROR__:')) {
      return "トランザクションを中止しました。";
    }
    return "トランザクションを実行しました。";
  }


  @override
  void initState(){
    super.initState();
  }

  Widget Left_View(){
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.black26, width: 1),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '支払情報',
                style: const TextStyle(fontSize: 36),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    tag_name_s,
                    style: const TextStyle(fontSize: 28),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    '　$s_isCompany',
                    style: const TextStyle(fontSize: 28),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    '請求額：',
                    style: const TextStyle(fontSize: 28),
                  ),
                  const SizedBox(width: 20),
                  Row(
                    children: <Widget>[
                      Text(
                        amount.toString(),
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(width: 20),
                      Text(
                        '　JPYC',
                        style: const TextStyle(fontSize: 28),
                      ),
                    ],
                  )
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    '請求書番号：',
                    style: const TextStyle(fontSize: 28),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    '${tag1_s} - ${tag2_s} - ${tag3_s} - ${tag4_s}',
                    style: const TextStyle(fontSize: 28),
                  )
                ],
              ),
              const SizedBox(height: 20),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '締め切り：',
                      style: const TextStyle(fontSize: 28),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      "${deadline!.year} / ${deadline!.month} / ${deadline!.day}",
                      style: TextStyle(
                          fontSize: 28,
                          color: Colors.black
                      ),
                    ),
                  ]
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              backgroundColor: Colors.blue[200],
            ),
            onPressed:() async{
              makePdf(
                  '$tag_name_s　$s_isCompany',
                  Appkit().userAddress,
                  amount,
                  deadline!,
                  tag1_s,tag2_s,tag3_s,tag4_s,
                  URI2(
                    tag1_s+tag2_s+tag3_s+tag4_s,
                    Appkit().userAddress,
                    amount.toString(),
                  ),
                  reciever
              );
            },
            child: Text(
              'PDFを発行する',
              style: TextStyle(
                  fontSize: 28,
                  color: Colors.black
              ),
            )
        ),
        const SizedBox(height: 100),
        ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              backgroundColor: Colors.blueAccent[200],
            ),
            onPressed:() async{
              print("これから実験する");
              String txHash = await CreateInvoice(tag16: (tag1_s+tag2_s+tag3_s+tag4_s), amountWei: SetWei(amount), DeadlineUnix: SetDeadline(deadline!));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text(
                        GettxError(txHash)
                    )),
              );
            },
            child: Text(
              '請求書トランザクションを発行する',
              style: TextStyle(
                  fontSize: 32,
                  color: Colors.black
              ),
            )
        ),
      ],
    );
  }

  Widget Left_View_None(){
    return  Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(20),
      child: Text(
        "作成後チェック画面が表示されます",
        style: const TextStyle(
            fontSize: 28,
            color: Colors.grey
        ),
      ),
    );
  }

  Widget Right_View(){
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
        border: Border.all(color: Colors.black26, width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Address:",
                style: const TextStyle(fontSize: 28),
              ),
              const SizedBox(width: 10),
              Text(
                Appkit().userAddress.isNotEmpty ? maskMiddle(Appkit().userAddress, head: 6, tail: 6) : "Not Connected",
                style: const TextStyle(fontSize: 28),
                overflow: TextOverflow.ellipsis,
              )
            ],
          ),
          const SizedBox(height: 50),
          Row(
            children: [
              Flexible(
                  child: Row(
                    children: <Widget>[
                      Flexible(
                          child: Row(
                            children: [
                              Flexible(
                                  child: Row(
                                    children: [
                                      Text(
                                        "宛名:",
                                        style: const TextStyle(fontSize: 28),
                                      ),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        child: TextFormField(
                                          textAlign: TextAlign.center,
                                          controller: tag_name,
                                          onChanged: (text)=> setState(() {
                                            tag_name_s =tag_name.text;
                                          }),
                                          style: TextStyle(
                                            fontSize: 28,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 30),
                                      DropdownButton<String>(
                                        value: s_isCompany,
                                        items: [
                                          DropdownMenuItem(
                                            child: Text('様',
                                              style: const TextStyle(fontSize: 28),
                                            ),
                                            value: '様',
                                          ),
                                          DropdownMenuItem(
                                            child: Text('御中',
                                              style: const TextStyle(fontSize: 28),
                                            ),
                                            value: '御中',
                                          ),
                                        ],
                                        onChanged: (value) {
                                          setState(() {
                                            s_isCompany = value!;
                                          });
                                        },
                                      ),
                                    ],
                                  )
                              )
                            ],
                          )
                      )
                    ],
                  )
              )
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Flexible(
                  child: Row(
                    children: <Widget>[
                      Text(
                        "管理番号:",
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: TextFormField(
                            textAlign: TextAlign.center,
                            controller: tag1,
                            onChanged: (text)=> setState(() {
                              tag1_s =tag1.text;
                            }),
                            keyboardType: TextInputType.number,
                            style: TextStyle(
                              fontSize: 22,
                            ),
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(4),
                              FilteringTextInputFormatter.allow(RegExp(r'[0-9]'),)
                            ]
                        ),
                      ),
                      Text(
                        "-",
                        style: const TextStyle(fontSize: 28),
                      ),
                      Expanded(
                        child: TextFormField(
                            textAlign: TextAlign.center,
                            controller: tag2,
                            onChanged: (text)=> setState(() {
                              tag2_s =tag2.text;
                            }),
                            keyboardType: TextInputType.number,
                            style: TextStyle(
                              fontSize: 22,
                            ),
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(4),
                              FilteringTextInputFormatter.allow(RegExp(r'[0-9]'),)
                            ]
                        ),
                      ),
                      Text(
                        "-",
                        style: const TextStyle(fontSize: 28),
                      ),
                      Expanded(
                        child: TextFormField(
                            textAlign: TextAlign.center,
                            controller: tag3,
                            onChanged: (text)=> setState(() {
                              tag3_s =tag3.text;
                            }),
                            keyboardType: TextInputType.number,
                            style: TextStyle(
                              fontSize: 22,
                            ),
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(4),
                              FilteringTextInputFormatter.allow(RegExp(r'[0-9]'),)
                            ]
                        ),
                      ),
                      Text(
                        "-",
                        style: const TextStyle(fontSize: 28),
                      ),
                      Expanded(
                        child: TextFormField(
                            textAlign: TextAlign.center,
                            controller: tag4,
                            onChanged: (text)=> setState(() {
                              tag4_s =tag4.text;
                            }),
                            keyboardType: TextInputType.number,
                            style: TextStyle(
                              fontSize: 22,
                            ),
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(4),
                              FilteringTextInputFormatter.allow(RegExp(r'[0-9]'),)
                            ]
                        ),
                      ),
                      const SizedBox(width: 30),
                      IconButton(
                        icon: const Icon(Icons.copy, size: 28),
                        onPressed: () {
                          if(tag1_s.isNotEmpty && tag2_s.isNotEmpty && tag3_s.isNotEmpty && tag4_s.isNotEmpty){
                            String txt = tag1_s + tag2_s + tag3_s + tag4_s;
                            Clipboard.setData(ClipboardData(text: txt));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Text Copied")),
                            );
                          }
                        },
                      ),
                    ],
                  )
              )
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: amountController,
                  onChanged: (text)=> setState(() {
                    amount =int.parse(amountController.text);
                  }),
                  decoration: const InputDecoration(
                    labelText: 'Amount (JPYC)',
                    border: UnderlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  style: TextStyle(
                    fontSize: 28,
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Text(
                "JPYC",
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "締め切り:",
                style: TextStyle(
                    fontSize: 28,
                    color: Colors.black
                ),
              ),
              Text(
                deadline !=null ? "${deadline!.year} / ${deadline!.month} / ${deadline!.day}" : "未定",
                style: TextStyle(
                    fontSize: 28,
                    color: Colors.black
                ),
              ),
              const SizedBox(width: 80),
              ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    backgroundColor: (deadline != null? Colors.blue[200] : Colors.grey ),
                  ),
                  onPressed:() async{
                    await _selectDate(context);

                  },
                  icon: Icon(Icons.calendar_month_outlined),
                  label: Text(
                    'カレンダー',
                    style: TextStyle(
                        fontSize: 28,
                        color: Colors.black
                    ),
                  ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Text(
                "受取（自社名）:",
                style: TextStyle(
                    fontSize: 28,
                    color: Colors.black
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: TextFormField(
                  controller: tag_reciever,
                  onChanged: (text)=> setState(() {
                    reciever =tag_reciever.text;
                  }),
                  style: TextStyle(
                    fontSize: 28,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),
          Container(
            width: 250,
            height:50,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  backgroundColor: (Appkit().userAddress !="" && GotStatus_send()) ? Colors.blue[200] : Colors.grey,
                ),
                onPressed:() {
                  if(Appkit().userAddress != "" &&
                      GotStatus_send()
                  ){
                    setState(() {
                      isShow = !isShow;
                    });
                  }else{
                    null;
                  }
                },
                child: Text(
                  isShow ? "やり直し" : "作成",
                  style: TextStyle(
                      fontSize: 30,
                      color: Colors.black
                  ),
                )
            ),
          )
        ],
      )
    );
  }

Future<void> _selectDate(BuildContext context) async {
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: DateTime.now(), // 初期選択日
    firstDate: DateTime(DateTime.now().year), // 選択できる最古の日付
    lastDate: DateTime(DateTime.now().year + 1), // 選択できる最新の日付
  );
  if (picked != null) {
    // 選択された日付を使った処理を書く
    deadline = picked;
    print('選択された日付: $picked');
    setState(() {

    });
  }

}

  @override
  Widget build(BuildContext context) {

    return Center(
      child:Row(
        children: <Widget>[
          Expanded(
              flex: 2,
              child: isShow == false ? Left_View_None() : Left_View()
          ),
          Expanded(
              flex: 3,
              child:Right_View()
          ),
        ],
      ),
    );
  }
}