import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:shared_preferences/shared_preferences.dart';// Import the model

class EmergencyContactsService {
  static const String _contactsKey = 'emergency_contacts';

  // Convert list of contacts to JSON string
  List<String> _encodeContacts(List<EmergencyContactsModel> contacts) {
    return contacts.map((contact) => jsonEncode(contact.toJson())).toList();
  }

  // Convert JSON string to list of contacts
  List<EmergencyContactsModel> _decodeContacts(List<String> storedContacts) {
    return storedContacts
        .map((contactString) => EmergencyContactsModel.fromJson(jsonDecode(contactString)))
        .toList();
  }

  // Save contacts list to SharedPreferences
  Future<void> saveContacts(List<EmergencyContactsModel> contacts, {Function(String)? onError}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_contactsKey, _encodeContacts(contacts));
    } catch (e) {
      debugPrint("Error saving contacts: $e");
      if (onError != null) onError("Failed to save emergency contacts.");
    }
  }

  // Load contacts from SharedPreferences
  Future<List<EmergencyContactsModel>> loadContacts({Function(String)? onError}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String>? storedContacts = prefs.getStringList(_contactsKey);
      if (storedContacts == null) return [];
      return _decodeContacts(storedContacts);
    } catch (e) {
      debugPrint("Error loading contacts: $e");
      if (onError != null) onError("Failed to load emergency contacts.");
      return [];
    }
  }

  // Add a new contact
  Future<void> addContact(EmergencyContactsModel contact, {Function(String)? onError}) async {
    try {
      List<EmergencyContactsModel> contacts = await loadContacts();
      contacts.add(contact);
      debugPrint("Added contact: ${contact.toString()}");
      await saveContacts(contacts, onError: onError);
    } catch (e) {
      debugPrint("Error adding contact: $e");
      if (onError != null) onError("Failed to add emergency contact.");
    }
  }

  // Remove a contact by phone number
  Future<void> removeContact(String phoneNumber, {Function(String)? onError}) async {
    try {
      List<EmergencyContactsModel> contacts = await loadContacts();
      contacts.removeWhere((contact) => contact.mobilePhoneNumber == phoneNumber);
      await saveContacts(contacts, onError: onError);
    } catch (e) {
      debugPrint("Error removing contact: $e");
      if (onError != null) onError("Failed to remove emergency contact.");
    }
  }

  // Clear all contacts
  Future<void> clearContacts({Function(String)? onError}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_contactsKey);
    } catch (e) {
      debugPrint("Error clearing contacts: $e");
      if (onError != null) onError("Failed to clear emergency contacts.");
    }
  }
}