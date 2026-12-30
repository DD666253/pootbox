require "import"
import "android.app.*"
import "android.os.*"
import "android.widget.*"
import "android.view.*"
import "android.content.Intent"
import "android.net.Uri"
import "androidx.appcompat.widget.LinearLayoutCompat"

-- ================= 签名校验 =================
local ok, err = pcall(function()
  local PackageManager = luajava.bindClass("android.content.pm.PackageManager")
  local MessageDigest = luajava.bindClass("java.security.MessageDigest")

  local EXPECTED_SHA256 = "a40da80a59d170caa950cf15c18c454d47a39b26989d8b640ecd745ba71bf5dc"

  local context = activity
  local pkgInfo = context.getPackageManager().getPackageInfo(
    context.getPackageName(),
    PackageManager.GET_SIGNING_CERTIFICATES
  )
  local signers = pkgInfo.signingInfo.getApkContentsSigners()
  if not signers or #signers == 0 then error("无签名信息") end

  local md = MessageDigest.getInstance("SHA-256")
  local bytes = md.digest(signers[0].toByteArray())

  local hex = {}
  for i = 0, #bytes - 1 do
    hex[#hex + 1] = string.format("%02x", bytes[i] % 256)
  end
  local actual = table.concat(hex)

  if actual:lower() ~= EXPECTED_SHA256 then
    error("签名校验失败，APK 可能被重打包")
  end
end)

if not ok then
  print("安全校验失败: " .. tostring(err))
  pcall(function()
    local Intent = luajava.bindClass("android.content.Intent")
    local Uri = luajava.bindClass("android.net.Uri")
    activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse("https://players.yzz.me/myapks/Baned")))
  end)
  activity.finish()
  return
end

-- ================= 校验通过，正常启动 =================
activity
.setTheme(R.style.Theme_Material3_Blue)
.setTitle("pootbox")

function startClick()
  print("Starting")
  activity.setContentView(loadlayout("desktop"))
end

function catbutClick()
  print("AllApps clicked")
end

function twoClick()
  print("Aterm clicked")
  activity.setContentView(loadlayout("ate"))
  .setTitle("aterm")
end

function ooClick()
  print("AllFiles clicked")
  activity.setContentView(loadlayout("files"))
  .setTitle("FilesKt")
end

function poweroffClick()
  print("Send Poweroff clicked")
  activity.setContentView(loadlayout("that"))
end

function closeClick()
  print("closeClick clicked")
  activity.setContentView(loadlayout("desktop"))
  .setTitle("pootbox")
end

function aboutClick()
  print("closeClick clicked")
  activity.setContentView(loadlayout("ohno"))
end

activity.setContentView(loadlayout("that"))