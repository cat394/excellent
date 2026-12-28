# パスの基準

パスは、それを書いたファイルのフォルダーから見て書きます。

| 書く場所 | 基準 |
|---|---|
| `<import src>` | `<import>` を書いたファイル |
| `<img src>` | `<img>` を書いたファイル |
| YAML の `template` | YAML のファイル |
| `<param type="path">` の値 | 値を書いたファイル |

## 画像の場所を渡す {#param}

画像のパスを渡すときは、受け取る `<param>` に `type="path"` を書きます。

```xml
<param name="logo" type="path" />
```

`type="path"` がないと、一番上のテンプレートのフォルダーから探します。
