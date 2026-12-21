namespace os_open;

import std;
import .internal.os_open_core;

struct OpenReply {
    ok:        bool = false,
    rc:        i64  = 0,
    scheme_id: i64  = 0,
}

inline fn open_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "desktop opener unavailable"; }
    return "URI scheme blocked or malformed";
}

inline fn open_uri(opener_available: bool, uri: const u8[:]) -> OpenReply {
    if !opener_available {
        return OpenReply { ok: false, rc: 1, scheme_id: 0 };
    }
    let scheme = os_open_core::classify_scheme(uri);
    if scheme == 0 {
        return OpenReply { ok: false, rc: 2, scheme_id: 0 };
    }
    return OpenReply { ok: true, rc: 0, scheme_id: scheme };
}
