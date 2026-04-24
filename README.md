# Clinic Check-In Log App

## Business Idea
A mobile app for clinics to log patient visits with photo proof, location, and patient details.

## Features
- Capture/pick photos from camera or gallery
- Get real GPS location
- Save to Firebase Firestore
- Upload photos to Firebase Storage
- Delete check-in records

## Firestore Collection
**Collection Name:** `clinic_visits`

**Fields:**
- businessName (text)
- note (text)
- queueStatus (text)
- patientType (text)
- createdAt (timestamp)
- photoUrl (string)
- lat (number)
- lng (number)
- createdBy (string)
- proofLabel (string)

## How to Run
1. Clone repo
2. Run `flutter pub get`
3. Run `flutter run`
4. Select Android emulator when prompted

## Screenshots
1. Log List - Shows all check-ins
2. Add Screen - Form with photo and location
3. Firestore Document - Shows saved data
4. Firebase Storage - Shows uploaded image