# FPGA Labs · Tang Nano 9K

Навчальні проєкти на Verilog для плати Sipeed Tang Nano 9K. Кожен каталог містить окремий проєкт зі своїм Makefile та призначенням пінів.

| Проєкт | Що досліджуємо |
| --- | --- |
| [blinky](blinky/) | Як старший біт 24-бітного лічильника керує світлодіодом |
| [pr1](pr1/) | Як у симуляції побачити зміну стану світлодіода без очікування мільйонів тактів |
| [logic-gates](logic-gates/) | Як дві кнопки задають входи для AND, OR, XOR, NAND, NOR та XNOR |
| [lab03_bcd_ge5](lab03_bcd_ge5/) | Як різні реалізації умови «цифра ≥ 5» обробляють усі 16 комбінацій входів |
| [lab04_clock](lab04_clock/) | Як відстежити передній і задній фронти тактового сигналу |

## Перший запуск

Для симуляції потрібні GNU Make та Icarus Verilog (`iverilog` і `vvp`). Вони мають бути доступні через PATH. Симуляцію можна виконувати без плати.

```bash
git clone https://github.com/serhiikulia/fpga-labs.git
cd fpga-labs
make -C lab04_clock sim TB=tb_clock
```

У консолі фронти чергуються кожні 5 нс. Період сигналу становить 10 нс.

## Інші перевірки з кореня репозиторію

```bash
iverilog -g2012 -s top -tnull blinky/top.v
make -C pr1 sim
make -C logic-gates sim
make -C lab03_bcd_ge5 sim TB=tb_bcd_ge5
make -C lab03_bcd_ge5 sim TB=tb_bcd_ge5_sop
make -C lab04_clock sim
```

У `blinky` немає окремого тестбенча. Перша команда перевіряє компіляцію модуля.

У `lab03_bcd_ge5` стандартний тестбенч `tb_top` поки не компілюється. Він передає параметр `HALF_PERIOD`, а поточний модуль `top` приймає `CLK_FREQ`. Два наведені вище тести перевіряють комбінаційну логіку окремо.

## Інструменти

- [OSS CAD Suite](https://github.com/YosysHQ/oss-cad-suite-build) для роботи з FPGA.
- [FPGA Tools for Eclipse](https://github.com/serhiikulia/eclipse-fpga) для роботи в Eclipse.
- [fpga-new](https://github.com/serhiikulia/fpga-new) для створення нового проєкту за шаблоном.
