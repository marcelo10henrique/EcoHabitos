# EcoHábitos

Aplicativo de sustentabilidade desenvolvido em Flutter para a atividade de Desenvolvimento Mobile Híbrido.

## Funcionalidades

- Cadastro, conclusão e remoção de hábitos sustentáveis.
- Persistência local com SharedPreferences.
- Estatísticas diárias e pontuação.
- Tela de dicas sustentáveis.

## Como executar no VS Code

1. Instale o Flutter SDK e a extensão Flutter no VS Code.
2. Abra a pasta `eco_habitos` no VS Code.
3. No terminal, execute:

   ```bash
   flutter pub get
   flutter run
   ```

4. Para gerar o APK Android:

   ```bash
   flutter build apk
   ```

5. O APK será criado em:

   `build/app/outputs/flutter-apk/app-release.apk`

## Observação

Esta pasta contém os arquivos-fonte principais do aplicativo. Para gerar o APK, abra a pasta no ambiente Flutter configurado e deixe o Flutter criar/gerenciar os arquivos nativos Android, se necessário.
