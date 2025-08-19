import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:localstorage/localstorage.dart';

class TokenService {
  String tokenKey = "token";
  String categoriesKey = "categories";
  String citiesKey = "cities";
  String featuredCompaniesKey = "featuredcompanies";
  var storage = const FlutterSecureStorage();
  final LocalStorage localStorage =  LocalStorage('LMS');

  write(key, value) async {
    await storage.write(key: key, value: json.encode(value));
    // if (Platform.isAndroid) {
    //   androidWrite(key, value);
    // } else {
    //   iosWrite(key, value);
    // }
  }

  signOut() {
    localStorage.clear();
  }

  saveToken(token) {
    localStorage.deleteItem(tokenKey);
    localStorage.setItem(tokenKey, token);
  }

  getToken() {
    return localStorage.getItem(tokenKey);
  }

  saveUser(user) async{
    return await localStorage.setItem('user', user);
  }

  getUser() async{
    return  localStorage.getItem('user');
  }

  removeStorage() async{
    await localStorage.clear();
  }

  saveCategories(categories) {
    localStorage.deleteItem(categoriesKey);
    localStorage.setItem(categoriesKey, categories);
  }

  getCategories() {
    return localStorage.getItem(categoriesKey);
  }

  saveCities(cities) {
    localStorage.deleteItem(citiesKey);
    localStorage.setItem(citiesKey, cities);
  }

  getCities() {
    return localStorage.getItem(citiesKey);
  }

  saveFeaturedCompanies(featuredcompanies) {
    localStorage.deleteItem(featuredCompaniesKey);
    localStorage.setItem(featuredCompaniesKey, featuredcompanies);
  }

  getFeaturedCompanies() {
    return localStorage.getItem(featuredCompaniesKey);
  }
}
