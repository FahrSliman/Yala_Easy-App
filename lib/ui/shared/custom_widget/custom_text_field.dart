import 'package:flutter/material.dart';
import '../colors.dart';
import '../utils.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField(
      {super.key,
      required this.hintText,
      required this.controller,
      this.validator,
      this.suffixicon,
      this.sidecolor,
      this.onTap,
      required this.obscure,
      this.preImage});
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  // final IconData? preicon;
  final IconData? suffixicon;
  final Color? sidecolor;
  final Function? onTap;
  final bool obscure;
  final String? preImage;
  
  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: screenWidth(1.1),
      child: TextFormField(
        
        cursorColor: AppColors.mainGreyColor,
        cursorErrorColor: AppColors.mainGreyColor,
        obscureText: widget.obscure,
        validator: widget.validator,
        controller: widget.controller,
       
        style: TextStyle(
          fontSize: size.width * 0.05,
          color: AppColors.mainGreyColor,
          fontWeight: FontWeight.normal,
        ),
        decoration: InputDecoration(
        
          focusedBorder: UnderlineInputBorder(
            // borderRadius: BorderRadius.circular(10),
              borderSide:
                  BorderSide(color: Color.fromRGBO(168, 168, 168, 1), width: 2)),
          prefixIcon: widget.preImage != null ? InkWell(
            onTap: widget.onTap != null ? () {
    if (widget.onTap != null) {
      widget.onTap!();
    }
  } : null,


            child: Image(
              image: AssetImage(
                "images/${widget.preImage}.png",
              ),
              height: 20,
              width: 20,
            ) 
          ) : null,

          suffixIcon: Icon(widget.suffixicon),
          errorStyle:
              TextStyle(color: Colors.red[900], fontSize: screenWidth(28)),
          hintText: widget.hintText,
          hintStyle: TextStyle(
            fontSize: size.width * 0.045,
            color: Color.fromRGBO(168, 168, 168, 1),
        
          ),
          fillColor: Colors.white,
         contentPadding: widget.preImage == null ? EdgeInsets.fromLTRB(0, screenWidth(25),screenWidth(50), 0) : null ,
        ),
      ),
    );
  }
}
