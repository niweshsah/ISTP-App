import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/biodiversity_entry.dart';
import '../repositories/biodiversity_repository.dart';

/// Use case for getting a specific biodiversity entry by ID
class GetBiodiversityEntry
    implements UseCase<BiodiversityEntry, GetEntryParams> {
  final BiodiversityRepository repository;

  GetBiodiversityEntry(this.repository);

  @override
  Future<Either<Failure, BiodiversityEntry>> call(GetEntryParams params) async {
    return await repository.getEntry(params.id);
  }
}

/// Parameters for [GetBiodiversityEntry] use case
class GetEntryParams extends Equatable {
  final String id;

  const GetEntryParams({required this.id});

  @override
  List<Object?> get props => [id];
}
