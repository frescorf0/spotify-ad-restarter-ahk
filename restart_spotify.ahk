#Requires AutoHotkey v2.0
#SingleInstance Force
DetectHiddenWindows true

isRestarting := false
wasPlaying := false
lastTitle := ""

; فحص حالة Spotify تلقائياً كل 1.5 ثانية
SetTimer CheckSpotifyAd, 1500

CheckSpotifyAd() {
    global isRestarting, wasPlaying, lastTitle
    if (isRestarting)
        return

    title := GetSpotifyMainTitle()
    if (title = "")
        return

    ; إذا كان العنوان يحتوي على " - " فهذا مسار صوتي (أغنية أو بودكاست) يعمل حالياً
    if InStr(title, " - ") {
        wasPlaying := true
        lastTitle := title
        return
    }

    ; اكتشاف الإعلان: تغيّر العنوان من مسار يعمل إلى "Advertisement" أو عنوان إعلان بدون " - "
    isAdTitle := (title = "Advertisement")
        || InStr(title, "Advertisement")
        || (wasPlaying && title != lastTitle && title != "Spotify")

    if (wasPlaying && isAdTitle) {
        wasPlaying := false
        lastTitle := title
        RestartSpotifySilently()
    }
}

; جلب عنوان النافذة الرئيسية الحقيقية لـ Spotify وتجاهل النوافذ الداخلية
GetSpotifyMainTitle() {
    ids := WinGetList("ahk_exe Spotify.exe")
    for id in ids {
        try {
            t := WinGetTitle(id)
            if (StrLen(t) >= 4
                && t != "Default IME"
                && t != "MSCTFIME UI"
                && t != "GDI+ Window (Spotify.exe)") {
                return t
            }
        }
    }
    return ""
}

; اختصار يدوي لإعادة التشغيل الفوري عند الحاجة (Ctrl + O)
^o::RestartSpotifySilently()

RestartSpotifySilently() {
    global isRestarting, wasPlaying, lastTitle
    if (isRestarting)
        return

    isRestarting := true
    wasPlaying := false
    SetTimer CheckSpotifyAd, 0

    ; 1. إغلاق جميع عمليات Spotify بالكامل
    RunWait "taskkill /F /IM Spotify.exe /T", , "Hide"
    Sleep 800

    ; 2. إعادة تشغيل Spotify مصغّراً في الخلفية
    spotifyPath := EnvGet("APPDATA") "\Spotify\Spotify.exe"
    if FileExist(spotifyPath) {
        Run '"' spotifyPath '" --minimized', , "Min"
    } else {
        Run "spotify:", , "Min"
    }

    ; 3. انتظار تحميل الواجهة ثم تصغيرها وبدء التشغيل تلقائياً
    if WinWait("ahk_exe Spotify.exe", , 10) {
        Sleep 4500
        try {
            WinMinimize "ahk_exe Spotify.exe"
            Sleep 400

            ; إرسال أمر التشغيل فقط إذا لم يستأنف Spotify الصوت من تلقاء نفسه
            currentTitle := GetSpotifyMainTitle()
            if !InStr(currentTitle, " - ") {
                ControlSend "{Space}", , "ahk_exe Spotify.exe"
                Sleep 800

                if !InStr(GetSpotifyMainTitle(), " - ") {
                    Send "{Media_Play_Pause}"
                }
            }
        }
    }

    ; فترة استقرار قبل استئناف المراقبة التلقائية
    Sleep 4500
    lastTitle := GetSpotifyMainTitle()
    if InStr(lastTitle, " - ")
        wasPlaying := true

    isRestarting := false
    SetTimer CheckSpotifyAd, 1500
}