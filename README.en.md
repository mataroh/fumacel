# fumacel 💀🚬

[Português](README.md) · **English**

A terminal dashboard that shows your Android phone's health in real time over USB. It comes with a skull that smokes more as the CPU load goes up.

The name blends the Portuguese words *fumaça* (smoke) and *celular* (cell phone).

![fumacel dashboard with sample data](docs/painel.png)

![Skull smoking at five CPU load levels](docs/caveira.gif)

## What it shows

- **Summary at the top:** all good, warning or problem, along with the reason
- **CPU and network:** history graphs, ping and Wi-Fi signal
- **Memory, storage and battery**
- **Temperature:** CPU, GPU, phone surface and battery
- **Processes** using the most CPU

Colors shift from green to red as each reading gets closer to its limit.

| CPU | Skull |
|---|---|
| up to 25% | One calm cigarette |
| 25 to 45% | Takes more drags |
| 45 to 65% | Two cigarettes |
| 65 to 85% | Three, with smoke coming out of its eyes |
| above 85% | Five at once |

> The dashboard interface is currently in Portuguese only. Translations are welcome!

## Requirements

- Linux with Python 3 (no extra libraries) and `adb`
- A terminal with 24-bit color
- An Android phone with **USB debugging** turned on

## Installation

```sh
sudo apt install adb
git clone https://github.com/mataroh/fumacel.git
cd fumacel
./instalar.sh
```

## Usage

```sh
fumacel          # live dashboard, refreshes every 3 seconds
fumacel 5        # refresh every 5 seconds
fumacel --once   # print once and exit
fumacel --demo   # animation only, no phone needed
```

Press `Ctrl+C` to quit.

## Privacy and security

The dashboard only reads data and changes nothing on your phone. Readings stay on your computer. The only external connection is a ping from the phone to `8.8.8.8` on each refresh, to check the network. Turn USB debugging off when you are not using it.

## Compatibility

Tested on a Redmi Note 14 running HyperOS 3 and 4 (Android 16 and 17). Other phones may report their sensors differently.

## Contributing

Feel free to use it, change it and improve it. Send a pull request or open an issue, ideally with your phone model and Android version.

## License

[MIT](LICENSE)
