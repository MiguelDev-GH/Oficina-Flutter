// especies_data.dart

import 'package:cerradovivo/models/especie.dart';

final List<Especie> especiesCerrado = [
  Especie(
    nome: 'Tigre',
    nomeCientifico: 'Panthera tigris',
    tipo: TipoEspecie.fauna,
    status: 'CR',
    descricao: 'Tigre é um felino da família dos felinos, nativo da Ásia.',
  ),
  Especie(
    nome: 'Panda Gigante',
    nomeCientifico: 'Ailuropoda melanoleuca',
    tipo: TipoEspecie.fauna,
    status: 'VU',
    descricao: 'Panda Gigante é um mamífero que vive em florestas de bambu na China.',
  ),
  Especie(
    nome: 'Orquídea',
    nomeCientifico: 'Orchidaceae',
    tipo: TipoEspecie.flora,
    status: 'EN',
    descricao: 'Orquídea é uma família de plantas que se destaca por sua beleza e diversidade.',
  ),
  Especie(
    nome: 'Cavalo',
    nomeCientifico: 'Equus caballus',
    tipo: TipoEspecie.fauna,
    status: 'LC',
    descricao: 'um mamífero herbívoro de grande porte, da família Equidae, adaptado para correr em áreas abertas e viver em grupo.',
  ),
];