# fumacel 💀🚬

**Português** · [English](README.en.md)

Painel no terminal que mostra a saúde do seu Android em tempo real, pelo cabo USB. E tem uma caveira que fuma mais conforme o processador sobe.

![Painel do fumacel com dados de exemplo](docs/painel.png)

![Caveira fumando em cinco níveis de uso do processador](docs/caveira.gif)

## O que mostra

- **Resumo no topo:** `TUDO TRANQUILO`, `ATENÇÃO` ou `PROBLEMA`, com o motivo
- **Processador e internet:** gráficos com histórico, ping e sinal do Wi-Fi
- **Memória, armazenamento e bateria**
- **Temperatura:** CPU, vídeo, superfície e bateria
- **Processos** que mais usam o processador

As cores vão de verde a vermelho conforme cada medidor chega perto do limite.

| CPU | Caveira |
|---|---|
| até 25% | Um cigarrinho |
| 25 a 45% | Traga mais vezes |
| 45 a 65% | Dois cigarros |
| 65 a 85% | Três, com fumaça pelos olhos |
| acima de 85% | Cinco de uma vez |

## Requisitos

- Linux com Python 3 (sem bibliotecas extras) e `adb`
- Terminal com cores de 24 bits
- Android com a **Depuração USB** ligada

## Instalação

```sh
sudo apt install adb
git clone https://github.com/mataroh/fumacel.git
cd fumacel
./instalar.sh
```

## Uso

```sh
fumacel          # painel ao vivo, a cada 3 segundos
fumacel 5        # a cada 5 segundos
fumacel --once   # mostra uma vez e sai
fumacel --demo   # só a animação, sem precisar do celular
```

`Ctrl+C` fecha.

## Privacidade e segurança

O painel só lê dados e não altera nada no celular. As leituras ficam no seu computador. A única conexão externa é um ping para `8.8.8.8` a cada atualização, para medir a internet. Desligue a Depuração USB quando não estiver usando.

## Compatibilidade

Testado em um Redmi Note 14 com HyperOS 3 e 4 (Android 16 e 17). Outros aparelhos podem informar os sensores de um jeito diferente.

## Contribuindo

Pode usar, modificar e melhorar. Mande um pull request ou abra uma issue, de preferência dizendo o modelo do celular e a versão do Android.

## Licença

[MIT](LICENSE)
