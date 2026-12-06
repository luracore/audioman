# audioman

Painel de áudio independente, para Quickshell. Lê o PipeWire direto (sem
depender da barra) e controla saída, entrada e volume por aplicativo.

## Rodar

Dentro da pasta:

```bash
quickshell -n --path shell.qml
```

De qualquer lugar:

```bash
quickshell -n --path "$HOME/Documentos/audioman/shell.qml"
```

O `-n` evita abrir uma segunda janela. `Esc`, clicar fora ou o botão de fechar
encerram.

## Dependências

- `pipewire` (e o `wireplumber` para guardar o volume por aplicativo).
- Quickshell com `Quickshell.Services.Pipewire`.

## Estrutura

```
shell.qml                  janela flutuante
modules/Volume/Panel.qml   interface e controle do PipeWire
modules/ui/                componentes visuais compartilhados
config/                    tema e tipografia (import qs.config)
theme.json                 paleta
```

## Usar dentro de outra barra

O painel é autossuficiente:

```qml
import "modules/Volume" as Volume

Volume.Panel {
    active: true
    onCloseRequested: ...
}
```

## Tema

`config/Theme.qml` lê o `theme.json` desta pasta. Copie o JSON do `lura-style`
por cima (ou troque o caminho em `config/Theme.qml`) para acompanhar o tema
do sistema.
