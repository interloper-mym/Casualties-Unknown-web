mergeInto(LibraryManager.library, {
  WebPortWatermark: function (on) { var w = document.getElementById("port"); if (w) w.hidden = !on; },
  WebPortSync: function () { FS.syncfs(false, function (e) { if (e) console.warn("save sync failed", e); }); },
  WebPortReload: function () { window.webportLeaving = true; FS.syncfs(false, function () { location.reload(); }); },
  WebPortDownload: function (name, data, length) {
    var a = document.createElement("a");
    a.href = URL.createObjectURL(new Blob([HEAPU8.slice(data, data + length)], { type: "application/octet-stream" }));
    a.download = UTF8ToString(name);
    a.click();
    setTimeout(function () { URL.revokeObjectURL(a.href); }, 60000);
  },
  WebPortCopy: function (text) {
    text = UTF8ToString(text);
    var old = function () {
      var t = document.createElement("textarea");
      t.value = text;
      document.body.appendChild(t);
      t.select();
      document.execCommand("copy");
      t.remove();
      var c = document.querySelector("canvas");
      if (c) c.focus();
    };
    if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(text).catch(old);
    else old();
  },
  WebPortPaste: function () {
    var done = function (t) { SendMessage("WebPortFiles", "Pasted", t || ""); };
    var ask = function () { done(window.prompt("Paste the copied settings here:")); };
    if (navigator.clipboard && navigator.clipboard.readText) navigator.clipboard.readText().then(done, ask);
    else ask();
  },
  WebPortPickFile: function (path) {
    path = UTF8ToString(path);
    var input = document.createElement("input");
    input.type = "file";
    input.accept = ".sv";
    input.onchange = function () {
      var file = input.files[0];
      if (!file) return;
      if (file.size > 200000000) return SendMessage("WebPortFiles", "FilePicked", "This file is too large to be a save.");
      file.arrayBuffer().then(function (b) {
        FS.writeFile(path, new Uint8Array(b));
        SendMessage("WebPortFiles", "FilePicked", "");
      }).catch(function (e) { SendMessage("WebPortFiles", "FilePicked", "The file could not be read: " + e.message); });
    };
    window.webportPicker = input;
    input.click();
  }
});
