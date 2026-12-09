import Toybox.Lang;

module Rest {
    function remaining(rest, nowSec) {
        if (rest == null) {
            return 0;
        }
        var left = rest["at"] + rest["dur"] - nowSec;
        return left > 0 ? left : 0;
    }

    function overtime(rest, nowSec) {
        if (rest == null) {
            return 0;
        }
        var over = nowSec - rest["at"] - rest["dur"];
        return over > 0 ? over : 0;
    }

    // The API has no time for a set completed on the phone: it was completed after the last update the
    // watch saw (seenSec) and before this request was sent. Halfway through that window, at most one poll long.
    function phoneDoneAt(seenSec, sentSec, maxGap) {
        if (seenSec == null || seenSec > sentSec) {
            return sentSec;
        }
        var gap = sentSec - seenSec;
        return sentSec - (gap < maxGap ? gap : maxGap) / 2;
    }

    function clock(seconds) {
        return (seconds / 60).toString() + ":" + (seconds % 60).format("%02d");
    }
}
