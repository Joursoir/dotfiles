# Joplin REST API Reference

Base URL: `http://localhost:${JOPLIN_PORT:-41184}`
All endpoints require `?token=$JOPLIN_TOKEN` query parameter.

---

## Notes

### List notes
```
GET /notes?fields=id,title,body,parent_id,updated_time&order_by=updated_time&order_dir=DESC&limit=10&page=1&token=$JOPLIN_TOKEN
```

### Get note
```
GET /notes/:id?fields=id,title,body,parent_id,is_todo,todo_completed,updated_time&token=$JOPLIN_TOKEN
```

### Create note
```
POST /notes?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "title": "Note Title",
  "body": "Markdown content",
  "parent_id": "notebook_id",
  "is_todo": 0,
  "tags": "tag1,tag2",
  "markup_language": 1
}
```
- `parent_id`: Notebook ID (optional, defaults to active notebook)
- `is_todo`: 0 for note, 1 for todo
- `tags`: Comma-separated tag titles (creates tags if they don't exist)
- `markup_language`: 1 for Markdown (default), 2 for HTML

### Update note
```
PUT /notes/:id?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "title": "Updated Title",
  "body": "Updated content"
}
```

### Delete note
```
DELETE /notes/:id?token=$JOPLIN_TOKEN
```

### List note's tags
```
GET /notes/:id/tags?token=$JOPLIN_TOKEN&fields=id,title
```

### List note's resources
```
GET /notes/:id/resources?token=$JOPLIN_TOKEN&fields=id,title,mime,filename,size
```

---

## Notebooks (Folders)

### List notebooks
```
GET /folders?token=$JOPLIN_TOKEN&fields=id,title,parent_id
```

### Get notebook
```
GET /folders/:id?token=$JOPLIN_TOKEN
```

### Get notes in notebook
```
GET /folders/:id/notes?token=$JOPLIN_TOKEN&fields=id,title,updated_time&order_by=updated_time&order_dir=DESC
```

### Create notebook
```
POST /folders?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "title": "Notebook Name",
  "parent_id": "parent_notebook_id"
}
```
- `parent_id`: Optional, for creating sub-notebooks

### Update notebook
```
PUT /folders/:id?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "title": "Renamed Notebook"
}
```

### Delete notebook
```
DELETE /folders/:id?token=$JOPLIN_TOKEN
```
**Warning**: Deleting a notebook deletes all notes inside it.

---

## Tags

### List tags
```
GET /tags?token=$JOPLIN_TOKEN&fields=id,title
```

### Get tag
```
GET /tags/:id?token=$JOPLIN_TOKEN
```

### Create tag
```
POST /tags?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "title": "tag-name"
}
```

### Update tag
```
PUT /tags/:id?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "title": "new-tag-name"
}
```

### Delete tag
```
DELETE /tags/:id?token=$JOPLIN_TOKEN
```

### List notes with tag
```
GET /tags/:id/notes?token=$JOPLIN_TOKEN&fields=id,title,updated_time
```

### Add tag to note
```
POST /tags/:tag_id/notes?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "id": "note_id"
}
```

### Remove tag from note
```
DELETE /tags/:tag_id/notes/:note_id?token=$JOPLIN_TOKEN
```

---

## Resources (Attachments)

### List resources
```
GET /resources?token=$JOPLIN_TOKEN&fields=id,title,mime,filename,size&order_by=updated_time&order_dir=DESC
```

### Get resource metadata
```
GET /resources/:id?token=$JOPLIN_TOKEN&fields=id,title,mime,filename,size
```

### Download resource file
```
GET /resources/:id/file?token=$JOPLIN_TOKEN
```

### Upload resource
```
POST /resources?token=$JOPLIN_TOKEN
Content-Type: multipart/form-data

curl -F "data=@/path/to/file.pdf" -F "props={\"title\":\"My File\"}" \
  "http://localhost:${JOPLIN_PORT:-41184}/resources?token=$JOPLIN_TOKEN"
```

### Update resource metadata
```
PUT /resources/:id?token=$JOPLIN_TOKEN
Content-Type: application/json

{
  "title": "New Resource Title"
}
```

### Delete resource
```
DELETE /resources/:id?token=$JOPLIN_TOKEN
```

### Linking resources in notes
To embed a resource in a note body, use:
- Image: `![alt text](:/${resource_id})`
- File: `[file name](:/${resource_id})`

---

## Search

### Search notes
```
GET /search?query=SEARCH_TERMS&token=$JOPLIN_TOKEN&fields=id,title,body,parent_id,updated_time&limit=20
```

### Search operators
- Basic text: `query=meeting notes`
- Title only: `query=title:meeting`
- In notebook: `query=notebook:Work meeting`
- By tag: `query=tag:important`
- Todo items: `query=type:todo`
- Any/all: `query=any:1 cat dog` (matches either), default is all words must match
- Wildcard: `query=meet*`
- Phrase: `query="exact phrase"`
- Created/updated: `query=created:20240101` or `query=updated:20240601`
- Combine: `query=title:meeting notebook:Work tag:important`

### Search type parameter
Add `&type=folder` to search notebooks, `&type=tag` to search tags. Default searches notes.

---

## Pagination

All list endpoints return:
```json
{
  "items": [...],
  "has_more": true
}
```

Parameters:
- `page`: Page number (starts at 1)
- `limit`: Items per page (max 100, default 100)
- `order_by`: Field to sort by
- `order_dir`: `ASC` or `DESC`

Loop pages while `has_more === true`.
