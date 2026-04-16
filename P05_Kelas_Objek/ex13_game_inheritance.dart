import 'game/hero.dart';
import 'game/monster.dart';
import 'game/monster_kecoa.dart';
// 1. Perbaikan typo: 'moster' menjadi 'monster'
import 'game/monster_ubur_ubur.dart'; 

void main(List<String> args) {
  Hero hero = Hero();
  Monster monster = Monster();
  MonsterUburUbur uburUbur = MonsterUburUbur();
  Monster monsterUbur = MonsterUburUbur();

  hero.healthPoint = -10;
  monster.healthPoint = 10;
  uburUbur.healthPoint = -3;

  print('hero HP: ${hero.healthPoint}');
  print('monster HP: ${monster.healthPoint}');
  print('monster ubur-ubur HP: ${uburUbur.healthPoint}');
  
  print(hero.killAMonster());
  print(monster.eatHuman());
  
  // 2. Pastikan method swim() ada di class MonsterUburUbur
  print('Ubur-ubur dapat berenang ${uburUbur.swim()}');

  List<Monster> monsters = [];
  monsters.add(MonsterUburUbur());
  monsters.add(MonsterKecoa());
  monsters.add(MonsterUburUbur());

  for (Monster m in monsters) {
    // 3. Pengecekan tipe data (Type Casting otomatis)
    if (m is MonsterUburUbur) {
      print('Monster ubur-ubur juga dapat berenang ${m.swim()}');
    }
  }

  print('Monster sejenis ubur-ubur berenang ${(monsterUbur as MonsterUburUbur).swim()}');
}