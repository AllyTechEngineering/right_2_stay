import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EmergencyContactsService {
  static const String _contactsKey = 'emergency_contacts';

  // Convert list of contacts to JSON string
  List<String> _encodeContacts(List<EmergencyContactsModel> contacts) {
    return contacts.map((contact) => jsonEncode(contact.toJson())).toList();
  }

  // Convert JSON string to list of contacts
  List<EmergencyContactsModel> _decodeContacts(List<String> storedContacts) {
    return storedContacts
        .map(
          (contactString) =>
              EmergencyContactsModel.fromJson(jsonDecode(contactString)),
        )
        .toList();
  }

  // Save contacts list to SharedPreferences
  Future<void> saveContacts(
    List<EmergencyContactsModel> contacts, {
    void Function(String)? onError,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_contactsKey, _encodeContacts(contacts));
    } catch (e) {
      debugPrint("Error saving contacts: $e");
      if (onError != null) onError("Failed to save emergency contacts.");
    }
  }

  // Load contacts from SharedPreferences
  Future<List<EmergencyContactsModel>> loadContacts({
    void Function(String)? onError,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<String>? storedContacts = prefs.getStringList(_contactsKey);
      if (storedContacts == null) return [];
      return _decodeContacts(storedContacts);
    } catch (e) {
      debugPrint("Error loading contacts: $e");
      if (onError != null) onError("Failed to load emergency contacts.");
      return [];
    }
  }

  // Add a new contact with a generated UUID
  Future<void> addContact(
    EmergencyContactsModel contact, {
    void Function(String)? onError,
  }) async {
    try {
      final List<EmergencyContactsModel> contacts = await loadContacts();
      contacts.add(contact);
      // debugPrint("Added contact: ${contacts.toString()}");
      await saveContacts(contacts, onError: onError);
    } catch (e) {
      debugPrint("Error adding contact: $e");
      if (onError != null) onError("Failed to add emergency contact.");
    }
  }

  // Update a contact using UUID
  Future<void> updateContact(
    EmergencyContactsModel updatedContact, {
    void Function(String)? onError,
  }) async {
    try {
      final List<EmergencyContactsModel> contacts = await loadContacts();
      final int index = contacts.indexWhere(
        (contact) => contact.uuid == updatedContact.uuid,
      );
      if (index != -1) {
        contacts[index] = updatedContact;
       // debugPrint("Added contact: ${contacts.toString()}");
        await saveContacts(contacts, onError: onError);
      }
    } catch (e) {
      debugPrint("Error updating contact: $e");
      if (onError != null) onError("Failed to update emergency contact.");
    }
  }

  // Remove a contact by UUID
  Future<void> deleteContact(
    String uuid, {
    void Function(String)? onError,
  }) async {
    try {
      final List<EmergencyContactsModel> contacts = await loadContacts();
      contacts.removeWhere((contact) => contact.uuid == uuid);
      await saveContacts(contacts, onError: onError);
    } catch (e) {
      debugPrint("Error removing contact: $e");
      if (onError != null) onError("Failed to remove emergency contact.");
    }
  }

  // Clear all contacts
  Future<void> clearContacts({void Function(String)? onError}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_contactsKey);
    } catch (e) {
      debugPrint("Error clearing contacts: $e");
      if (onError != null) onError("Failed to clear emergency contacts.");
    }
  }

  Future<List<EmergencyContactsModel>> getAllContacts() async {
    return await loadContacts();
  }
}
