# SPI Communication (VHDL)

Simple full-duplex **SPI Mode 0** (`CPOL = 0`, `CPHA = 0`) controller written in VHDL-2008 for an Altera Cyclone IV E (`EP4CE22F17C6`) FPGA.

## Details

- **Protocol:** SPI Mode 0, MSB-first, full-duplex
- **Clocking:** Single 50 MHz clock domain generating a 1 MHz `SCLK` (`SPI_CLOCK_DIVIDER = 24`)
- **Architecture:** 4-state FSM (`ST_IDLE`, `ST_LOW`, `ST_HIGH`, `ST_END`) with a shared TX/RX shift register
- **Timing:** `SPI_MOSI` is updated mid-`ST_LOW` for clean setup/hold margins; `SPI_MISO` is sampled on the rising edge of `SPI_CLOCK_1M`

## Project Structure

```text
SPIcommunication/
├── rtl/spi_top.vhd                  # SPI Mode 0 controller
├── tb/tb_spi_top.vhd                # Testbench with basic SPI peripheral response
├── sim/sim.do                       # Questa / ModelSim run script
├── quartus/                         # Quartus Prime project (EP4CE22F17C6, VHDL-2008)
└── Documentation/sboa621.pdf        # TI SPI bus reference
```

## Ports (`spi_top`)

| Port | Direction | Description |
| :--- | :---: | :--- |
| `CLOCK_50M` | `in` | 50 MHz system clock |
| `RESET` | `in` | Synchronous active-high reset |
| `DATA_IN` | `in` | Byte to transmit (`SPI_MOSI_DATA_WIDTH downto 0`) |
| `TRANSFER_FLAG` | `in` | Starts a transfer when `'1'` in `ST_IDLE` |
| `SPI_MISO` | `in` | Serial input from peripheral |
| `SPI_MOSI` | `out` | Serial output to peripheral |
| `SPI_CLOCK_1M` | `out` | 1 MHz SPI clock (idle low) |
| `SPI_CHIP_SELECT` | `out` | Active-low chip select |

## Simulation

Run with Questa / ModelSim from the `sim/` directory:

```bash
cd sim
vsim -do sim.do
```

Example waveform (`DATA_IN = 0xCC` sent on `SPI_MOSI`, `0xCA` received on `SPI_MISO` into `SPI_DATA_IN`):

![Working SPI Mode 0 simulation](Working%20SPI%20Mode%200%20simulation.png)
