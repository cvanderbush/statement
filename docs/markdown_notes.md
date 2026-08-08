# Markdown Notes

In VS Code  
Ctrl-Shift-V => toggle between raw markdown and rendered Preview  
Ctrl-K V => open Preview to the side

## Project Notes

## TODO

- [✅] Create database schema
- [ ] Build FastAPI endpoints
- [ ] Create HTML page
- [ ] Connect JavaScript fetch()

## API

### GET /users

Returns:

```json
{
  "user_id": 1,
  "name": "Alice"
}
```

## Ideas

- Add pagination
- Add authentication

## Links

Not sure why, but proper handling of bare urls includes putting angle brackets around them.

If you don't want the url to be active, enclose it in backticks

- <https://developer.mozilla.org/>
- `https://fastapi.tiangolo.com/`

## Tables

| Header 1 | Header 2 | Header 3 |
| -------- | -------- | -------- |
| Row 1    | Value    | 123      |
| Row 2    | Value    | 456      |

Spacing doesn't matter inside the md, still  
Prettier will autoformat on save
: specifies column alignment

| Left | Center | Right |
| :--- | :----: | ----: |
| Alex | Bruce  |  Carl |
| 1000 |   20   |  3000 |

| Feature        | Status         | Notes        |
| -------------- | -------------- | ------------ |
| FastAPI API    | ✅ Done        | CRUD working |
| SQLite         | ✅ Done        | SQLAlchemy   |
| Frontend       | 🚧 In Progress | Basic HTML   |
| Authentication | ❌ Not Started | JWT later    |

## Status Icons

## Here are some good options

| Status      | Emoji | Comments                              |
| ----------- | ----- | ------------------------------------- |
| Not Started | ⬜    | Simple, empty box. My favorite.       |
| Not Started | ⚪    | Empty circle. Clean and unobtrusive.  |
| Not Started | ⏳    | Waiting to begin or queued.           |
| Not Started | 📋    | Planned but not yet started.          |
| Not Started | 💤    | Low priority or on hold.              |
| In Progress | 🚧    | Very common for work in progress.     |
| In Progress | 🔄    | Actively being worked on.             |
| Done        | ✅    | Standard and instantly recognizable.  |
| Blocked     | ❌    | Good choice if it means blocked.      |
| Blocked     | 🚫    | Also a good blocker symbol.           |
| Waiting     | ⏸️    | Waiting on someone or something else. |
| Deferred    | ⏭️    | Intentionally postponed.              |

## Recommended Status Set

| Status      | Emoji |
| ----------- | ----- |
| Not Started | ⬜    |
| In Progress | 🚧    |
| Waiting     | ⏸️    |
| Blocked     | ❌    |
| Complete    | ✅    |

## Example TODO

- [x] Design database schema ✅
- [x] Create SQLAlchemy models ✅
- [ ] Build user API 🚧
- [ ] Add authentication ⬜
- [ ] Deploy to AWS ⏸️
- [ ] Refactor API routing ❌

## Project Directory Structure

-L indicates how many levels down to expand  
-I means don't include

```bash
carl@Carls-Envy:~$ tree projects/fastapi-js/ -L 3 -I "__pycache__|.git"

projects/fastapi-js/
├── app
│   ├── __init__.py
│   └── main.py
├── app.db
├── db_connect.py
├── db_operations.py
├── models.py
├── requirements.txt
├── scratch.ipynb
└── web
    ├── css_demo.html
    ├── fonts
    │   ├── BngMUXZYTXPIvIBgJJSb6ufN5qU.woff2
    │   ├── ClashDisplay-Variable.woff2
    │   ├── UcCm3FwrK3iLTcvnUwQT9g.woff2
    │   ├── UcCo3FwrK3iLTcviYwY.woff2
    │   ├── u-4r0qyriQwlOrhSvowK_l5-eTxCVw8XP0LuKH2Gy9thlrXC.woff2
    │   └── u-4t0qyriQwlOrhSvowK_l5UcA6ht3ZEqezpPbXEE55RlA.woff2
    ├── fonts.css
    ├── index.html
    ├── script.js
    └── style.css
```
