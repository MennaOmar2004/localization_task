import 'package:easy_localization/easy_localization.dart';
import 'package:localization_task/feature/login/ui/widgets/button_widget.dart';
import 'package:localization_task/feature/login/ui/widgets/text_form_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.brown.shade100,

      appBar: AppBar(
        // backgroundColor: Colors.brown.shade100,
        actions: [
          IconButton(onPressed: () {
            if(context.locale.languageCode=='ar'){
              context.setLocale(Locale('en'));
            }
            else{
              context.setLocale(Locale('ar'));
            }
            
          }, 
          icon: Icon(Icons.settings),color: Colors.brown,)
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 20,),
              Center(child: Text("login_key".tr(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: .w600
              ),
              )),
              SizedBox(height: 30),
          
              Text("email_key".tr(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: .w500
              ),),
          
              SizedBox(height: 10),
          
              TextFormFieldWidget(hint: "enterEmail_key".tr()),
          
              SizedBox(height: 20),
          
              Text("password_key".tr(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: .w500
              ),),
          
              SizedBox(height: 10),
          
              TextFormFieldWidget(
                hint: "enterPassword_key".tr(),
                suffIcon: Icons.visibility_off_outlined,
              ),
          
              SizedBox(height: 20),
          
              Align(
                alignment: .bottomRight,
                child: Text(
                  "forgotPassword_key".tr(),
          
                  style: TextStyle(color: Colors.blue, decoration: .underline,
                  decorationColor: Colors.blue),
                ),
              ),
          
              SizedBox(height: 30),
          
              ButtonWidget(
                text: "login_key".tr(),
                containerColor: Colors.brown,
                textColor: Colors.white,
              ),
          
              SizedBox(height: 20),
          
              Center(child: Text("or_key".tr(), style: TextStyle(color: Colors.grey,fontSize: 18))),
          
              SizedBox(height: 20),
          
              ButtonWidget(
                text: "loginWithGoogle_key".tr(),
                containerColor: Colors.white,
                textColor: Colors.brown,
                image: "assets/images/google_icon.png",
                borderColor: Colors.brown,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
