import mysql.connector
import config
from mysql.connector import Error

conn=None
cur=None

try:
 conn=mysql.connector.connect(
host=config.DB_HOST,
user=config.DB_USER,
password=config.DB_PASSWORD,
database=config.DB_NAME
)

 cur=conn.cursor()

#SELECT QUERIES
#QUERY 1. (Getting the names and ids ,departments of doctors)

 cur.execute("SELECT NAME, D_ID FROM Doctor WHERE DEPT_NAME ='Surgery'")
 print( f"{'NAME':<15}{'D_ID'}")
 for row in cur.fetchall():
  print(f"{row[0]:<15}{row[1]}")
 print()

#QUERY FOR LOCATING THE DOCTOR'S DEPT BUILDINGS

 cur.execute("""SELECT d.DEPT_NAME, b.BUILDING_ID FROM Doctor d
             JOIN Department b ON b.DEPT_NAME = d.DEPT_NAME """)
 print(f"{'DEPT_NAME':<20}{'BUILDING_ID'}")
 for row in cur.fetchall():
  print(f"{row[0]:<20}{row[1]}")
 print()

#INSERTING SOMETHING

#cur.execute("""INSERT INTO Patient (P_ID,F_NAME,L_NAME,CONTACT) #VALUES("23045","DAVID","FRED","+905432230587")""")
#conn.commit()
#print("Patient added")

#UPDATE SOMETHING
 cur.execute("""UPDATE ON_DUTY
               SET Start_Time ='10:00:00', End_Time ='18:00:00'
               WHERE D_ID ='131059'""")
 conn.commit()
 print("Duty Time changed")
 print()

#DELETE SOMETHING
 cur.execute("DELETE  FROM Appointments WHERE ID ='APT600'")
 conn.commit()
 print("successfully deleted")
 print(cur.rowcount, "row(s) deleted")
 print()

#TAKING USER INPUT
 patient_id=input("Enter patient_id: ")
 cur.execute("SELECT *FROM Patient WHERE P_ID =%s",(patient_id,))
 for row in cur.fetchall():
  print(row)
except Error as e:
    print("Database error:", e)
    if conn is not None:
        conn.rollback()
else:
    print("All operations completed with no errors")

finally:
    if cur is not None:
        cur.close()
    if conn is not None:
        conn.close()

