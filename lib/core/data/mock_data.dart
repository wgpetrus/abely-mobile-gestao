/// Dados mockados para desenvolvimento e testes
///
/// Contém dados de exemplo para pacientes, dashboard e agenda
class MockData {
  static final paciente = {
    'nome': 'Maria Silva',
    'iniciais': 'MS',
    'idade': 41,
    'sexo': 'Feminino',
    'telefone': '(11) 99123-4567',
    'email': 'maria.silva@email.com',
    'convenios': ['Unimed', 'SulAmérica'],
    'criado_em': '12/08/2024',
    'ultima_atualizacao': '28/04/2025',
    'editado_por': 'João Victor',
  };

  static final dashboard = {
    'usuario_nome': 'João',
    'periodo_selecionado': '7D',
    'periodos_disponiveis': ['3D', '7D', '1M', '3M', 'YTD'],
    'atendimentos_hoje': 42,
    'atendimentos_variacao': 12.5,
    'atendimentos_comparacao': 'vs. ontem',
    'receita_mes': 87300.00,
    'receita_variacao': 8.1,
    'receita_comparacao': 'vs. mês anterior',
    'taxa_ocupacao': 76,
    'taxa_ocupacao_variacao': -3.2,
    'taxa_ocupacao_comparacao': 'média semanal',
    'novos_pacientes': 128,
    'novos_pacientes_variacao': 34.4,
    'novos_pacientes_comparacao': 'últimos 30 dias',
    'atendimentos_grafico': [
      {'dia': 'Qua', 'valor': 28},
      {'dia': 'Qui', 'valor': 35},
      {'dia': 'Sex', 'valor': 41},
      {'dia': 'Sáb', 'valor': 22},
      {'dia': 'Dom', 'valor': 12},
      {'dia': 'Seg', 'valor': 38},
      {'dia': 'Ter', 'valor': 42},
    ],
    'atendimentos_total_periodo': 218,
    'proximos_atendimentos': [
      {
        'horario': '09:00',
        'paciente_nome': 'Marina Vasconcelos',
        'profissional': 'Dr. Rafael',
        'tipo': 'Consulta',
        'status': 'Confirmado',
      },
      {
        'horario': '09:30',
        'paciente_nome': 'Pedro Henrique da Silva Santos',
        'profissional': 'Dra. Juliana',
        'tipo': 'Retorno',
        'status': 'Em atendimento',
      },
      {
        'horario': '10:00',
        'paciente_nome': 'Camila Souza',
        'profissional': 'Dr. Rafael',
        'tipo': 'Consulta',
        'status': 'Confirmado',
      },
      {
        'horario': '10:30',
        'paciente_nome': 'Roberto Carlos Almeida',
        'profissional': 'Dr. Marcos',
        'tipo': 'Consulta',
        'status': 'Aguardando',
      },
      {
        'horario': '11:00',
        'paciente_nome': 'Ana Paula Ferreira dos Santos',
        'profissional': 'Dra. Juliana',
        'tipo': 'Retorno',
        'status': 'Cancelado',
      },
      {
        'horario': '11:30',
        'paciente_nome': 'José Silva',
        'profissional': 'Dr. Rafael',
        'tipo': 'Consulta',
        'status': 'Confirmado',
      },
    ],
    'proximos_atendimentos_hoje': 6,
    'proximos_atendimentos_total': 42,
    'status_do_dia': {
      'total_atendimentos': 42,
      'status_list': [
        {
          'label': 'Confirmados',
          'quantidade': 28,
          'porcentagem': 67,
        },
        {
          'label': 'Aguardando',
          'quantidade': 8,
          'porcentagem': 19,
        },
        {
          'label': 'Em atendimento',
          'quantidade': 4,
          'porcentagem': 10,
        },
        {
          'label': 'Cancelados',
          'quantidade': 2,
          'porcentagem': 5,
        },
      ],
    },
    'profissionais_ativos': [
      {
        'iniciais': 'RT',
        'nome': 'Dr. Rafael Tavares',
        'especialidade': 'Cardiologia',
        'atendimentos_hoje': 14,
      },
      {
        'iniciais': 'JA',
        'nome': 'Dra. Juliana Andrade',
        'especialidade': 'Dermatologia',
        'atendimentos_hoje': 11,
      },
      {
        'iniciais': 'MS',
        'nome': 'Dr. Marcos Silva',
        'especialidade': 'Ortopedia',
        'atendimentos_hoje': 9,
      },
      {
        'iniciais': 'BC',
        'nome': 'Dra. Beatriz Costa',
        'especialidade': 'Pediatria',
        'atendimentos_hoje': 8,
      },
      {
        'iniciais': 'CM',
        'nome': 'Dr. Carlos Mendes',
        'especialidade': 'Clínica Geral',
        'atendimentos_hoje': 6,
      },
    ],
  };

