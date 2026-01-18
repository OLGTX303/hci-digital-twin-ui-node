const path = require("path");
const fs = require("fs");
const express = require("express");
const layouts = require("express-ejs-layouts");
const db = require("./db");

const app = express();
const PORT = process.env.PORT || 114514;

app.set("view engine", "ejs");
app.set("views", path.join(__dirname, "views"));
app.use(layouts);
app.set("layout", "layout");

app.use(express.static(path.join(__dirname, "public")));
app.use("/three", express.static(path.join(__dirname, "public", "three")));
app.use("/3dmodel", express.static(path.join(__dirname, "3dmodel")));
app.use("/floorplan", express.static(path.join(__dirname, "floorplan")));
app.use(express.urlencoded({ extended: true }));
app.use(express.json({ limit: "1mb" }));

// Central menu definition (English only)
const MENU = [
  {
    section: "MAIN",
    items: [
      { key: "dashboard", label: "Dashboard", icon: "fa-solid fa-gauge", href: "/access/dashboard" },
      { key: "energyModel", label: "Energy Model", icon: "fa-solid fa-bolt", href: "/energy-model" },
    ],
  },
  {
    section: "MANAGEMENT",
    items: [
      {
        key: "personnel",
        label: "Personnel Management",
        icon: "fa-solid fa-users",
        children: [
          { key: "members", label: "Members", href: "/personnel/members" },
          { key: "visitors", label: "Visitors", href: "/personnel/visitors" },
          { key: "blacklist", label: "Blacklist", href: "/personnel/blacklist" },
          { key: "imageSearch", label: "Search by Image", href: "/personnel/image-search" },
        ],
      },
      { key: "devices", label: "Device Management", icon: "fa-solid fa-microchip", href: "/devices" },
      {
        key: "tasks",
        label: "Task Management",
        icon: "fa-solid fa-list-check",
        children: [
          { key: "syncTasks", label: "Sync Tasks", href: "/tasks/sync" },
          { key: "timePlans", label: "Time Schedule", href: "/tasks/time-schedule" },
        ],
      },
      { key: "recognition", label: "Recognition Records", icon: "fa-solid fa-id-card-clip", href: "/recognition-records" },
    ],
  },
  {
    section: "NOTIFICATIONS",
    items: [
      {
        key: "events",
        label: "Event Notifications",
        icon: "fa-solid fa-bell",
        children: [
          { key: "deviceAlerts", label: "Device Alerts", href: "/events/device-alerts" },
        ],
      },
    ],
  },
  {
    section: "RESOURCES",
    items: [
      {
        key: "open",
        label: "Open Resources",
        icon: "fa-solid fa-share-nodes",
        children: [
          { key: "casting", label: "Screen Casting Management", href: "/resources/screen-casting" },
        ],
      },
    ],
  },
  {
    section: "ANALYTICS",
    items: [
      {
        key: "dataBoard",
        label: "Data Dashboard",
        icon: "fa-solid fa-chart-line",
        children: [
          {
            key: "accessData",
            label: "Access Data",
            href: "/data/access",
            children: [
              { key: "accessDataHome", label: "Access Data", href: "/data/access" },
              { key: "accessRecords", label: "Access Records", href: "/data/access-records" },
              { key: "checkpoints", label: "Checkpoints", href: "/data/checkpoints" },
            ],
          },
          {
            key: "attendanceData",
            label: "Attendance Data",
            href: "/data/attendance",
            children: [
              { key: "attDevices", label: "Attendance Devices", href: "/attendance/devices" },
              { key: "attOverview", label: "Attendance Overview", href: "/attendance/overview" },
              { key: "attRanking", label: "Attendance Ranking", href: "/attendance/ranking" },
            ],
          },
        ],
      },
    ],
  },
];

function resolveMode(req) {
  const modeParam = (req.query.mode || "").toLowerCase();
  if (modeParam === "access" || modeParam === "energy") return modeParam;
  const accessPrefixes = [
    "/access",
    "/personnel",
    "/devices",
    "/tasks",
    "/recognition-records",
    "/events",
    "/resources",
    "/data",
    "/attendance",
  ];
  if (accessPrefixes.some((prefix) => req.path.startsWith(prefix))) {
    return "access";
  }
  return "energy";
}

