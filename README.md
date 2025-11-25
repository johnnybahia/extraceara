# 🧾 Sistema de Cálculo de Horas Extras - Extraceará

Sistema automatizado para processamento de folha de ponto e cálculo de valores de horas extras, benefícios e vale transporte.

## 📋 Funcionalidades

- ✅ Cálculo automático de horas extras 50% e 100%
- ✅ Vale refeição (dias completos)
- ✅ Lanche (2h+)
- ✅ Refeições extras (Sábado, Domingo, Feriado)
- ✅ Vale transporte com regras personalizadas
- ✅ Suporte a flags especiais (INSS, SEM VALE TRANSPORTE, VALE REFEIÇÃO)
- ✅ Geração de 2 relatórios em Excel
- ✅ Renomeação automática de arquivos processados

## 🚀 Início Rápido

### Opção 1: Usar o Executável (.exe)

1. **Baixe** o arquivo `extraceara.exe` (ou gere conforme abaixo)
2. **Prepare** a pasta com:
   - `extraceara.exe`
   - `salarios.xlsx` (tabela de salários)
   - `*ponto*.xlsx` (arquivos de ponto)
3. **Execute** `extraceara.exe`
4. **Verifique** os relatórios gerados

### Opção 2: Gerar o Executável

**Windows:**
```bash
# Duplo clique em:
gerar_exe.bat
```

**Ou manualmente:**
```bash
# Instalar dependências
pip install -r requirements.txt

# Gerar executável
pyinstaller --onefile --name="extraceara" "extraceara python"

# O executável estará em: dist/extraceara.exe
```

## 📖 Documentação Completa

Consulte **[MANUAL_DE_USO.md](MANUAL_DE_USO.md)** para:
- Estrutura detalhada dos arquivos
- Todas as regras de cálculo
- Explicação das flags da coluna C
- Solução de problemas
- Exemplos práticos

## 🚩 Flags da Coluna C (salarios.xlsx)

| Flag | Efeito |
|------|--------|
| `INSS` | **Zera todos os valores** (funcionário aparece com tudo R$ 0,00) |
| `SEM VALE TRANSPORTE` | Zera apenas o vale transporte |
| `VALE REFEIÇÃO` | Usa regra especial: Q ≥ 5h (ao invés de 6h) |
| Múltiplas | Separar por vírgula: `VALE REFEIÇÃO, SEM VALE TRANSPORTE` |

**IMPORTANTE:** Flags devem estar EXATAMENTE em MAIÚSCULAS

## 📊 Arquivos de Saída

1. **VALORES A PAGAR - MM-AAAA.xlsx**
   - Relatório completo com todos os detalhes
   - Contagens, horas e valores

2. **DEPÓSITOS CEARÁ - Mês AAAA.xlsx**
   - Relatório simplificado para depósitos
   - Total geral por funcionário

## 🔧 Requisitos

- **Python:** 3.8+
- **Dependências:**
  - pandas
  - openpyxl
  - pyinstaller (para gerar .exe)

## 📁 Estrutura do Projeto

```
extraceara/
├── extraceara python        # Código-fonte principal
├── MANUAL_DE_USO.md         # Manual completo (LEIA AQUI!)
├── README.md                # Este arquivo
├── requirements.txt         # Dependências Python
├── gerar_exe.bat           # Script para gerar .exe (Windows)
└── .git/                   # Controle de versão
```

## 💡 Exemplo de Uso

```
C:\Trabalho\Janeiro_2025\
├── extraceara.exe
├── salarios.xlsx
│   └── (H1: R$ 25, H2: R$ 8, H3: R$ 38, H4: R$ 5.50, H5: R$ 7)
├── ponto_janeiro.xlsx
│   └── Abas: João, Maria, Pedro...
└── ponto_equipe2.xlsx
    └── Abas: Ana, Carlos...

# Após executar:
├── ponto_janeiro - LIDO.xlsx
├── ponto_equipe2 - LIDO.xlsx
├── VALORES A PAGAR - 01-2025.xlsx           ⬅️ Relatório 1
└── DEPÓSITOS CEARÁ - Janeiro 2025.xlsx      ⬅️ Relatório 2
```

## 🐛 Problemas Comuns

| Erro | Solução |
|------|---------|
| "salarios.xlsx não encontrado" | Coloque o arquivo na mesma pasta do .exe |
| "Nenhum arquivo de ponto" | Nome do arquivo deve conter "ponto" |
| "Valor-hora não encontrado" | Verifique nome do funcionário em salarios.xlsx |
| Valores zerados | Verifique se há flag `INSS` na coluna C |

Consulte o **[MANUAL_DE_USO.md](MANUAL_DE_USO.md)** para mais detalhes.

## 📝 Changelog

### v2.0 - Atual
- ✅ Flag `INSS` (valores zerados)
- ✅ Flag `SEM VALE TRANSPORTE`
- ✅ Suporte a múltiplas flags
- ✅ Detecção exata em maiúsculas

### v1.0
- Cálculo de horas extras
- Vale refeição e lanche
- Vale transporte
- Dois relatórios de saída

## 📄 Licença

Uso interno - Extraceará

---

**Dúvidas?** Consulte o [MANUAL_DE_USO.md](MANUAL_DE_USO.md) 📖
