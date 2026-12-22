SCHEDULE = """SELECT s.session_id, c.name, t.name, s.start_time, seats_left(s.session_id)
FROM session s JOIN class_type c ON c.type_id=s.type_id JOIN trainer t ON t.trainer_id=s.trainer_id
WHERE s.start_time>NOW() ORDER BY s.start_time LIMIT %s"""

MY_BOOKINGS = """SELECT s.session_id, c.name, s.start_time
FROM booking b JOIN session s ON s.session_id=b.session_id JOIN class_type c ON c.type_id=s.type_id
WHERE b.member_id=%s AND b.status='booked' AND s.start_time>NOW() ORDER BY s.start_time"""

POPULARITY = """SELECT c.name, COUNT(*) AS sessions, ROUND(100*SUM(x.taken)/SUM(s.capacity),1) AS fill_pct
FROM session s JOIN class_type c ON c.type_id=s.type_id
JOIN (SELECT s2.session_id, COUNT(b.member_id) AS taken FROM session s2
      LEFT JOIN booking b ON b.session_id=s2.session_id AND b.status='booked'
      GROUP BY s2.session_id) x ON x.session_id=s.session_id
WHERE s.start_time<=NOW() GROUP BY c.type_id, c.name ORDER BY fill_pct DESC"""

WORKLOAD = """SELECT t.name, COUNT(DISTINCT s.session_id) AS sessions, COUNT(b.member_id) AS bookings
FROM trainer t
LEFT JOIN session s ON s.trainer_id=t.trainer_id AND s.start_time BETWEEN NOW()-INTERVAL 30 DAY AND NOW()
LEFT JOIN booking b ON b.session_id=s.session_id AND b.status='booked'
GROUP BY t.trainer_id, t.name ORDER BY bookings DESC"""

INACTIVE = """SELECT m.member_id, m.name, m.email FROM member m
WHERE NOT EXISTS (SELECT 1 FROM booking b JOIN session s ON s.session_id=b.session_id
  WHERE b.member_id=m.member_id AND b.status='booked' AND s.start_time>=NOW()-INTERVAL 30 DAY)
ORDER BY m.member_id"""
