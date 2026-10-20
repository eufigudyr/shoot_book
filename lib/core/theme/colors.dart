import 'package:flutter/material.dart';

// Клас для зберігання кольорової палітри застосунку.
class AppColors 
{
  // Приватний конструктор
  AppColors._();

  // Основний колір, головні кнопки, активні вкладки
  static const Color primary = Color(0xFF7E57C2); 
  
  // Для заголовків
  static const Color textHeading = Color(0xFF311B92);
  
  // Для основного тексту
  static const Color textMain = Color(0xFF4527A0);
  
  // Для другорядного тексту 
  static const Color textGrey = Color(0xFF757575);

  // Для фонів
  static const Color background = Color(0xFFF3E5F5); 
  
  // Білий (для фону полів вводу, картки, тексту на основній кнопці)
  static const Color surface = Colors.white;
  
  // Для рамок полів вводу, які не в фокусі
  static const Color borderUnfocused = Color(0xFFE1BEE7);
  
  // Для hintText у полях вводу
  static const Color hintText = Color(0xFF7986CB);
}