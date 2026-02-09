import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/biodiversity_entry.dart';
import '../repositories/biodiversity_repository.dart';

/// Use case for adding a new biodiversity entry
class AddBiodiversityEntry
    implements UseCase<BiodiversityEntry, AddEntryParams> {
  final BiodiversityRepository repository;

  AddBiodiversityEntry(this.repository);

  @override
  Future<Either<Failure, BiodiversityEntry>> call(AddEntryParams params) async {
    return await repository.addEntry(params.entry);
  }
}

/// Parameters for [AddBiodiversityEntry] use case
class AddEntryParams extends Equatable {
  final BiodiversityEntry entry;

  const AddEntryParams({required this.entry});

  @override
  List<Object?> get props => [entry];
}
