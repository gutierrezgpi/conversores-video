# 🎬 Scripts de Conversão FFmpeg (Gameplay, YouTube, TV e Dispositivos Móveis)

É possível baixar o executavel do ffmpeg no site oficial: [FFmpeg](https://www.ffmpeg.org/) ou [aqui](https://www.gyan.dev/ffmpeg/builds/ffmpeg-release-essentials.zip)

----------------------------------------------------------------

## 📂 Estrutura das Pastas
Para o script funcionar, a pasta do ffmpeg deve estar junto com o arquivo `.bat`, assim:

```batch
📁 Sua_Pasta_Do_Video
├── 📁 ffmpeg
│   └── 📁 bin
│       └── ffmpeg.exe
├── converter.bat
└── entrada.mp4
```

----------------------------------------------------------------

Se tudo for configurado corretamente, o ffmpeg mostra o seguinte:
```cmd
frame=  323 fps= 18 q=26.0 size=    8448KiB time=00:00:05.37 bitrate=12882.7kbits/s speed=0.297x elapsed=0:00:18.07
```

Para parar a conversão, basta apertar a tecla `q`, onde interrompe o processo e salva até o momento onde foi convertido.

----------------------------------------------------------------

## Por que 1440p para o YouTube?
- Força o YouTube a usar **VP9**
- Melhor qualidade final após recompressão
- Menos macroblocos e banding

----------------------------------------------------------------

## Sobre os comandos

```batch
"ffmpeg\bin\ffmpeg.exe" ^
```

Onde fica o executavel do ffmpeg

----------------------------------------------------------------

```batch
SET ORIGEM=entrada.mp4

-i "%ORIGEM%" ^
```

Qual o arquivo de entrada

----------------------------------------------------------------

```batch
SET INICIO=00:00:00
SET DURACAO=00:01:30

-ss %INICIO% -t %DURACAO% ^
```

Onde iniciar e quantos segundos de duração

----------------------------------------------------------------

```batch
-vf "scale=2560:1440:flags=lanczos" ^
```

Redimensionar para 1440p e usar o filtro Lanczos para melhorar a qualidade

O Lanczos é um cálculo matemático que mantém as bordas nítidas, ideal para jogos com texto e HUD.

----------------------------------------------------------------

```batch
-c:v libx264 ^
```

Usar o codec H.264

----------------------------------------------------------------

```batch
-preset slow -crf 18 ^
```

Qualidade e velocidade

|Preset   |Velocidade|Qualidade  |
|---------|----------|-----------|
|ultrafast|🚀🚀🚀   |❌        |
|medium   |⚖️        |👍        |
|slow     |🐢        |⭐⭐⭐   |
|veryslow |🐌        |⭐⭐⭐⭐|

|CRF  |Qualidade      |
|-----|---------------|
|14–16|Quase lossless |
|18|🔥 Ideal YouTube  |
|20–23|Bom / leve     |
|28+|Visivelmente ruim|

----------------------------------------------------------------

```batch
-profile:v high -level 4.2 -pix_fmt yuv420p ^
```

Valores padrão para a maioria dos dispositivos

----------------------------------------------------------------

```batch
-c:a copy ^
```

Manter o áudio original

----------------------------------------------------------------

```batch
SET DESTINO=saida.mp4

"%DESTINO%"
```

Onde salvar o arquivo final

----------------------------------------------------------------

-i "Converter\O que.mp4" ^
-ss 00:00:09 -t 00:00:09 ^

-i "Converter\Porque.mp4" ^
-ss 00:00:18 -t 00:02:06 ^

-i "Converter\Como.mp4" ^
-ss 00:00:07 -t 00:05:43 ^