import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/biodiversity_entry.dart';
import '../repositories/biodiversity_repository.dart';

/// Use case for getting all biodiversity entries
class GetAllBiodiversityEntries
    implements UseCase<List<BiodiversityEntry>, NoParams> {
  final BiodiversityRepository repository;

  GetAllBiodiversityEntries(this.repository);

  @override
  Future<Either<Failure, List<BiodiversityEntry>>> call(NoParams params) async {
    return await repository.getAllEntries();
  }
}
