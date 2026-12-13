-- =========================================================
-- SoloMate demo data (DEVELOPMENT ONLY - never run in production)
-- Demo travellers have no user_id: they are not real accounts.
-- =========================================================

insert into public.profiles
  (name, age, gender, visible_to, base_city, tagline, trip_city, trip_country,
   trip_start, trip_end, activities, photo_caption, photo_color, verified_trips, vouches)
values
  ('Aiko', 29, 'woman', 'women', 'Osaka', 'Slow mornings, fast trains, and one more ramen shop.',
   'Seoul', 'South Korea', '2026-11-12', '2026-11-20',
   array['Cafe Hopping','Local Food Tasting','City Walk'], 'Kyoto, Japan', 'F4B183', 6, null),

  ('Mateo', 32, 'man', 'everyone', 'Buenos Aires', 'Will trade asado tips for your favourite hiking trail.',
   'Torres del Paine', 'Chile', '2026-12-03', '2026-12-10',
   array['Hiking','Kayaking','Split Car Rental'], 'Patagonia, Chile', '9CC3DE', 5, 7),

  ('Lena', 27, 'woman', 'everyone', 'Berlin', 'Museum by day, techno by night, croissant always.',
   'Tbilisi', 'Georgia', '2026-10-18', '2026-10-25',
   array['Museum Visit','Wine Tasting','Live Music'], 'Tbilisi, Georgia', 'C9A7D9', 4, null),

  ('Jonas', 19, 'man', 'everyone', 'Stockholm', 'First solo trip, looking for someone to split a kayak with.',
   'Lisbon', 'Portugal', '2027-01-08', '2027-01-15',
   array['Surfing','City Walk','Kayaking'], 'Lisbon, Portugal', 'E8C07D', 1, null),

  ('Sam', 25, 'nonbinary', 'everyone', 'Amsterdam', 'Will plan the route if you bring the snacks.',
   'Hanoi', 'Vietnam', '2027-02-02', '2027-02-12',
   array['Street Food','Motorbike Tour','Photography Buddy'], 'Ha Long Bay, Vietnam', '8CC7B5', 3, null),

  ('Priya', 31, 'woman', 'women', 'London', 'Sunrise hikes and long breakfasts, in that order.',
   'Marrakech', 'Morocco', '2027-03-05', '2027-03-12',
   array['Market Tour','Hammam','Desert Trip'], 'Marrakech, Morocco', 'E0A07A', 7, null);

-- Demo shells: after you sign up and create your profile,
-- replace 'YOUR NAME' with your profile name and run this part
-- to receive a few shells in the Buddy tab.
insert into public.shells (from_profile, to_profile, message)
select sender.id, me.id, v.msg
from public.profiles me,
     (values
        ('Lena',  'Your trip looks great. Want to plan something together?'),
        ('Aiko',  'I''d love to try a city walk with you.'),
        ('Mateo', 'Your trip caught my eye. Tell me more?')
     ) as v(sender_name, msg)
join public.profiles sender on sender.name = v.sender_name
where me.name = 'YOUR NAME';