function renderPage(req, res, viewName, locals = {}) {
  const activePath = req.path;
  const mode = resolveMode(req);
  const role = (req.query.role || "manager").toLowerCase();
  const query = req.query.q || "";
  res.render(viewName, {
    ...locals,
    menu: MENU,
    activePath,
    role,
    query,
    queryParams: req.query,
    mode,
    pageTitle: locals.pageTitle || locals.title || "DUMU UI",
    layout: mode === "access" ? "layout-access" : "layout",
  });
}

function normalizePaging(value, fallback, min, max) {
  const num = Number.parseInt(value, 10);
  if (Number.isNaN(num)) return fallback;
  return Math.min(Math.max(num, min), max);
}

function buildQuery(base, params) {
  const query = new URLSearchParams();
  Object.entries(params).forEach(([key, val]) => {
    if (val === undefined || val === null || val === "") return;
    query.set(key, String(val));
  });
  const qs = query.toString();
  return qs ? `${base}?${qs}` : base;
}

function parseRoomBindings(text) {
  const bindings = {};
  text.split(/\r?\n/).forEach((line) => {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith("#")) return;
    const parts = trimmed.split(/=>|=|,/);
    if (parts.length < 2) return;
    const original = parts[0].trim();
    const roomId = parts[1].trim();
    if (original && roomId) bindings[original] = roomId;
  });
  return bindings;
}

function loadRoomBindings() {
  const filePath = path.join(__dirname, "bound", "room bound.txt");
  try {
    const raw = fs.readFileSync(filePath, "utf8");
    return parseRoomBindings(raw);
  } catch (error) {
    return {};
  }
}

function loadRoomOrder() {
  const filePath = path.join(__dirname, "bound", "room-order.txt");
  try {
    const raw = fs.readFileSync(filePath, "utf8");
    return raw
      .split(/\r?\n/)
      .map((line) => line.trim())
      .filter((line) => line && !line.startsWith("#"));
  } catch (error) {
    return [];
  }
}

async function getPersonnelPageData(kind, req) {
  const q = (req.query.q || "").trim();
  const group = (req.query.group || "").trim();
  const page = normalizePaging(req.query.page, 1, 1, 999);
  const pageSize = normalizePaging(req.query.pageSize, 10, 5, 50);
  const offset = (page - 1) * pageSize;

  let tableName = "members";
  let idField = "member_id";
  let groupTable = "member_groups";
  let groupJoin = "member_id";
  let codeField = "internal_num";
  let searchFields = ["name", "internal_num", "identity_card", "phone_num", "company"];

  if (kind === "visitors") {
    tableName = "visitors";
    idField = "guest_id";
    groupTable = "visitor_groups";
    groupJoin = "guest_id";
    codeField = "identity_card";
    searchFields = ["name", "identity_card", "phone_num", "company"];
  } else if (kind === "blacklist") {
    tableName = "blacklist";
    idField = "black_id";
    groupTable = "blacklist_groups";
    groupJoin = "black_id";
    codeField = "black_id";
    searchFields = ["name", "black_id", "person_id", "custom_person_id"];
  }

  const where = [];
  const params = [];
  if (q) {
    const like = `%${q}%`;
    const searchSql = searchFields.map((field) => `${tableName}.${field} LIKE ?`).join(" OR ");
    where.push(`(${searchSql})`);
    searchFields.forEach(() => params.push(like));
  }
  if (group) {
    where.push(`${groupTable}.group_name = ?`);
    params.push(group);
  }
  const whereSql = where.length ? `WHERE ${where.join(" AND ")}` : "";

  const rows = await db.query(
    `
    SELECT ${tableName}.${idField} AS id,
           ${tableName}.name,
           ${tableName}.${codeField} AS code,
           ${tableName}.avatar_path AS avatar,
           ${tableName}.show_avatar_path AS show_avatar,
           ${groupTable}.group_name AS group_name
    FROM ${tableName}
    LEFT JOIN ${groupTable} ON ${groupTable}.${groupJoin} = ${tableName}.${idField}
    ${whereSql}
    ORDER BY ${tableName}.create_time DESC
    LIMIT ? OFFSET ?
    `,
    [...params, pageSize, offset]
  );

  const countRows = await db.query(
    `
    SELECT COUNT(*) AS total
    FROM ${tableName}
    LEFT JOIN ${groupTable} ON ${groupTable}.${groupJoin} = ${tableName}.${idField}
    ${whereSql}
    `,
    params
  );
  const total = countRows.length ? countRows[0].total : 0;

  const groups = await db.query(
    `
    SELECT group_name, COUNT(*) AS total
    FROM ${groupTable}
    WHERE group_name IS NOT NULL AND group_name != ''
    GROUP BY group_name
    ORDER BY total DESC, group_name ASC
    `
  );

  return {
    rows,
    groups,
    total,
    page,
    pageSize,
    q,
    group,
    queryBuilder: (base, extra = {}) =>
      buildQuery(base, { q, group, page, pageSize, ...extra }),
  };
}

