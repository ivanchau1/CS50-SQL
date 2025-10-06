SELECT schools.name, graduation_rates.dropped FROM schools JOIN graduation_rates ON graduation_rates.school_id = schools.id ORDER BY graduation_rates.dropped DESC LIMIT 10;
