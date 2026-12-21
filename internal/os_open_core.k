namespace os_open_core;

import std;

// 1=https, 2=http, 3=mailto, 4=file, 0=disallowed
inline fn classify_scheme(uri: const u8[:]) -> i64 {
    if uri.len > 8 && uri[0..8] == "https://" { return 1; }
    if uri.len > 7 && uri[0..7] == "http://" { return 2; }
    if uri.len > 7 && uri[0..7] == "mailto:" { return 3; }
    if uri.len > 7 && uri[0..7] == "file://" { return 4; }
    return 0;
}
