import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/biodiversity_repository.dart';

/// Use case for deleting a biodiversity entry
class DeleteBiodiversityEntry implements UseCase<bool, DeleteEntryParams> {
  final BiodiversityRepository repository;

  DeleteBiodiversityEntry(this.repository);

  @override
  Future<Either<Failure, bool>> call(DeleteEntryParams params) async {
    return await repository.deleteEntry(params.id);
  }
}

/// Parameters for [DeleteBiodiversityEntry] use case
class DeleteEntryParams extends Equatable {
  final String id;

  const DeleteEntryParams({required this.id});

  @override
  List<Object?> get props => [id];
}
