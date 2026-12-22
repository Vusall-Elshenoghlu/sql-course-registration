# Tələbələrin kurslara qeydiyyatı – Fərdi SQL layihəsi

| | |
|---|---|
| **Tələbələr** | Hüseynli Vüsal | Mamedova Güləbatın | Sultanlı Çiçək | Gülməmmədova Xədicə

| **Qrup** | M666tr2 |
| **Fənn** | Verilənlər bazası, Payız 2026 |
| **DBMS** | MySQL 8.0 (MySQL Workbench 8.0 CE ilə yoxlanılıb) |

## Layihə haqqında

Universitetin Qeydiyyat ofisi tələbələrin kurslara qeydiyyatını bir böyük cədvəldə saxlayırdı. Bu layihədə həmin cədvəl normallaşdırılıb (1NF → 2NF → 3NF) və 6 cədvəldən ibarət relyasiyalı verilənlər bazasına çevrilib: `departments`, `instructors`, `courses`, `students`, `student_phones`, `enrollments`.

## Fayllar

| Fayl | Məzmun |
|---|---|
| `normalization.pdf` | Hissə 1: anomaliyalar, 1NF, 2NF, 3NF addımları və izahları |
| `er_diagram.png` | Hissə 2: son 3NF dizaynın ER diaqramı |
| `schema.sql` | Hissə 3: bazanın və cədvəllərin yaradılması (PK, FK, NOT NULL, UNIQUE, CHECK) |
| `data.sql` | Hissə 4: nümunə məlumatlar |
| `queries.sql` | Hissə 5: Q1–Q12 sorğuları |

## Necə işlətmək

Faylları **mütləq bu ardıcıllıqla** işlədin:

```
schema.sql  →  data.sql  →  queries.sql
```

`schema.sql` `course_registration` bazasını özü yaradır və əvvəlcə köhnə cədvəlləri silir (`DROP TABLE IF EXISTS`), ona görə də onu istənilən qədər təkrar işlətmək olar.

**MySQL Workbench ilə:**
1. Local instance bağlantısına qoşulun.
2. `File → Open SQL Script` ilə `schema.sql` faylını açın və ⚡ (Execute) düyməsini basın.
3. Eyni qaydada `data.sql`, sonra `queries.sql` faylını işlədin.

**Terminal ilə:**
```
mysql -u root -p < schema.sql
mysql -u root -p < data.sql
mysql -u root -p < queries.sql
```

> Q11 (UPDATE) və Q12 (DELETE) məlumatı dəyişir. Bazanı ilkin vəziyyətə qaytarmaq üçün `schema.sql` və `data.sql` fayllarını yenidən işlədin.

## Nümunə məlumatlar

| Cədvəl | Sətir sayı |
|---|---|
| departments | 5 |
| instructors | 9 |
| students | 18 |
| courses | 12 |
| enrollments | 49 (Yaz 2026 və Payız 2026) |

Sorğuların mənalı nəticə verməsi üçün: CS340 kursunun heç bir tələbəsi yoxdur, S118 heç bir kursa yazılmayıb, üç tələbə Payız 2026-da 4 kurs götürür.
