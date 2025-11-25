# MANUAL DE USO - SISTEMA DE CÁLCULO DE HORAS EXTRAS E BENEFÍCIOS

## 📋 ÍNDICE
1. [Visão Geral](#visão-geral)
2. [Estrutura de Arquivos](#estrutura-de-arquivos)
3. [Preparação dos Arquivos](#preparação-dos-arquivos)
4. [Regras de Cálculo](#regras-de-cálculo)
5. [Flags da Coluna C (salarios.xlsx)](#flags-da-coluna-c-salariosxlsx)
6. [Arquivos de Saída](#arquivos-de-saída)
7. [Como Gerar o Executável (.exe)](#como-gerar-o-executável-exe)
8. [Como Usar o Executável](#como-usar-o-executável)
9. [Solução de Problemas](#solução-de-problemas)

---

## 🎯 VISÃO GERAL

Este sistema processa automaticamente os arquivos de ponto dos funcionários e gera relatórios de:
- Horas extras (50% e 100%)
- Vale refeição (dias completos)
- Lanche (2h+)
- Refeições extras (Sábado, Domingo, Feriado)
- Vale transporte
- Valores totais a pagar

---

## 📁 ESTRUTURA DE ARQUIVOS

### Arquivos Necessários (na mesma pasta do executável):

```
pasta_trabalho/
├── extraceara.exe           (executável gerado)
├── salarios.xlsx            (tabela de salários e parâmetros)
└── *ponto*.xlsx             (arquivos de ponto dos funcionários)
```

### Após Processamento:

```
pasta_trabalho/
├── extraceara.exe
├── salarios.xlsx
├── *ponto* - LIDO.xlsx                                    (renomeados)
├── VALORES A PAGAR - MM-AAAA.xlsx                        (relatório 1)
└── DEPÓSITOS CEARÁ - <Mês por extenso> AAAA.xlsx        (relatório 2)
```

---

## 📝 PREPARAÇÃO DOS ARQUIVOS

### 1. **salarios.xlsx**

**Estrutura obrigatória:**

| Coluna A (Nome) | Coluna B (Valor Hora) | Coluna C (Observações) |
|-----------------|------------------------|------------------------|
| JOÃO SILVA      | R$ 15,50               | VALE REFEIÇÃO          |
| MARIA SANTOS    | R$ 18,00               | SEM VALE TRANSPORTE    |
| PEDRO COSTA     | R$ 20,00               | INSS                   |

**Parâmetros (coluna H):**
- **H1**: Valor por dia completo / Refeição Sábado (ex: R$ 25,00)
- **H2**: Valor por lanche "2h+" (ex: R$ 8,00)
- **H3**: Valor Refeição Domingo/Feriado (ex: R$ 38,00)
- **H4**: Vale Transporte padrão (ex: R$ 5,50)
- **H5**: Vale Transporte especial para JOSE CLAUDENIO (ex: R$ 7,00)

### 2. **Arquivos de Ponto (*ponto*.xlsx)**

**Requisitos:**
- Nome do arquivo deve conter a palavra "ponto" (ex: `ponto_janeiro_2025.xlsx`)
- Cada aba representa um funcionário (nome da aba = nome do funcionário)
- Layout das colunas:
  - **Coluna A**: Data/Dia da semana (ex: "01/01/2025 SEG", "FERIADO")
  - **Coluna B**: Horário entrada
  - **Coluna C**: Horário saída almoço
  - **Coluna D**: Horário retorno almoço
  - **Coluna E**: Horário saída
  - **Coluna Q**: Total de horas do dia
  - **Colunas U1:X1**: Cabeçalhos (ExU50t, ExS100, ExDom100, ExFer100)
  - **Colunas U2:X2**: Totais de horas extras

---

## 🧮 REGRAS DE CÁLCULO

### 1. **EXTRAS 50% (Coluna U)**
- Horas extras com adicional de 50%
- Cálculo: `(Valor Hora × Horas) × 1,5`

### 2. **EXTRAS 100% (Colunas V, W, X)**
- **V (ExS100)**: Sábado 100%
- **W (ExDom100)**: Domingo 100%
- **X (ExFer100)**: Feriado 100%
- Cálculo: `(Valor Hora × Horas) × 2,0`

### 3. **DIAS COMPLETOS / REFEIÇÃO NOTURNA**

**Regra Padrão:**
- Deve ter algum horário após 15h no mês
- Dia deve ser útil (SEG-SEX), não feriado
- Total do dia (coluna Q) ≥ 6:00
- Deve ter marcação válida de horário (B, C, D ou E)
- **Valor**: `Dias Completos × H1`

**Regra VALE REFEIÇÃO (coluna C):**
- Dia deve ser útil (SEG-SEX), não feriado
- Total do dia (coluna Q) ≥ 5:00
- **NÃO exige** gate de 15h nem marcações
- **Valor**: `Dias Completos × H1`

### 4. **LANCHE (2h+)**

Conta dias úteis onde:
- **B >= 21:00**: Só conta se E > 08:59
- **B <= 06:00**: Ignora
- **B > 06:00 e B < 21:00**: Conta se E está entre 19:00-23:59 ou 04:00-09:00

**Valor**: `Quantidade × H2`

### 5. **REFEIÇÕES EXTRAS**

**Sábado (V):**
- Se B ≥ 13:00 e V > 5:00
- **Valor**: `Contagem × H1`

**Domingo (W):**
- Se B ≥ 13:00 e W > 5:00, OU se B < 13:00 e W > 5:00
- **Valor**: `Contagem × H3`

**Feriado (X):**
- Se linha anterior tem "SAB" e X > 5:00 → Domingo feriado → `× H3`
- Se B ≥ 13:00 e X > 5:00 → Feriado normal → `× H1`

### 6. **VALE TRANSPORTE**

- **Padrão**: `Dias Úteis × H4`
- **JOSE CLAUDENIO MONTEIRO BATIST**: `Dias Úteis × H5`
- **SEM VALE TRANSPORTE (flag)**: `R$ 0,00`

**Dias Úteis:** Conta apenas SEG-SEX (não sábados, domingos ou feriados)

### 7. **TOTAL**
```
TOTAL = TOTAL 50% + TOTAL 100% + REFEIÇÃO NOTURNA + LANCHE + VALE TRANSPORTE
```

---

## 🚩 FLAGS DA COLUNA C (salarios.xlsx)

### **INSS** (PRIORIDADE MÁXIMA)
```
Coluna C: INSS
```
- Funcionário aparece no relatório
- **TODOS os valores são ZERADOS**
- Ignora todas as outras flags

### **SEM VALE TRANSPORTE**
```
Coluna C: SEM VALE TRANSPORTE
```
- **Apenas o Vale Transporte é zerado**
- Demais valores calculados normalmente

### **VALE REFEIÇÃO**
```
Coluna C: VALE REFEIÇÃO
ou
Coluna C: VALE REFEICAO
```
- Usa regra especial de dias completos:
  - Q ≥ 5:00 (ao invés de 6:00)
  - Não exige gate de 15h
  - Não exige marcações de horário

### **MÚLTIPLAS FLAGS** (separadas por vírgula)
```
Coluna C: VALE REFEIÇÃO, SEM VALE TRANSPORTE
```
- ✅ Aplica regra de VALE REFEIÇÃO
- ✅ Zera o Vale Transporte
- ✅ Calcula demais valores normalmente

**ATENÇÃO:**
- Flags devem estar **EXATAMENTE EM MAIÚSCULAS**
- Use vírgula para separar múltiplas flags
- Se houver `INSS`, todas as outras são ignoradas

---

## 📊 ARQUIVOS DE SAÍDA

### 1. **VALORES A PAGAR - MM-AAAA.xlsx**

Relatório completo com todas as colunas:
- Nome do funcionário
- Extras 50% (horas e valor)
- Extras 100% (horas e valor)
- Dias completos e Refeição Noturna
- Qtde 2h+ e Lanche
- Contagens e valores de Sábado, Domingo, Feriado
- Dias úteis e Vale Transporte
- **TOTAL**
- Arquivo fonte

### 2. **DEPÓSITOS CEARÁ - <Mês> AAAA.xlsx**

Relatório simplificado para depósitos:
- Funcionários
- Extra 50%
- Extra 100%
- Vale Refeição
- Lanche Extra 50%
- Lanche Extra 100% (soma Sáb + Dom + Fer)
- Vale Transporte
- **TOTAL A DEPOSITAR** (em negrito)
- **TOTAL GERAL** (última linha)

---

## 🔧 COMO GERAR O EXECUTÁVEL (.exe)

### **Método 1: PyInstaller (Recomendado)**

#### 1. Instalar Python (se não tiver):
- Baixe em: https://www.python.org/downloads/
- Durante instalação, marque "Add Python to PATH"

#### 2. Instalar PyInstaller:
Abra o Prompt de Comando (CMD) e execute:
```bash
pip install pyinstaller
```

#### 3. Instalar dependências do projeto:
```bash
pip install pandas openpyxl
```

#### 4. Gerar o executável:

**Opção A - Arquivo único (mais fácil de distribuir):**
```bash
pyinstaller --onefile --name="extraceara" "extraceara python"
```

**Opção B - Com pasta (inicia mais rápido):**
```bash
pyinstaller --onedir --name="extraceara" "extraceara python"
```

#### 5. Localizar o executável:
- **Opção A**: O arquivo estará em `dist/extraceara.exe`
- **Opção B**: A pasta estará em `dist/extraceara/` (copie toda a pasta)

### **Método 2: Auto-py-to-exe (Interface Gráfica)**

#### 1. Instalar Auto-py-to-exe:
```bash
pip install auto-py-to-exe
```

#### 2. Abrir interface:
```bash
auto-py-to-exe
```

#### 3. Configurar:
- **Script Location**: Selecione o arquivo `extraceara python`
- **Onefile**: Escolha "One File"
- **Console Window**: Escolha "Console Based"
- **Additional Files**: Não precisa adicionar nada

#### 4. Clicar em "CONVERT .PY TO .EXE"

#### 5. O executável estará em `output/extraceara.exe`

---

## 💻 COMO USAR O EXECUTÁVEL

### **Passo 1: Preparar a pasta**
```
C:\Meus_Calculos\Janeiro_2025\
├── extraceara.exe
├── salarios.xlsx
├── ponto_janeiro.xlsx
└── ponto_equipe2.xlsx
```

### **Passo 2: Executar**
- Duplo clique em `extraceara.exe`
- OU pelo CMD: `extraceara.exe`

### **Passo 3: Acompanhar processamento**
O programa mostrará:
```
Valor por dia completo (H1): R$ 25.00
Valor por cada '2h+' (H2): R$ 8.00
Valor 'H3' (H3): R$ 38.00
VALE TRANSPORTE padrão (H4): R$ 5.50
VALE TRANSPORTE especial (H5): R$ 7.00

Processando: ponto_janeiro.xlsx
  Info: 'JOÃO SILVA' com VALE REFEIÇÃO (coluna C) -> 20 dias completos (Q>=5h).
  Renomeado para: ponto_janeiro - LIDO.xlsx

Relatórios gerados:
  1) VALORES A PAGAR - 01-2025.xlsx
  2) DEPÓSITOS CEARÁ - Janeiro 2025.xlsx

Pressione ENTER para sair...
```

### **Passo 4: Verificar resultados**
- Arquivos de ponto foram renomeados para `*- LIDO.xlsx`
- Dois relatórios foram criados na mesma pasta

---

## ❗ SOLUÇÃO DE PROBLEMAS

### **"ERRO: 'salarios.xlsx' não encontrado"**
- Certifique-se que `salarios.xlsx` está na mesma pasta do executável
- Verifique o nome do arquivo (deve ser exatamente `salarios.xlsx`)

### **"Nenhum arquivo de ponto para processar"**
- Arquivos devem ter "ponto" no nome (ex: `ponto_janeiro.xlsx`)
- Não podem terminar com `- LIDO.xlsx`
- Devem estar na mesma pasta do executável

### **"AVISO: Valor-hora para 'FULANO' não encontrado"**
- Verifique se o nome na planilha `salarios.xlsx` confere com o nome da aba do ponto
- Pode haver diferença de acentuação ou espaços

### **Valores zerados inesperadamente**
- Verifique se há `INSS` na coluna C do funcionário (zera tudo)
- Verifique se a coluna Q do ponto tem os totais de horas

### **Vale Transporte zerado**
- Verifique se há `SEM VALE TRANSPORTE` na coluna C
- Verifique se há dias úteis (SEG-SEX) no ponto

### **Dias completos não contando**
- **Sem VALE REFEIÇÃO**: precisa ter horário após 15h + Q ≥ 6h + marcações válidas
- **Com VALE REFEIÇÃO**: precisa apenas Q ≥ 5h em dias úteis

### **Executável não abre**
- Execute pelo CMD para ver mensagens de erro
- Verifique se o Windows Defender não bloqueou
- Reinstale as dependências e gere o .exe novamente

---

## 📞 INFORMAÇÕES TÉCNICAS

### **Versão do Python:** 3.8+
### **Dependências:**
- pandas
- openpyxl

### **Compatibilidade:**
- Windows 7, 8, 10, 11
- Arquivos Excel .xlsx (não .xls)

---

## 📝 CHANGELOG

### Versão Atual
- ✅ Suporte a flag `INSS` (valores zerados)
- ✅ Suporte a flag `SEM VALE TRANSPORTE`
- ✅ Suporte a múltiplas flags separadas por vírgula
- ✅ Detecção exata em maiúsculas
- ✅ Dois arquivos de saída com nomes dinâmicos
- ✅ Renomeação automática de arquivos processados

---

**FIM DO MANUAL**
