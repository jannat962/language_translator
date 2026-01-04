import 'package:flutter/material.dart';
import 'package:translator/translator.dart';
class LanguageTranslationpage extends StatefulWidget {
  const LanguageTranslationpage({super.key});

  @override
  State<LanguageTranslationpage> createState() =>
      _LanguageTranslationpageState();
}

class _LanguageTranslationpageState extends State<LanguageTranslationpage> {
  var languages = ['Japanese', 'English', 'Bangle'];
  var originLanguage = "From";
  var destinationLanguage = "To";
  var output = "";
  TextEditingController languageController = TextEditingController();


  void translate(String src, String dest, String input) async{
    GoogleTranslator Translator = new GoogleTranslator();
    var translator;
    var translation = await translator.translate(getLanguageCode(originLanguage), getLanguageCode(destinationLanguage), languageController.text.toString());
    setState((){
      output = translation.text.toString();
    });

    if(src== '--'|| dest == '--'){
      setState(() {
        output="faill to translate";
      });
    }
  }

  String getLanguageCode(String Language){
    if(languages=="English"){
      return "en";
    }else if (languages=="Japanese") {
      return "jp";
    } else if(languages=="Bangle"){
      return "ba";
    }
    return "--";


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff10223d) ,
      appBar: AppBar(title: Text("Language Translator"),
        centerTitle: true,
        backgroundColor: Color(0xff10223d),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height:50,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DropdownButton(focusColor: Colors.white,
                    iconDisabledColor: Colors.white,
                    iconEnabledColor: Colors.white,
                    hint: Text(
                      destinationLanguage, style: TextStyle(color: Colors.white),
                    ),
                  dropdownColor: Colors.white,
                  icon:Icon(Icons.keyboard_arrow_down),
                  items: languages.map((String dropDownStringItem){
                    return DropdownMenuItem(child: Text(dropDownStringItem),
                    value: dropDownStringItem,);
                  }).toList(),
                  onChanged: (String? value){
                  setState(() {
                    destinationLanguage= value!;
                  });
                  },



            ),
              SizedBox(width:40,),
                Icon(Icons.arrow_right_alt_outlined, color: Colors.white, size: 40,),
                SizedBox(width: 40,)

              ],

            ),
            SizedBox(height:40,),
            Padding(padding:EdgeInsets.all(8),
              child:
                TextFormField(
                cursorColor: Colors.white,
                autofocus: false,
                style: TextStyle(color:Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Please Enter Your text...',
                    labelStyle: TextStyle(fontSize: 15 ,color: Colors.white),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.white,
                        width: 1
                      )
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white,width: 1),

                    ),
                    errorStyle: TextStyle(color: Colors.red, fontSize: 15),
                  ),
                controller: languageController,
                validator:(value){
                  if(value == null || value.isEmpty){
                    return'Please enter Text to translate';
                  }
                  return null;
                },
              )
              ),
            Padding(
              padding:EdgeInsets.all(8),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Color(0xff2b3c5a)),
                onPressed: (){
                  translate(getLanguageCode(originLanguage), getLanguageCode(destinationLanguage), languageController.text.toString());
                },
                child: Text("Translate")),

              ),
                SizedBox(height:20,),
                Text(
                "\n$output",
            style:TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20),
            )
          ],
        ),
      ),
    );
  }
}
