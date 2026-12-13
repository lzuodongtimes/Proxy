# apk 签名密钥（固定）

`private-key.pem` / `public-key.pem` 是一对固定的 ECDSA P-256 密钥，CI 每次构建都把它们
拷到构建树根目录（OpenWrt 默认读 `$(TOPDIR)/private-key.pem` 和 `$(TOPDIR)/public-key.pem`），
所以每轮构建出来的 apk 用的是同一把签名密钥。

**为什么要固定**：OpenWrt 在构建树里发现没有私钥时会临时生成一把，每次构建的公钥都不一样，
设备上就得多装一次。固定后只需装一次。

**设备上怎么用**：把发布页里的 `apk-signing-key.pem` 拷进去即可。

```
mkdir -p /etc/apk/keys
cp apk-signing-key.pem /etc/apk/keys/
```

之后 `apk add` 和 LuCI「软件包 → 上传软件包」都能正常验签，不需要 `--allow-untrusted`。

**注意**：这是自用签名密钥，仅用于自己编译的 apk。泄露最多导致别人能用你的包骗过校验，
不会影响别的东西；如果在意，随便换一对新的重签即可（重签后设备上的公钥也要换）。