// Routes
app.get("/", (req, res) =>
  renderPage(req, res, "pages/dashboard", {
    title: "Dashboard",
    pageTitle: "Dashboard",
    roomBindings: loadRoomBindings(),
    roomOrder: loadRoomOrder(),
  })
);
app.get("/access/dashboard", (req, res) =>
  renderPage(req, res, "pages/access-dashboard", {
    title: "Dashboard",
    pageTitle: "Dashboard",
    roomBindings: loadRoomBindings(),
    roomOrder: loadRoomOrder(),
  })
);
app.get("/floor", (req, res) =>
  renderPage(req, res, "pages/floor", {
    title: "Floor",
    pageTitle: "Floor View",
    roomBindings: loadRoomBindings(),
    roomOrder: loadRoomOrder(),
  })
);
app.get("/room", (req, res) => renderPage(req, res, "pages/room", { title: "Room", pageTitle: "Room Detail" }));
app.get("/alerts", (req, res) => renderPage(req, res, "pages/alerts", { title: "Alerts", pageTitle: "Alerts" }));
app.get("/maintenance", (req, res) => renderPage(req, res, "pages/maintenance", { title: "Maintenance", pageTitle: "Maintenance" }));
app.get("/analytics", (req, res) => renderPage(req, res, "pages/analytics", { title: "Analytics", pageTitle: "Analytics" }));
app.get("/simulation", (req, res) => renderPage(req, res, "pages/simulation", { title: "Simulation", pageTitle: "Simulation" }));
app.get("/equipment", (req, res) => renderPage(req, res, "pages/equipment", { title: "Equipment", pageTitle: "Equipment" }));
app.get("/reports", (req, res) =>
  renderPage(req, res, "pages/reports", {
    title: "Reports",
    pageTitle: "Reports",
    roomBindings: loadRoomBindings(),
    roomOrder: loadRoomOrder(),
  })
);
app.get("/settings", (req, res) => renderPage(req, res, "pages/settings", { title: "Settings", pageTitle: "Settings" }));
app.get("/map-editor", (req, res) => renderPage(req, res, "pages/map-editor", { title: "Map Editor", pageTitle: "Map Editor" }));
app.get("/customization", (req, res) => renderPage(req, res, "pages/customization", { title: "Customization", pageTitle: "Customization" }));

// Personnel
app.get("/personnel/members", async (req, res) => {
  try {
    const data = await getPersonnelPageData("members", req);
    renderPage(req, res, "pages/table", { title: "Members", pageKey: "members", ...data });
  } catch (error) {
    console.error("Failed to load members", error);
    renderPage(req, res, "pages/table", { title: "Members", pageKey: "members", rows: [], groups: [], total: 0, page: 1, pageSize: 10, q: "", group: "", queryBuilder: (base) => base, error: "Failed to load members" });
  }
});
app.get("/personnel/visitors", async (req, res) => {
  try {
    const data = await getPersonnelPageData("visitors", req);
    renderPage(req, res, "pages/table", { title: "Visitors", pageKey: "visitors", ...data });
  } catch (error) {
    console.error("Failed to load visitors", error);
    renderPage(req, res, "pages/table", { title: "Visitors", pageKey: "visitors", rows: [], groups: [], total: 0, page: 1, pageSize: 10, q: "", group: "", queryBuilder: (base) => base, error: "Failed to load visitors" });
  }
});
app.get("/personnel/blacklist", async (req, res) => {
  try {
    const data = await getPersonnelPageData("blacklist", req);
    renderPage(req, res, "pages/table", { title: "Blacklist", pageKey: "blacklist", ...data });
  } catch (error) {
    console.error("Failed to load blacklist", error);
    renderPage(req, res, "pages/table", { title: "Blacklist", pageKey: "blacklist", rows: [], groups: [], total: 0, page: 1, pageSize: 10, q: "", group: "", queryBuilder: (base) => base, error: "Failed to load blacklist" });
  }
});
app.get("/personnel/image-search", (req, res) => renderPage(req, res, "pages/imageSearch", { title: "Search by Image" }));

