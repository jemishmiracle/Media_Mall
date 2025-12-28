import 'dart:developer' as d;

///  this file contains all constant value that are used in other app.
///  it helps to centralize all constant values.

const DEBUG = true;
const InDevelopment = true;
const GoogleAPIKey = "AIzaSyA3nriPK76VgoLQhJ-MBfQUSbbcQ6I3nHA";
const SidePaddingPage = 15.0;
const PageSize = 10;
String fcmToken = "";

void printLog(String val){
  if(DEBUG) d.log(val);
}

void printErrorLog(String val) {
  if (DEBUG) d.log(val);
}

bool checkResponse(int? code){
  return (code == 200 || code == 201) ? true : false;
}
