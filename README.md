# Tələbələrin kurslara qeydiyyatı

Qeydiyyat ofisinin bir böyük cədvəlini əvəz edən relyasiyalı verilənlər bazası (3NF, 6 cədvəl).

- **DBMS:** PostgreSQL

## Fayllar

| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Anomaliyalar və 1NF, 2NF, 3NF addımları |
| `er_diagram.png` | Son dizaynın ER diaqramı |
| `schema.sql` | Cədvəllər və məhdudiyyətlər |
| `data.sql` | Nümunə məlumatlar |
| `queries.sql` | Q1–Q12 sorğuları |

## Necə işlətmək

Ardıcıllıq vacibdir: `schema.sql` → `data.sql` → `queries.sql`.

```bash
createdb -U postgres -E UTF8 -T template0 course_registration
psql -U postgres -d course_registration -f schema.sql
psql -U postgres -d course_registration -f data.sql
psql -U postgres -d course_registration -f queries.sql
```

pgAdmin-də isə yeni baza yaradıb hər faylı Query Tool-da eyni ardıcıllıqla açıb işlətmək olar.

`schema.sql` köhnə cədvəlləri silib yenidən yaradır, ona görə hər şeyi başdan işlətmək olar.
Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişir. İlkin vəziyyətə qayıtmaq üçün hər üç faylı yenidən işlədin.
