@ECHO OFF
CHCP 65001 > nul

:: ============================================================
:: Conversão para YouTube (qualidade alta)
:: Fonte: gameplay gravado em 1366x768
:: Destino: 2560x1440 (força VP9 no YouTube)
:: Codec: libx264 (melhor para recompressão do YouTube)
:: ============================================================

:: Arquivos de entrada e saída
SET ORIGEM=entrada.mp4
SET DESTINO=saida.mp4

:: ============================================================

"ffmpeg\bin\ffmpeg.exe" ^
-i "%ORIGEM%" ^
-vf "scale=2560:1440:flags=lanczos" ^
-c:v libx264 ^
-preset slow -crf 18 ^
-profile:v high -level 4.2 -pix_fmt yuv420p ^
-c:a copy ^
"%DESTINO%"
