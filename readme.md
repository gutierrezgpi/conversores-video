# 🎬 Conversores de vídeo (FFmpeg)

Scripts para Windows que convertem gravações de gameplay para o YouTube com qualidade alta, sem programa de edição: dois cliques e o FFmpeg faz o resto. Cada parâmetro está explicado abaixo, para você ajustar ao seu caso.

| Script | O que faz |
| --- | --- |
| `converter_para_youtube.cmd` | Converte o vídeo inteiro para 1440p |
| `cortar_e_converter_para_youtube.cmd` | Corta um trecho (início e duração) e converte para 1440p |

## Por que 1440p para o YouTube?

- O YouTube passa a usar o codec **VP9** no vídeo enviado.
- A qualidade final fica melhor depois da recompressão do YouTube.
- Menos blocos e faixas de cor em cenas escuras ou com muito movimento.

## Preparação

1. Baixe o FFmpeg no [site oficial](https://www.ffmpeg.org/) ou o [pacote "essentials" para Windows](https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip).
2. Monte a pasta assim:

```text
📁 Sua_Pasta_Do_Video
├── 📁 ffmpeg
│   └── 📁 bin
│       └── ffmpeg.exe
├── converter_para_youtube.cmd
└── entrada.mp4
```

3. Dê dois cliques no `.cmd`. O resultado sai como `saida.mp4`.

Se estiver tudo certo, o FFmpeg mostra o progresso assim:

```text
frame=  323 fps= 18 q=26.0 size=    8448KiB time=00:00:05.37 bitrate=12882.7kbits/s speed=0.297x elapsed=0:00:18.07
```

Para parar, aperte `q`: o FFmpeg interrompe e salva o que já converteu.

## Os parâmetros, um a um

```batch
SET ORIGEM=entrada.mp4
SET DESTINO=saida.mp4
```

Arquivo de entrada e arquivo final.

```batch
SET INICIO=00:00:00
SET DURACAO=00:00:30
-ss %INICIO% -t %DURACAO%
```

Só no script de corte: onde começa o trecho e quanto tempo ele dura.

```batch
-vf "scale=2560:1440:flags=lanczos"
```

Redimensiona para 1440p com o filtro Lanczos, que mantém as bordas nítidas. Bom para jogos com texto e HUD.

```batch
-c:v libx264
```

Codec H.264.

```batch
-preset slow -crf 18
```

Equilíbrio entre velocidade e qualidade.

| Preset | Velocidade | Qualidade |
| --- | --- | --- |
| ultrafast | 🚀🚀🚀 | ❌ |
| medium | ⚖️ | 👍 |
| slow | 🐢 | ⭐⭐⭐ |
| veryslow | 🐌 | ⭐⭐⭐⭐ |

| CRF | Qualidade |
| --- | --- |
| 14–16 | Quase sem perda |
| 18 | 🔥 Ideal para o YouTube |
| 20–23 | Boa, arquivo menor |
| 28+ | Perda visível |

```batch
-profile:v high -level 4.2 -pix_fmt yuv420p
```

Valores compatíveis com a maioria dos dispositivos.

```batch
-c:a copy
```

Mantém o áudio original, sem reconverter.

## Licença

MIT
