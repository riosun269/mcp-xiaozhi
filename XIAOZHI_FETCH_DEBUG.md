# Debug Xiaozhi Cube Gọi %fetch_fetch

## Vấn đề
Khi Xiaozhi cube gọi `%fetch_fetch`, báo không truy cập được.

## Nguyên nhân có thể

### 1. Tool Name Format Không Đúng

Xiaozhi có thể đang gọi tool với format:
- `%fetch_fetch` (với underscore)
- Nhưng tool thực tế là: `fetch-fetch` hoặc `fetch`

### 2. Server Fetch Chưa Online

Kiểm tra trong MCPHub:
1. Vào **Servers** page
2. Tìm server `fetch`
3. Kiểm tra status - phải là **"Online"** (màu xanh)
4. Nếu "Offline" (màu đỏ), click "Edit" và check lại config

### 3. Tool Chưa Được Enable

1. Vào **Servers** → Click vào server `fetch`
2. Xem list các tools
3. Đảm bảo tool `fetch` có checkbox được tick ✅

### 4. Xiaozhi Endpoint Chưa Config Đúng

1. Vào **Xiaozhi Endpoints** page
2. Kiểm tra endpoint của bạn
3. Đảm bảo:
   - Status: **Connected** (màu xanh)
   - Group ID: Có thể để trống hoặc set group cụ thể
   - Enabled: Phải được tick ✅

## Cách Debug

### Bước 1: Kiểm tra Railway Logs

Tìm trong Railway logs dòng:
```
小智端点 [tên endpoint] 调用工具: fetch_fetch
```

Sau đó xem có error gì:
```
[fetch] Starting server with command: uvx mcp-server-fetch
[fetch] Process spawned with PID: xxxxx
```

### Bước 2: Kiểm tra Tool Name

List tất cả tools của server fetch:

1. Vào MCPHub → **Servers**
2. Click vào server **fetch**
3. Xem tab **Tools**
4. Note lại **exact tool name** (có thể là `fetch`, `fetch_url`, `fetch_content`, etc.)

### Bước 3: Test Tool Trực Tiếp

Trong MCPHub UI:
1. Vào **Servers** → **fetch**
2. Click vào một tool
3. Click "Test Tool" hoặc "Call Tool"
4. Xem có work không

## Solutions

### Solution 1: Đảm bảo Server Fetch Online

```json
{
  "name": "fetch",
  "command": "uvx",
  "args": ["mcp-server-fetch"],
  "enabled": true
}
```

Kiểm tra:
- ✅ Server status: **Online**
- ✅ Enabled: **Yes**
- ✅ Tools count: > 0

### Solution 2: Kiểm tra Tool Name Format

Xiaozhi có thể cần format khác:

**Nếu tool name là `fetch`:**
- Xiaozhi gọi: `%fetch_fetch` ❌
- Nên gọi: `%fetch` ✅

**Nếu server name là `fetch` và tool name là `fetch`:**
- Format đúng: `fetch-fetch` (với dấu gạch ngang)
- Xiaozhi parse: `fetch` (server) + `fetch` (tool)

### Solution 3: Check Group Routing

Nếu Xiaozhi endpoint có Group ID:
1. Đảm bảo server `fetch` được assign vào group đó
2. Vào **Groups** page
3. Tìm group của endpoint
4. Đảm bảo server `fetch` có trong list

### Solution 4: Check Smart Routing

Nếu dùng Smart Routing (`$smart` group):
1. Vào **Settings**
2. Kiểm tra **Smart Routing** có enabled không
3. Nếu enabled, Xiaozhi sẽ dùng `search_tools` và `call_tool`

## Tool Name Mapping

Theo code, khi Xiaozhi gọi tool với format `server-tool`:

```javascript
// Nếu toolName là "fetch-fetch"
const parts = toolName.split('-');
serverName = parts[0];  // "fetch"
toolName = parts[1];     // "fetch"
```

Vậy format đúng là:
- **Server name:** `fetch`
- **Tool name:** `fetch` (hoặc tool cụ thể như `fetch_url`)
- **Xiaozhi gọi:** `%fetch-fetch` (dấu gạch ngang, không phải underscore)

## Quick Fix

### Fix 1: Đổi Format Trong Xiaozhi

Thay vì:
```
%fetch_fetch
```

Thử:
```
%fetch-fetch
```

Hoặc nếu biết tool name chính xác:
```
%fetch-[tool_name]
```

### Fix 2: Check Exact Tool Names

Chạy trong Railway logs hoặc MCPHub:
1. List tools của server fetch
2. Xem exact names (có thể là: `fetch`, `fetch_url`, `get_content`, etc.)
3. Gọi đúng tên: `%fetch-[exact_tool_name]`

### Fix 3: Use Smart Routing

Nếu enable Smart Routing:
1. Xiaozhi không cần biết server name
2. Chỉ cần gọi: `%search_tools` để tìm tool
3. Sau đó: `%call_tool` để execute

## Expected Behavior

Khi gọi thành công, Railway logs sẽ show:

```
小智端点 [endpoint_name] 调用工具: fetch-fetch
[DEBUG] handleCallToolRequest - extra.server: fetch, toolName: fetch-fetch
[DEBUG] getServerByName(fetch) returned: fetch
[fetch] Calling tool: fetch with args: {...}
```

## Troubleshooting Checklist

- [ ] Server `fetch` status = **Online**
- [ ] Server `fetch` enabled = **Yes**
- [ ] Xiaozhi endpoint status = **Connected**
- [ ] Tool name format = `fetch-[tool_name]` (dấu gạch ngang)
- [ ] Group routing configured correctly
- [ ] Check Railway logs for actual error message

## Get Help

Nếu vẫn lỗi, share:
1. Railway logs khi gọi tool (dòng có "小智端点" và error)
2. Screenshot MCPHub Servers page (showing fetch server status)
3. Screenshot Xiaozhi Endpoints page (showing endpoint status)
4. Exact command Xiaozhi đang gọi (e.g., `%fetch_fetch` hay `%fetch-fetch`)
