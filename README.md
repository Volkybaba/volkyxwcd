**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

![Screenshot](screenshot.png)

## Türkçe

### Notlar

Bu portun üzerine kurulduğu, Star Wars: X-Wing oyununun açık kaynak yeniden uygulaması OpenXW ve kullandığı aeron çatısı için [elyosh](https://github.com/elyosh)'a teşekkürler.

Bu port, X-Wing'in 1993 DOS / 1998 Windows sürümünü (Collector's Series turları Imperial Pursuit ve B-Wing dahil) Vulkan ile aarch64 üzerinde yerel olarak çalıştırır. Oyun verisi dahil DEĞİLDİR — yasal olarak sahip olduğunuz kopyayı kendiniz sağlamalısınız (kurulum talimatları için port.json'a bakın).

El konsolunda oynamak için eklenen özellikler:
- Her sahneyi aydınlatan parlaklık kaydırıcısı (Video ayarları, %50–300)
- Fn (guide) düğmesi ekran görüntüsü alır (conf/TotallyOpen/OpenXW/ içinde frontscreen / moviescreen / flightscreen BMP'leri)
- Uçuş içi ayarlar menüsünden Abort Mission (Game sayfası, üstte)
- Start duraklatır, Select ayarlar menüsünü açar
- D-pad, kayıt defterindeki pilot listesinde sayfa değiştirir

### Kontroller

| Düğme | Eylem |
|--|--|
| Left / Right analog | Fare imleci |
| A | Sol tık / ateş |
| B | Sağ tık |
| X | Space |
| Y | Enter |
| Start | Enter / duraklat |
| Select | Escape / ayarlar menüsü |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Ok tuşları / pilot listesinde sayfa değiştirme |
| Fn (guide) | Ekran görüntüsü |

### Derleme

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4

## English

## Notes

Thanks to [elyosh](https://github.com/elyosh) for OpenXW, the open-source
reimplementation of Star Wars: X-Wing that this port is built on, and
for the aeron framework it uses.

This port runs the 1993 DOS / 1998 Windows edition of X-Wing (including
the Collector's Series tours: Imperial Pursuit and B-Wing), natively on
aarch64 with Vulkan. Game data is NOT included — you must provide your
own legally owned copy (see the install instructions in port.json).

Features added for handheld play:
- Brightness slider (Video settings, 50–300%) that brightens every scene
- Fn (guide) button takes screenshots (frontscreen / moviescreen /
  flightscreen BMPs in conf/TotallyOpen/OpenXW/)
- Abort Mission from the in-flight settings menu (Game page, top)
- Start pauses, Select opens the settings menu
- D-pad pages through the pilot list in the register

## Controls

| Button | Action |
|--|--|
| Left / Right analog | Mouse cursor |
| A | Left click / fire |
| B | Right click |
| X | Space |
| Y | Enter |
| Start | Enter / pause |
| Select | Escape / settings menu |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Arrow keys / pilot list paging |
| Fn (guide) | Screenshot |

## Compile

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4

## Español

### Notas

Gracias a [elyosh](https://github.com/elyosh) por OpenXW, la reimplementación de código abierto de Star Wars: X-Wing en la que se basa este port, y por el framework aeron que utiliza.

Este port ejecuta la edición DOS de 1993 / Windows de 1998 de X-Wing (incluidas las giras de Collector's Series: Imperial Pursuit y B-Wing), de forma nativa en aarch64 con Vulkan. Los datos del juego NO están incluidos: debes proporcionar tu propia copia legal (consulta las instrucciones de instalación en port.json).

Características añadidas para jugar en portátil:
- Control de brillo (ajustes de Video, 50–300%) que ilumina cada escena
- El botón Fn (guide) toma capturas (BMP frontscreen / moviescreen / flightscreen en conf/TotallyOpen/OpenXW/)
- Abort Mission desde el menú de ajustes en vuelo (página Game, arriba)
- Start pausa, Select abre el menú de ajustes
- El D-pad pasa páginas en la lista de pilotos del registro

### Controles

| Botón | Acción |
|--|--|
| Left / Right analog | Cursor del ratón |
| A | Clic izquierdo / disparar |
| B | Clic derecho |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menú de ajustes |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de flecha / paginar lista de pilotos |
| Fn (guide) | Captura de pantalla |

### Compilación

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4

## Português (BR)

### Notas

Obrigado a [elyosh](https://github.com/elyosh) por OpenXW, a reimplementação de código aberto de Star Wars: X-Wing na qual este port se baseia, e pelo framework aeron que ele usa.

Este port executa a edição DOS de 1993 / Windows de 1998 de X-Wing (incluindo as turnês da Collector's Series: Imperial Pursuit e B-Wing), nativamente em aarch64 com Vulkan. Os dados do jogo NÃO estão incluídos — você deve fornecer sua própria cópia legal (veja as instruções de instalação em port.json).

Recursos adicionados para jogar no portátil:
- Controle de brilho (configurações de Video, 50–300%) que ilumina cada cena
- O botão Fn (guide) tira capturas (BMPs frontscreen / moviescreen / flightscreen em conf/TotallyOpen/OpenXW/)
- Abort Mission no menu de configurações em voo (página Game, no topo)
- Start pausa, Select abre o menu de configurações
- O D-pad pagina a lista de pilotos no registro

### Controles

| Botão | Ação |
|--|--|
| Left / Right analog | Cursor do mouse |
| A | Clique esquerdo / atirar |
| B | Clique direito |
| X | Space |
| Y | Enter |
| Start | Enter / pausa |
| Select | Escape / menu de configurações |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Teclas de seta / paginar lista de pilotos |
| Fn (guide) | Captura de tela |

### Compilação

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4

## 中文

### 说明

感谢 [elyosh](https://github.com/elyosh) 提供 OpenXW——本移植所基于的 Star Wars: X-Wing 开源重新实现——以及它使用的 aeron 框架。

本移植在 aarch64 上使用 Vulkan 原生运行 X-Wing 的 1993 DOS / 1998 Windows 版（包括 Collector's Series 的 Imperial Pursuit 和 B-Wing 巡回任务）。游戏数据不包含在内——你必须提供自己合法拥有的副本（安装说明见 port.json）。

为掌机游玩添加的功能：
- 亮度滑块（Video 设置，50–300%），可提亮每个场景
- Fn (guide) 按钮可截图（conf/TotallyOpen/OpenXW/ 中的 frontscreen / moviescreen / flightscreen BMP）
- 从飞行中设置菜单 Abort Mission（Game 页面顶部）
- Start 暂停，Select 打开设置菜单
- D-pad 在登记处的飞行员列表中翻页

### 操作

| 按钮 | 动作 |
|--|--|
| Left / Right analog | 鼠标光标 |
| A | 左键点击 / 开火 |
| B | 右键点击 |
| X | Space |
| Y | Enter |
| Start | Enter / 暂停 |
| Select | Escape / 设置菜单 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 方向键 / 飞行员列表翻页 |
| Fn (guide) | 截图 |

### 编译

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4

## 日本語

### ノート

このポートの基盤である Star Wars: X-Wing のオープンソース再実装 OpenXW と、それが使用する aeron フレームワークについて [elyosh](https://github.com/elyosh) に感謝します。

このポートは X-Wing の1993年 DOS / 1998年 Windows 版（Collector's Series のツアー Imperial Pursuit と B-Wing を含む）を Vulkan で aarch64 ネイティブ実行します。ゲームデータは含まれていません — 合法的に所有するコピーを自分で用意してください（インストール手順は port.json を参照）。

携帯機でのプレイ用に追加された機能：
- すべてのシーンを明るくする明るさスライダー（Video 設定、50–300%）
- Fn (guide) ボタンでスクリーンショットを撮ります（conf/TotallyOpen/OpenXW/ 内の frontscreen / moviescreen / flightscreen BMP）
- 飛行中の設定メニューから Abort Mission（Game ページ上部）
- Start で一時停止、Select で設定メニューを開きます
- D-pad で登録簿のパイロットリストをページ送りします

### 操作

| ボタン | アクション |
|--|--|
| Left / Right analog | マウスカーソル |
| A | 左クリック / 発射 |
| B | 右クリック |
| X | Space |
| Y | Enter |
| Start | Enter / 一時停止 |
| Select | Escape / 設定メニュー |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 矢印キー / パイロットリストのページ送り |
| Fn (guide) | スクリーンショット |

### コンパイル

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4

## 한국어

### 참고 사항

이 포트의 기반인 Star Wars: X-Wing의 오픈 소스 재구현 OpenXW과 그것이 사용하는 aeron 프레임워크에 대해 [elyosh](https://github.com/elyosh)에게 감사드립니다.

이 포트는 X-Wing의 1993 DOS / 1998 Windows 에디션(Collector's Series 투어 Imperial Pursuit와 B-Wing 포함)을 Vulkan으로 aarch64에서 네이티브로 실행합니다. 게임 데이터는 포함되어 있지 않습니다 — 합법적으로 소유한 복사본을 직접 제공해야 합니다(설치 안내는 port.json 참조).

휴대용 플레이를 위해 추가된 기능:
- 모든 장면을 밝게 하는 밝기 슬라이더(Video 설정, 50–300%)
- Fn (guide) 버튼으로 스크린샷을 찍습니다(conf/TotallyOpen/OpenXW/ 안의 frontscreen / moviescreen / flightscreen BMP)
- 비행 중 설정 메뉴에서 Abort Mission(Game 페이지 상단)
- Start는 일시 정지, Select는 설정 메뉴를 엽니다
- D-pad로 등록부의 파일럿 목록 페이지를 넘깁니다

### 조작

| 버튼 | 동작 |
|--|--|
| Left / Right analog | 마우스 커서 |
| A | 왼쪽 클릭 / 발사 |
| B | 오른쪽 클릭 |
| X | Space |
| Y | Enter |
| Start | Enter / 일시 정지 |
| Select | Escape / 설정 메뉴 |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | 방향키 / 파일럿 목록 페이지 넘기기 |
| Fn (guide) | 스크린샷 |

### 컴파일

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4
