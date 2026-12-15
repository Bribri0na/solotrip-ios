-- Demo data for testing. Don't run this on the real app.
-- These travellers are fake: they have no login.
-- First upload demo1.jpeg to demo19.jpeg into photos/demo,
-- and replace YOUR-PROJECT-ID near the bottom.
-- Photos: Unsplash.


insert into public.profiles
  (name, gender, visible_to, only_see_women, is_adult, base_city, tagline,
   trip_city, trip_country, trip_start, trip_end, activities,
   photo_caption, photo_color, verified_trips, vouches, photo_urls)
values
  ('Aiko', 'woman', 'women', false, true, 'Osaka', 'Slow mornings, fast trains, and one more ramen shop.',
   'Seoul', 'South Korea', '2026-11-12', '2026-11-20', array['Cafe Hopping','Local Food Tasting','City Walk'],
   'Kyoto, Japan', 'F4B183', 6, null, array['demo1.jpeg','demo2.jpeg','demo3.jpeg','demo4.jpeg']),

  ('Mateo', 'man', 'everyone', false, true, 'Buenos Aires', 'Will trade asado tips for your favourite hiking trail.',
   'Torres del Paine', 'Chile', '2026-12-03', '2026-12-10', array['Hiking','Kayaking','Split Car Rental'],
   'Patagonia, Chile', '9CC3DE', 5, 7, array['demo5.jpeg','demo6.jpeg','demo7.jpeg']),

  ('Lena', 'woman', 'everyone', false, true, 'Berlin', 'Museum by day, techno by night, croissant always.',
   'Tbilisi', 'Georgia', '2026-10-18', '2026-10-25', array['Museum Visit','Wine Tasting','Live Music'],
   'Tbilisi, Georgia', 'C9A7D9', 4, null, array['demo8.jpeg','demo9.jpeg','demo10.jpeg']),

  ('Jonas', 'man', 'everyone', false, true, 'Stockholm', 'First solo trip, looking for someone to split a kayak with.',
   'Lisbon', 'Portugal', '2027-01-08', '2027-01-15', array['Surfing','City Walk','Kayaking'],
   'Lisbon, Portugal', 'E8C07D', 1, null, array['demo11.jpeg','demo12.jpeg','demo13.jpeg']),

  ('Sam', 'nonbinary', 'everyone', false, true, 'Amsterdam', 'Will plan the route if you bring the snacks.',
   'Hanoi', 'Vietnam', '2027-02-02', '2027-02-12', array['Street Food','Motorbike Tour','Photography Buddy'],
   'Ha Long Bay, Vietnam', '8CC7B5', 3, null, array['demo14.jpeg','demo15.jpeg','demo16.jpeg']),

  ('Priya', 'woman', 'women', true, true, 'London', 'Sunrise hikes and long breakfasts, in that order.',
   'Marrakech', 'Morocco', '2027-03-05', '2027-03-12', array['Market Tour','Hammam','Desert Trip'],
   'Marrakech, Morocco', 'E0A07A', 7, null, array['demo17.jpeg','demo18.jpeg','demo19.jpeg']),

  ('Maja', 'woman', 'women', false, true, 'Stockholm', 'Fika first, then we can talk about mountains.',
   'Bergen', 'Norway', '2027-01-20', '2027-01-26', array['Hiking','Cafe Hopping','Photography Buddy'],
   'Bergen, Norway', 'A7C4D9', 3, null, array['demo2.jpeg','demo8.jpeg']),

  ('Chloé', 'woman', 'everyone', false, true, 'Paris', 'Looking for someone to get lost in a market with.',
   'Mexico City', 'Mexico', '2027-02-10', '2027-02-18', array['Market Tour','Street Food','Museum Visit'],
   'Mexico City, Mexico', 'F2B8A0', 2, null, array['demo5.jpeg','demo12.jpeg']),

  ('Hana', 'woman', 'everyone', false, true, 'Seoul', 'Night markets, karaoke, zero plans.',
   'Bangkok', 'Thailand', '2027-01-05', '2027-01-12', array['Street Food','Live Music','City Walk'],
   'Bangkok, Thailand', 'F7D27A', 4, null, array['demo14.jpeg','demo3.jpeg']),

  ('Sofia', 'woman', 'women', false, true, 'Madrid', 'Sunsets, tapas and a good book on the beach.',
   'Bali', 'Indonesia', '2027-03-01', '2027-03-14', array['Surfing','Yoga','Beach Day'],
   'Bali, Indonesia', 'E6B89C', 5, null, array['demo16.jpeg','demo9.jpeg']),

  ('Noah', 'man', 'everyone', false, true, 'Copenhagen', 'Happy to share a rental car and the playlist.',
   'Reykjavik', 'Iceland', '2027-02-14', '2027-02-21', array['Split Car Rental','Hiking','Hot Springs'],
   'Reykjavik, Iceland', '9FB8C8', 2, 4, array['demo6.jpeg','demo11.jpeg']),

  ('Leila', 'woman', 'everyone', false, true, 'Istanbul', 'Will find the best coffee in any city.',
   'Lisbon', 'Portugal', '2027-01-08', '2027-01-15', array['Cafe Hopping','City Walk','Vintage Markets'],
   'Lisbon, Portugal', 'D9A7B8', 3, null, array['demo13.jpeg','demo1.jpeg']),

  ('Kai', 'nonbinary', 'everyone', false, true, 'Sydney', 'Always down for a dive or a long hike.',
   'Queenstown', 'New Zealand', '2027-03-10', '2027-03-20', array['Hiking','Kayaking','Diving'],
   'Queenstown, New Zealand', '8CC7B5', 6, null, array['demo7.jpeg','demo15.jpeg']),

  ('Emma', 'woman', 'women', false, true, 'Oslo', 'First time in Asia, looking for a calm travel buddy.',
   'Kyoto', 'Japan', '2027-04-02', '2027-04-10', array['Temple Visit','Cafe Hopping','City Walk'],
   'Kyoto, Japan', 'F4B183', 1, null, array['demo4.jpeg','demo17.jpeg']);

-- Turn the photo file names into full public URLs
update public.profiles
set photo_urls = array(
  select 'https://YOUR-PROJECT-ID.supabase.co/storage/v1/object/public/photos/demo/' || f
  from unnest(photo_urls) as f
)
where user_id is null;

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