  static final agenda = {
    'atendimentos_semana': {
      // Segunda-feira
      '2026-05-11': [
        {
          'horario': '09:00',
          'paciente_nome': 'Carlos Eduardo Santos',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '10:00',
          'paciente_nome': 'Fernanda Lima',
          'profissional': 'Dra. Juliana',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
        {
          'horario': '14:00',
          'paciente_nome': 'Roberto Alves',
          'profissional': 'Dr. Marcos',
          'tipo': 'Avaliação',
          'status': 'Aguardando',
        },
      ],
      // Terça-feira (dia atual do Figma)
      '2026-05-12': [
        {
          'horario': '09:00',
          'paciente_nome': 'Marina Vasconcelos',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '09:30',
          'paciente_nome': 'Pedro Henrique Silva',
          'profissional': 'Dra. Juliana',
          'tipo': 'Retorno',
          'status': 'Em atendimento',
        },
        {
          'horario': '10:00',
          'paciente_nome': 'Camila Souza',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '10:30',
          'paciente_nome': 'Diego Macêdo',
          'profissional': 'Dra. Juliana',
          'tipo': 'Avaliação',
          'status': 'Aguardando',
        },
        {
          'horario': '11:00',
          'paciente_nome': 'Ana Beatriz Carneiro',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Cancelado',
        },
        {
          'horario': '11:30',
          'paciente_nome': 'Lucas Albuquerque',
          'profissional': 'Dra. Juliana',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
        {
          'horario': '14:00',
          'paciente_nome': 'Fernanda Castro',
          'profissional': 'Dr. Marco',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '15:00',
          'paciente_nome': 'Bruno Araújo',
          'profissional': 'Dr. Rafael',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
        {
          'horario': '16:00',
          'paciente_nome': 'Patrícia Gomes',
          'profissional': 'Dra. Juliana',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
      ],
      // Quarta-feira
      '2026-05-13': [
        {
          'horario': '08:00',
          'paciente_nome': 'João Pedro Costa',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '09:00',
          'paciente_nome': 'Mariana Santos',
          'profissional': 'Dra. Juliana',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
        {
          'horario': '10:30',
          'paciente_nome': 'Ricardo Oliveira',
          'profissional': 'Dr. Marcos',
          'tipo': 'Consulta',
          'status': 'Aguardando',
        },
        {
          'horario': '14:00',
          'paciente_nome': 'Juliana Ferreira',
          'profissional': 'Dr. Rafael',
          'tipo': 'Avaliação',
          'status': 'Confirmado',
        },
      ],
      // Quinta-feira
      '2026-05-14': [
        {
          'horario': '09:00',
          'paciente_nome': 'André Luiz Silva',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '10:00',
          'paciente_nome': 'Beatriz Almeida',
          'profissional': 'Dra. Juliana',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
        {
          'horario': '11:00',
          'paciente_nome': 'Gabriel Rocha',
          'profissional': 'Dr. Marcos',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '15:00',
          'paciente_nome': 'Larissa Mendes',
          'profissional': 'Dra. Juliana',
          'tipo': 'Avaliação',
          'status': 'Aguardando',
        },
        {
          'horario': '16:00',
          'paciente_nome': 'Thiago Barbosa',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
      ],
      // Sexta-feira
      '2026-05-15': [
        {
          'horario': '08:30',
          'paciente_nome': 'Isabela Costa',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '09:30',
          'paciente_nome': 'Leonardo Dias',
          'profissional': 'Dra. Juliana',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
        {
          'horario': '10:30',
          'paciente_nome': 'Amanda Rodrigues',
          'profissional': 'Dr. Marcos',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '14:00',
          'paciente_nome': 'Felipe Martins',
          'profissional': 'Dr. Rafael',
          'tipo': 'Avaliação',
          'status': 'Aguardando',
        },
        {
          'horario': '15:30',
          'paciente_nome': 'Natália Souza',
          'profissional': 'Dra. Juliana',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '16:30',
          'paciente_nome': 'Rodrigo Lima',
          'profissional': 'Dr. Rafael',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
      ],
      // Sábado
      '2026-05-16': [
        {
          'horario': '09:00',
          'paciente_nome': 'Vanessa Cardoso',
          'profissional': 'Dr. Rafael',
          'tipo': 'Consulta',
          'status': 'Confirmado',
        },
        {
          'horario': '10:00',
          'paciente_nome': 'Marcelo Pereira',
          'profissional': 'Dra. Juliana',
          'tipo': 'Retorno',
          'status': 'Confirmado',
        },
      ],
      // Domingo (sem atendimentos)
      '2026-05-17': [],
    },
  };
}
