# lab03_bcd_ge5

Проєкт для Tang Nano 9K (GW1NR-LV9QN88PC6/I5), OSS CAD Suite.
Початковий приклад: LED0 блимає з періодом 1 с, LED1–5 вимкнено.
Штатні LED активні при низькому рівні.

## Початок

Активуйте наявне середовище OSS CAD Suite перед запуском Make (без повторної установки):
```bash
make doctor
make sim
make wave
make flash
```

`make flash` завантажує конфігурацію у SRAM, не в постійну flash-пам'ять.
Без плати можна виконувати sim, synth, schematic та bitstream (за наявності інструментів).

## Команди

- `make help` — список команд.
- `make sim TB=tb_example` — окремий тестбенч з tb/tb_example.v.
- `make stat TOP=bcd_ge5_min` — незалежний синтез окремого модуля.
- `make schematic TOP=bcd_ge5_min` — SVG в build/bcd_ge5_min/schematic.svg.
- `make bitstream` — build/top/top.fs; без програмування FPGA.
- `make detect` — виявлення FPGA через JTAG.
- `make clean` — видалення лише каталогу build.

Збирання завжди повторюється, щоб зміни RTL та параметрів TOP/TB не призводили до використання застарілих результатів. Результати різних модулів розділені за TOP; симуляції — за TB.

## Організація

RTL: rtl/*.v, rtl/*.sv (збираються автоматично, включаючи top.v).
Тестбенчі: tb/*.v (не включаються у синтез).
Обмеження: constraints/tangnano9k.cst; під час зміни портів top.v оновіть CST.
Запис VCD у нових тестбенчах: приймайте параметр +VCD (див. tb_top.v), щоб make wave знаходив потрібний файл. Для SystemVerilog-тестбенча можна задати TB_FILE=tb/example.sv.
Не використовуйте пробіли в іменах RTL-файлів, модулів та відносних шляхах Make.

В Emacs відкрийте rtl/top.v, далі M-x compile RET. Для rtl/ команда — make -C .. bitstream, для tb/ — make -C .. sim.
Для команд у терміналі перейдіть у корінь проєкту. Emacs має успадкувати PATH середовища OSS CAD Suite.

## Апаратна довідка

27 MHz: pin 52, LVCMOS33. LED0–5: pins 10, 11, 13, 14, 15, 16, LVCMOS18.
Джерела: https://github.com/sipeed/sipeed_wiki/blob/main/docs/hardware/zh/tang/Tang-Nano-9K/examples/lushaylabs/1_installation_getting_started/installation_getting_started.md
https://github.com/litex-hub/litex-boards/blob/master/litex_boards/platforms/sipeed_tang_nano_9k.py
https://github.com/YosysHQ/apicula/issues/482
