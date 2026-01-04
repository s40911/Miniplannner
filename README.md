# MiniPlanner

MiniPlanner to prosta aplikacja webowa napisana w Ruby on Rails, służąca do zarządzania projektami oraz zadaniami.  
Aplikacja umożliwia rejestrację użytkowników, logowanie oraz tworzenie własnych list zadań.

## Funkcjonalności

- rejestracja i logowanie użytkowników (Devise)
- tworzenie, edycja i usuwanie projektów
- dodawanie zadań do projektów
- oznaczanie zadań jako wykonane
- ustawianie daty wykonania zadania
- wizualne wyróżnienie:
  - zadań przeterminowanych
  - zadań na dziś
  - zadań wykonanych
- każdy użytkownik widzi tylko swoje projekty i zadania

## Technologie

- Ruby on Rails
- PostgreSQL
- Devise (autoryzacja)
- HTML / ERB
- CSS
- Hotwire / Turbo

## Uruchomienie projektu lokalnie

1. Sklonuj repozytorium:
```bash
git clone https://github.com/s40911/Miniplannner.git
cd Miniplannner
