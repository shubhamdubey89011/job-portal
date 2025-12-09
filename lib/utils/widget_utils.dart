import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:new_learning_project/utils/color_constants.dart';
import 'package:new_learning_project/utils/dimensions.dart';
import 'package:new_learning_project/utils/string_constants.dart';
import 'package:flutter/material.dart';

class WidgetUtils {
  static void closeKeyboard({required BuildContext context}) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
      currentFocus.unfocus();
    }
  }

  static TextFormField appTextField({
    TextStyle? labelStyle,
    TextStyle? hintStyle,
    bool? obscured,
    TextInputType? keyboardType,
    TextEditingController? controller,
    bool? enabled,
    bool? autoFocus,
    FocusNode? focusNode,
    String? errorMessage,
    String? hintText,
    double? cursorHeight,
    double? errorFontSize,
    String? labelText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    String? prefixText,
    TextCapitalization? textCapitalization,
    List<TextInputFormatter>? inputFormatter,
    required BuildContext context,
    required ValueChanged<String> onChanged,
    ValueChanged<String>? onSubmitted,
    VoidCallback? onEditingComplete,
    VoidCallback? onTap,
    int? maxLines,
    int? maxLength,
    TextStyle? errorTextStyle,
    TextStyle? floatingLabelStyle,
    Key? key,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      key: key,
      autofocus: autoFocus ?? false,
      obscureText: obscured ?? false,
      maxLength: maxLength ?? 300,
      onEditingComplete:
          onEditingComplete ??
          () {
            WidgetUtils.closeKeyboard(context: context);
          },
      onFieldSubmitted: onSubmitted,
      maxLines: maxLines ?? 1,
      keyboardType: keyboardType ?? TextInputType.text,
      scrollPadding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      inputFormatters: inputFormatter ?? [],
      validator: validator,
      style:
          labelStyle ??
          Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 12),
      controller: controller,
      textCapitalization: textCapitalization ?? TextCapitalization.sentences,
      cursorHeight: cursorHeight ?? RmiSpecification.cursorHeight,
      cursorColor: ColorConstants.cursorColor,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.all(8),
        enabled: enabled ?? true,
        counterText: "",
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: labelText ?? '',
        floatingLabelStyle:
            floatingLabelStyle ?? Theme.of(context).textTheme.labelLarge!,
        focusedBorder: WidgetUtils.textFieldFocusedBorder(),
        border: WidgetUtils.textFieldFocusedBorder(),
        focusedErrorBorder: WidgetUtils.errorTextFieldBorder(),
        enabledBorder: WidgetUtils.textFieldFocusedBorder(),
        errorBorder: WidgetUtils.errorTextFieldBorder(),
        errorMaxLines: 3,
        hintText: hintText ?? "",
        errorText: errorMessage,
        suffixIcon: suffixIcon ?? null,
        prefixIcon: prefixIcon ?? null,
        prefixText: prefixText ?? null,
        prefixStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: ColorConstants.primaryColor,
          fontSize: RmiFontSize.fontSizeL,
        ),
        labelStyle:
            labelStyle ??
            Theme.of(context).textTheme.titleSmall?.copyWith(fontSize: 14),
        hintStyle:
            hintStyle ??
            Theme.of(context).textTheme.labelLarge?.copyWith(
              color: ColorConstants.greyColor.withOpacity(0.8),
              fontSize: 13,
            ),
        errorStyle:
            errorTextStyle ??
            Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: ColorConstants.errorTextColor,
              fontSize: errorFontSize ?? RmiSpecification.errorTextSize,
            ),
        disabledBorder: WidgetUtils.textFieldFocusedBorder(),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 30,
          minHeight: 30,
        ),
      ),
      enabled: enabled ?? true,
      focusNode: focusNode,
      onChanged: onChanged,
      onTap: onTap,
    );
  }

  static Widget showLoadingIndicator() {
    return const Center(
      child: CircularProgressIndicator(color: ColorConstants.bgColor),
    );
  }

  static OutlineInputBorder textFieldBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: ColorConstants.blueTextFieldFocusColor),
    );
  }

  static OutlineInputBorder textFieldEnabledBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: ColorConstants.blueTextFieldFocusColor),
    );
  }

  static OutlineInputBorder textFieldFocusedBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: ColorConstants.dividerColor),
    );
  }

  static OutlineInputBorder errorTextFieldBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: ColorConstants.errorTextColor),
    );
  }

  static void fieldFocusChange(
    BuildContext context,
    FocusNode current,
    FocusNode nextFocus,
  ) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static Widget rmiScaffold({
    Color? bgColor,
    AppBar? appbar,
    required Widget body,
    Widget? drawer,
    bool showBottomNavigationBar = false,
    Widget? bottomNavigationBar,
    Widget? floatingActionButton,
    FloatingActionButtonLocation? fabLocation,
    GlobalKey<ScaffoldState>? key,
  }) {
    return Scaffold(
      drawerEnableOpenDragGesture: false,
      endDrawerEnableOpenDragGesture: false,
      key: key ?? null,
      resizeToAvoidBottomInset: false,
      endDrawer: drawer ?? null,
      backgroundColor: ColorConstants.transparent,
      appBar: appbar,
      body: body,
      bottomNavigationBar: showBottomNavigationBar ? bottomNavigationBar : null,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: fabLocation,
    );
  }

  static Widget appButton({
    required VoidCallback onPressed,
    required BuildContext context,
    required String buttonLabel,
    ShapeBorder? shape,
    required Color? color,
    bool? disabled,
    bool? isLoading,
    bool? isTinyButton,
    double? height,
    double? elevation,
    EdgeInsets? padding,
    TextStyle? buttonLabelStyle,
    double? width,
  }) {
    return isLoading == true
        ? isTinyButton == true
              ? const SizedBox(
                  height: 25,
                  width: 25,
                  child: CircularProgressIndicator(
                    color: ColorConstants.bgColor,
                  ),
                )
              : const Padding(
                  padding: EdgeInsets.all(5.0),
                  child: CircularProgressIndicator(
                    color: ColorConstants.bgColor,
                  ),
                )
        : MaterialButton(
            onPressed: onPressed,
            shape: shape ?? const StadiumBorder(),
            color: disabled == true ? color?.withOpacity(0.3) : color,
            height: height ?? 45.0,
            minWidth: width ?? 150,
            elevation: elevation ?? 0.0,
            padding: padding ?? EdgeInsets.zero,
            child: Center(
              child: Text(
                buttonLabel ?? '',
                style:
                    buttonLabelStyle ??
                    Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                      color: ColorConstants.whiteColor,
                    ),
              ),
            ),
          );
  }

  static Widget gradientAppButton({
    required VoidCallback onPressed,
    required String buttonLabel,
    ShapeBorder? shape,
    required bool enabled,
    bool? hideButton,
    required bool isLoading,
    double? height,
    double? borderRadius,
    EdgeInsets? padding,
    TextStyle? buttonLabelStyle,
    double? width,
    Color? buttonColor,
    IconData? prefixButtonIcon,
    IconData? suffixButtonIcon,
    required BuildContext context,
  }) {
    return InkWell(
      onTap: () => isLoading
          ? () {}
          : enabled
          ? onPressed()
          : () {},
      child: Container(
        height: hideButton == true
            ? 0
            :
              // height ??
              50.0,
        width: hideButton == true
            ? 0
            : isLoading
            ? Dimensions.screenWidth(context)
            : width ?? 165,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: buttonColor ?? ColorConstants.primaryColor,
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
          boxShadow: WidgetUtils.containerShadow(),
          gradient: buttonColor == null
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: const [0.1, 0.9],
                  colors: enabled == true
                      ? [ColorConstants.buttonColor, ColorConstants.buttonColor]
                      : [
                          ColorConstants.buttonColor.withOpacity(0.2),
                          ColorConstants.buttonColor.withOpacity(0.2),
                        ],
                )
              : null,
        ),
        child: isLoading
            ? Padding(
                padding: const EdgeInsets.all(6.0),
                child: CircularProgressIndicator(
                  color: ColorConstants.whiteColor.withOpacity(0.7),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child:
                        Icon(
                          prefixButtonIcon,
                          color: ColorConstants.blackColor,
                          size: RmiSpecification.iconSizeS,
                        ) ??
                        const SizedBox(),
                  ),
                  WidgetUtils.text(
                    title: buttonLabel ?? '',
                    textAlign: TextAlign.center,
                    textStyle:
                        buttonLabelStyle ??
                        Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: ColorConstants.whiteColor,
                          fontSize: 14,
                        ),
                  ),
                  WidgetUtils.horizontalSpacing(5),
                  Icon(
                        suffixButtonIcon,
                        color: ColorConstants.whiteColor,
                        size: RmiSpecification.iconSizeS,
                      ) ??
                      const SizedBox(),
                ],
              ),
      ),
    );
  }

  static List<BoxShadow> containerShadow() {
    return [
      BoxShadow(
        color: Colors.grey.withOpacity(0.2),
        spreadRadius: 1,
        blurRadius: 2,
        offset: const Offset(1, 1), // changes position of shadow
      ),
    ];
  }

  static Divider horizontalDivider({Color? dividerColor}) {
    return Divider(
      height: 1,
      color: dividerColor ?? ColorConstants.greyColor.withOpacity(0.3),
    );
  }

  static Widget verticalDivider(BuildContext context) {
    return WidgetUtils.text(
      title: '|',
      textStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: ColorConstants.greyColor.withOpacity(0.3),
        fontWeight: FontWeight.w500,
        fontSize: RmiFontSize.fontSizeL,
      ),
    );
  }

  static SizedBox verticalSpacing(double height) {
    return SizedBox(height: height);
  }

  static SizedBox horizontalSpacing(double? width) {
    return SizedBox(width: width ?? 0);
  }

  static Text text({
    String? title,
    TextStyle? textStyle,
    TextAlign? textAlign,
    int? maxLines,
  }) {
    return Text(
      title!,
      maxLines: maxLines ?? 20,
      textAlign: textAlign ?? TextAlign.start,
      style: textStyle,
      overflow: TextOverflow.ellipsis,
      softWrap: true,
    );
  }

  static rmiPreferredSizeWidget({
    required String title,
    String? subtitle,
    List<Widget>? actions,
    bool centerTitle = true,
    double? widthManage,
    Color? backgroundColor,
    Widget? leading,
    PreferredSizeWidget? bottom,
    double elevation = 4.0,
    bool? automaticallyImplyLeading,
    double? spacing,
    Text? text,
    double? height,
    VoidCallback? onPressedNotification,
    VoidCallback? onPressedMenu,
    TextStyle? textStyle,
    required BuildContext context,
  }) {
    return AppBar(
      titleSpacing: spacing ?? 10,
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
      toolbarHeight: height,
      bottom: bottom,
      title:
          text ??
          SizedBox(
            width: Dimensions.screenWidth(context) - (widthManage ?? 0),
            child: Text(
              title,
              textAlign: TextAlign.left,
              style:
                  textStyle ??
                  GoogleFonts.plusJakartaSans(
                    color: ColorConstants.darkGreyColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
          ),
      titleTextStyle: textStyle,
      actions:
          actions ??
          [
            WidgetUtils.rmiIconButton(
              icon: SvgPicture.asset(SvgImagePath.hamBurgerIcon),
              height: 15,
              width: 15,
              color: ColorConstants.fontBlack,
              onPressed: onPressedMenu ?? () {},
            ),
          ],
      centerTitle: centerTitle,
      backgroundColor: backgroundColor ?? ColorConstants.lightBgThemeColor,
      leading: leading,
      elevation: elevation,
    );
  }

  static Widget rmiIconButton({
    double? height,
    double? width,
    required Widget icon,
    Color? color,
    required VoidCallback onPressed,
  }) {
    return IconButton(icon: icon, color: color, onPressed: onPressed);
  }

  static Widget buildSuggestionChips(Function(String) onSelect) {
    final suggestions = [
      "Mock Interview",
      "Job Recommendations",
      "Resume Analysis",
      "Improve My CV",
    ];

    return SizedBox(
      height: 45,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: suggestions.length,
        separatorBuilder: (_, __) => SizedBox(width: 8),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onSelect(suggestions[index]),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.blueAccent),
              ),
              child: Text(
                suggestions[index],
                style: TextStyle(fontSize: 14, color: Colors.blueAccent),
              ),
            ),
          );
        },
      ),
    );
  }
}