// API endpoints
app.get("/api/members", async (req, res) => {
  try {
    const data = await getPersonnelPageData("members", req);
    res.json({ ok: true, ...data });
  } catch (error) {
    console.error("API members error", error);
    res.status(500).json({ ok: false, error: "Failed to load members" });
  }
});
app.get("/api/visitors", async (req, res) => {
  try {
    const data = await getPersonnelPageData("visitors", req);
    res.json({ ok: true, ...data });
  } catch (error) {
    console.error("API visitors error", error);
    res.status(500).json({ ok: false, error: "Failed to load visitors" });
  }
});
app.get("/api/blacklist", async (req, res) => {
  try {
    const data = await getPersonnelPageData("blacklist", req);
    res.json({ ok: true, ...data });
  } catch (error) {
    console.error("API blacklist error", error);
    res.status(500).json({ ok: false, error: "Failed to load blacklist" });
  }
});

// Devices
app.get("/devices", (req, res) => renderPage(req, res, "pages/devices", { title: "Device Management" }));

// Tasks
app.get("/tasks/sync", (req, res) => renderPage(req, res, "pages/tasksSync", { title: "Sync Tasks" }));
app.get("/tasks/time-schedule", (req, res) => renderPage(req, res, "pages/timeSchedule", { title: "Time Schedule" }));

// Recognition
app.get("/recognition-records", (req, res) => renderPage(req, res, "pages/recognition", { title: "Recognition Records" }));

// Events
app.get("/events/device-alerts", (req, res) => renderPage(req, res, "pages/deviceAlerts", { title: "Device Alerts" }));

// Resources
app.get("/resources/screen-casting", (req, res) => renderPage(req, res, "pages/screenCasting", { title: "Screen Casting Management" }));

// Data board
app.get("/data/access", (req, res) => renderPage(req, res, "pages/accessData", { title: "Access Data" }));
app.get("/data/access-records", (req, res) => renderPage(req, res, "pages/accessRecords", { title: "Access Records" }));
app.get("/data/checkpoints", (req, res) => renderPage(req, res, "pages/checkpoints", { title: "Checkpoints" }));

// Attendance
app.get("/attendance/devices", (req, res) => renderPage(req, res, "pages/attendanceDevices", { title: "Attendance Devices" }));
app.get("/attendance/overview", (req, res) => renderPage(req, res, "pages/attendanceOverview", { title: "Attendance Overview" }));
app.get("/attendance/ranking", (req, res) => renderPage(req, res, "pages/attendanceRanking", { title: "Attendance Ranking" }));
app.get("/energy-model", (req, res) => renderPage(req, res, "pages/energyModel", { title: "Energy Model" }));

app.post("/api/room-bindings", (req, res) => {
  const { bindings } = req.body || {};
  if (!bindings || typeof bindings !== "object") {
    return res.status(400).json({ ok: false, error: "Invalid bindings payload." });
  }
  const entries = Object.entries(bindings)
    .map(([key, value]) => [String(key).trim(), String(value).trim()])
    .filter(([key, value]) => key && value);
  if (!entries.length) {
    return res.status(400).json({ ok: false, error: "No bindings provided." });
  }
  const filePath = path.join(__dirname, "bound", "room bound.txt");
  const lines = entries.map(([key, value]) => `${key}=${value}`);
  fs.writeFileSync(filePath, lines.join("\n"), "utf8");
  return res.json({ ok: true, count: entries.length });
});

app.use((req, res) => {
  res.status(404);
  renderPage(req, res, "pages/404", { title: "Not Found" });
});

app.listen(PORT, () => console.log(`DUMU UI running at http://localhost:${PORT}`));
