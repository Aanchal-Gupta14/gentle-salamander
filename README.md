# MediQueue - Hospital Emergency & Appointment Management
DSA mini project. Core data structure: **Binary Min-Heap (Priority Queue)**.

## Folder structure
```
MediQueue/
├── web/                  <- Web application (frontend + logic + database)
│   ├── index.html        page skeleton
│   ├── style.css         all design, light/dark theme
│   └── app.js            heap, login, roles, encryption, database, screens
├── mediqueue.bat         <- run from cmd: mediqueue web / mediqueue java
├── java/
│   └── HospitalQueue.java   same heap logic in Java (with aging)
└── README.md             this file
```

## How to run
**Using cmd (Windows):** open cmd inside the main `MediQueue` folder (type `cmd` in the folder address bar), then type:
`mediqueue web`  -> starts the web app and opens the browser at http://localhost:8000
`mediqueue java` -> compiles and runs the Java program
(`mediqueue` alone shows the help). Keep the cmd window open while using the web app.

**Web app:** open `web/index.html` in Chrome/Edge. If login does not work, run `python -m http.server 8000`
inside the `web` folder and open `http://localhost:8000`. Or upload the `web` folder to Netlify Drop.
First screen creates the Admin account (min 8 character password).

**Java:** `cd java`, then `javac HospitalQueue.java`, then `java HospitalQueue` (Java 14+).

## Where is what (for viva)
| Part | Where |
|---|---|
| Frontend (UI) | `style.css` + section "Views" in `app.js` |
| Backend logic | sections "Min-Heap", "State & access control", "Actions", "Crypto" in `app.js` |
| Database | section "IndexedDB" in `app.js` (stores: users, patients, logs) |
| DSA core | `class Heap` in `app.js` and `MinHeap` in `HospitalQueue.java` |

Tip: in VS Code press `Alt+Z` for word wrap and `Ctrl+F` to search a section name.

## How the heap works
- Array based complete binary tree. Parent of index i = (i-1)/2, children = 2i+1 and 2i+2.
- Patient with the smallest priority number (1 = Critical) stays at the root.
- **insert**: add at the end, move up while more urgent than parent. O(log n)
- **extractMin** (Call next): take root, move last element to root, move down. O(log n)
- **peek** (next patient): root. O(1)
- Tie-break: same priority -> earlier arrival goes first.

## Starvation problem and solution
If critical patients keep arriving, routine/appointment patients never get a turn (starvation).
Solution: **aging** (implemented in the Java file): every 20 minutes of waiting makes a patient one level
more urgent, then the heap is rebuilt in O(n). Other options: separate ER and OPD queues, or a quota
(1 appointment patient after every 4 critical ones).

## Security used
- HTTPS (Netlify/Claude hosting) for transport.
- Passwords: PBKDF2-SHA256, 200,000 rounds, random salt. Plain password is never stored.
- Patient records and audit logs: AES-256-GCM encrypted before saving.
- Data key is wrapped (locked) with each user's password-derived key.
- Role based access: Admin (all), Doctor (treat, export), Reception (register).
- 5 wrong attempts -> 1 minute lockout; auto-logout when idle; all inputs escaped (XSS protection).

## Limitations and future scope
- Data is stored in the browser (IndexedDB), not synced between devices.
- Future: Spring Boot backend + PostgreSQL, JWT login, aging in the web app, doctor-wise queues, SMS alerts.

## Viva questions
1. **Why heap?** Fast access to the most urgent patient, O(1) peek and O(log n) insert/remove.
2. **Why not a sorted array or linked list?** Insert is O(n) there.
3. **Heap vs BST?** Heap only needs the top element ordered, simpler and array based.
4. **What is starvation?** Low priority items never served. Fixed by aging.
5. **Time complexity of building a heap from n items?** O(n) with bottom-up heapify.
6. **Where is the database?** IndexedDB inside the browser, 3 stores.
7. **Why encrypt?** So stored patient data is unreadable without login.
8. **Why not store passwords directly?** Only a salted hash is stored; hashes cannot be reversed.
