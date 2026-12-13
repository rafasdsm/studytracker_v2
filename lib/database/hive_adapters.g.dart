// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hive_adapters.dart';

// **************************************************************************
// AdaptersGenerator
// **************************************************************************

class MateriaAdapter extends TypeAdapter<Materia> {
  @override
  final typeId = 0;

  @override
  Materia read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0,
        field1,
        field2,
        field3,
        field4,
        field5,
        field6,
        field7,
        field8,
        field9;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        case 5:
          field5 = reader.read();
        case 6:
          field6 = reader.read();
        case 7:
          field7 = reader.read();
        case 8:
          field8 = reader.read();
        case 9:
          field9 = reader.read();
        default:
          reader.read();
      }
    }
    return Materia(
      nome: field0 as String,
      diassemana: (field4 as List).cast<int>(),
      professor: field1 as String,
      cargadiaria: (field6 as num).toInt(),
      cargatotal: (field5 as num).toInt(),
      media_minima: (field8 as num).toDouble(),
      notas: (field2 as List?)?.cast<Nota>(),
      presencas: (field3 as List?)?.cast<Presenca>(),
      percentual_falta: (field7 as num?)?.toDouble(),
    )..status = field9 as StatusMateria;
  }

  @override
  void write(BinaryWriter writer, Materia obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.nome)
      ..writeByte(1)
      ..write(obj.professor)
      ..writeByte(2)
      ..write(obj.notas)
      ..writeByte(3)
      ..write(obj.presencas)
      ..writeByte(4)
      ..write(obj.diassemana)
      ..writeByte(5)
      ..write(obj.cargatotal)
      ..writeByte(6)
      ..write(obj.cargadiaria)
      ..writeByte(7)
      ..write(obj.percentual_falta)
      ..writeByte(8)
      ..write(obj.media_minima)
      ..writeByte(9)
      ..write(obj.status);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MateriaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NotaAdapter extends TypeAdapter<Nota> {
  @override
  final typeId = 1;

  @override
  Nota read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2, field3, field4, field5;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        case 3:
          field3 = reader.read();
        case 4:
          field4 = reader.read();
        case 5:
          field5 = reader.read();
        default:
          reader.read();
      }
    }
    return Nota(
      materia_id: field0 as String,
      nome: field1 as String,
      nota: (field2 as num).toDouble(),
      peso: (field3 as num).toInt(),
      data: field4 as DateTime,
      tipo: field5 as NotaTipo,
    );
  }

  @override
  void write(BinaryWriter writer, Nota obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.materia_id)
      ..writeByte(1)
      ..write(obj.nome)
      ..writeByte(2)
      ..write(obj.nota)
      ..writeByte(3)
      ..write(obj.peso)
      ..writeByte(4)
      ..write(obj.data)
      ..writeByte(5)
      ..write(obj.tipo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PresencaAdapter extends TypeAdapter<Presenca> {
  @override
  final typeId = 2;

  @override
  Presenca read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    dynamic field0, field1, field2;
    for (var i = 0; i < numOfFields; i++) {
      switch (reader.readByte()) {
        case 0:
          field0 = reader.read();
        case 1:
          field1 = reader.read();
        case 2:
          field2 = reader.read();
        default:
          reader.read();
      }
    }
    return Presenca(
      materiaid: field0 as String,
      tipo: field1 as PresencaTipo,
      data: field2 as DateTime,
    );
  }

  @override
  void write(BinaryWriter writer, Presenca obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.materiaid)
      ..writeByte(1)
      ..write(obj.tipo)
      ..writeByte(2)
      ..write(obj.data);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PresencaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class StatusMateriaAdapter extends TypeAdapter<StatusMateria> {
  @override
  final typeId = 3;

  @override
  StatusMateria read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return StatusMateria.Cursando;
      case 1:
        return StatusMateria.Aprovado;
      case 2:
        return StatusMateria.Reprovado;
      default:
        return StatusMateria.Cursando;
    }
  }

  @override
  void write(BinaryWriter writer, StatusMateria obj) {
    switch (obj) {
      case StatusMateria.Cursando:
        writer.writeByte(0);
      case StatusMateria.Aprovado:
        writer.writeByte(1);
      case StatusMateria.Reprovado:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StatusMateriaAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class NotaTipoAdapter extends TypeAdapter<NotaTipo> {
  @override
  final typeId = 4;

  @override
  NotaTipo read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return NotaTipo.Prova;
      case 1:
        return NotaTipo.Trabalho;
      case 2:
        return NotaTipo.Seminario;
      default:
        return NotaTipo.Prova;
    }
  }

  @override
  void write(BinaryWriter writer, NotaTipo obj) {
    switch (obj) {
      case NotaTipo.Prova:
        writer.writeByte(0);
      case NotaTipo.Trabalho:
        writer.writeByte(1);
      case NotaTipo.Seminario:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NotaTipoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PresencaTipoAdapter extends TypeAdapter<PresencaTipo> {
  @override
  final typeId = 5;

  @override
  PresencaTipo read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return PresencaTipo.Falta;
      case 1:
        return PresencaTipo.FaltaJustificada;
      case 2:
        return PresencaTipo.Presenca;
      default:
        return PresencaTipo.Falta;
    }
  }

  @override
  void write(BinaryWriter writer, PresencaTipo obj) {
    switch (obj) {
      case PresencaTipo.Falta:
        writer.writeByte(0);
      case PresencaTipo.FaltaJustificada:
        writer.writeByte(1);
      case PresencaTipo.Presenca:
        writer.writeByte(2);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PresencaTipoAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
