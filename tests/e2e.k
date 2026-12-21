import std;
import digest_sha3 from "..";

fn main() {
    let a = digest_sha3::sponge_hash(""); let b = digest_sha3::sponge_hash("abc");
    let empty: u8[32] = [167, 255, 198, 248, 191, 30, 215, 102, 81, 193, 71, 86, 160, 97, 214, 98, 245, 128, 255, 77, 228, 59, 73, 250, 130, 216, 10, 75, 128, 248, 67, 74]; let abc: u8[32] = [58, 152, 93, 167, 79, 226, 37, 178, 4, 92, 23, 45, 107, 211, 144, 189, 133, 95, 8, 110, 62, 157, 82, 91, 70, 191, 226, 69, 17, 67, 21, 50];
    assert(a[..] == empty[..] && b[..] == abc[..]);
    var h = digest_sha3::State { .. }; digest_sha3::update_hash(h, "a"); digest_sha3::update_hash(h, "bc");
    let c = digest_sha3::finish(h); assert(c[..] == abc[..]);
    var big300 = str(""); for i in 300 { big300.push((i % 251) as u8); }
    let d1 = digest_sha3::sponge_hash(big300);
    var h2 = digest_sha3::State { .. }; digest_sha3::update_hash(h2, big300[..50]); digest_sha3::update_hash(h2, big300[50..]);
    assert(d1[..] == digest_sha3::finish(h2)[..]);
    print("E2E OK");
}
