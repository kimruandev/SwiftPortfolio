# ExpenseTracker - Controle de Despesas Pessoais

## Visão Geral

ExpenseTracker é um aplicativo iOS moderno para controle de despesas pessoais, desenvolvido com SwiftUI e seguindo as melhores práticas de arquitetura limpa (MVVM). O app oferece recursos avançados de categorização, filtragem e visualização de dados através de gráficos interativos.

## Funcionalidades Principais

### 📊 Dashboard Analítico
- Estatísticas em tempo real (total gasto, número de despesas, média)
- Gráfico de pizza interativo por categorias
- Gráfico de barras para despesas diárias
- Top 5 categorias com maiores gastos

### 📋 Gerenciamento de Despesas
- Adicionar, editar e excluir despesas
- Categorização personalizada
- Notas e observações opcionais
- Interface intuitiva com formulários otimizados

### 📁 Sistema de Categorias
- Categorias personalizadas com ícones e cores
- 16 ícones pré-definidos
- 7 cores temáticas
- Categorias padrão pré-configuradas

### 🔍 Filtros Avançados
- Filtros por período (hoje, semana, mês, ano)
- Filtro por categoria
- Busca textual por título
- Combinação de múltiplos filtros

### 📈 Gráficos Interativos (Swift Charts)
- Gráfico de pizza com seleção interativa
- Gráfico de barras com detalhes por data
- Animações suaves e responsivas
- Legendas dinâmicas

## Arquitetura

### MVVM (Model-View-ViewModel)

```
├── Models/
│   ├── ExpenseModel.swift      # Extensões e modelos de domínio
│   └── Core Data Models       # Entidades Expense e Category
├── ViewModels/
│   └── ExpenseViewModel.swift  # Lógica de negócio centralizada
├── Views/
│   ├── DashboardView.swift     # Tela principal com gráficos
│   ├── ExpenseListView.swift   # Lista de despesas
│   ├── CategoriesView.swift    # Gerenciamento de categorias
│   ├── AddEditExpenseView.swift # Formulário de despesas
│   ├── AddCategoryView.swift   # Formulário de categorias
│   └── FiltersView.swift       # Interface de filtros
├── Components/
│   └── ChartComponents.swift   # Componentes de gráficos reutilizáveis
├── Extensions/
│   └── Extensions.swift        # Extensões utilitárias
└── Utils/
    └── Constants.swift         # Constantes e configurações
```

### Benefícios da Arquitetura

- **Separação de responsabilidades**: Models contêm dados, ViewModels contêm lógica, Views contêm UI
- **Testabilidade**: ViewModels podem ser testados independentemente
- **Reutilização**: Componentes modulares e reutilizáveis
- **Manutenção**: Código organizado e fácil de manter

## Tecnologias Utilizadas

### SwiftUI
- Interface declarativa moderna
- Animações nativas fluidas
- Navigation stack otimizada
- Formulários responsivos

### Core Data
- Persistência local robusta
- Relacionamentos entre entidades
- Consultas otimizadas com NSPredicate
- Migration automática

### Swift Charts
- Gráficos nativos de alta performance
- Interações touch intuitivas
- Personalização avançada
- Acessibilidade integrada

### Combine
- Binding reativo entre ViewModels e Views
- Atualizações automáticas de UI
- Gerenciamento de estado eficiente

## Estrutura de Dados

### Entidade Expense
```swift
class Expense: NSManagedObject {
    @NSManaged var id: UUID?
    @NSManaged var title: String?
    @NSManaged var amount: Double
    @NSManaged var date: Date?
    @NSManaged var notes: String?
    @NSManaged var category: Category?
}
```

### Entidade Category
```swift
class Category: NSManagedObject {
    @NSManaged var id: UUID?
    @NSManaged var name: String?
    @NSManaged var icon: String?
    @NSManaged var color: String?
    @NSManaged var expenses: NSSet?
}
```

## Melhores Práticas Implementadas

### Código Limpo
- Nomenclatura descritiva e consistente
- Funções pequenas e focadas
- Separação de responsabilidades
- Comentários quando necessário

### Performance
- Lazy loading de dados
- Otimização de consultas Core Data
- Reutilização de células
- Geração eficiente de gráficos

### UX/UI
- Design System consistente
- Animações significativas
- Feedback háptico
- Estados de loading e empty states
- Acessibilidade completa

### Segurança e Validação
- Validação de entrada de dados
- Tratamento de erros robusto
- Backup automático via Core Data

## Como Usar

### Adicionando uma Despesa
1. Acesse a aba "Despesas"
2. Toque no botão "+" no canto superior direito
3. Preencha título, valor e data
4. Selecione uma categoria
5. Adicione observações (opcional)
6. Toque em "Salvar"

### Criando Categorias
1. Acesse a aba "Categorias"
2. Toque no botão "+"
3. Digite o nome da categoria
4. Escolha um ícone
5. Selecione uma cor
6. Toque em "Salvar"

### Visualizando Gráficos
1. Acesse a aba "Dashboard"
2. Use o seletor de período para filtrar dados
3. Interaja com os gráficos tocando em elementos
4. Visualize detalhes nas legendas

### Aplicando Filtros
1. Na aba "Despesas", toque em "Filtros"
2. Selecione período desejado
3. Escolha categoria (opcional)
4. Toque em "Aplicar"
5. Use a barra de pesquisa para busca textual

## Extensões Futuras

- 📅 Lembretes e notificações
- 📊 Relatórios exportables (PDF/CSV)
- 🔄 Sincronização com iCloud
- 💳 Integração com bancos
- 🌍 Suporte a múltiplas moedas
- 📈 Metas de orçamento
- 🔍 Análise preditiva
- 👥 Compartilhamento familiar

## Requisitos

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

## Instalação

1. Clone o repositório
2. Abra `ExpenseTracker.xcodeproj` no Xcode
3. Selecione um simulador ou dispositivo
4. Execute o projeto (Cmd+R)

---

**Desenvolvido por MiniMax Agent** • Aplicativo de demonstração das melhores práticas iOS
