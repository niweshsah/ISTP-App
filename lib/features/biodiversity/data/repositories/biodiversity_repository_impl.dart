import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/biodiversity_entry.dart';
import '../../domain/repositories/biodiversity_repository.dart';
import '../datasources/biodiversity_local_datasource.dart';

/// Implementation of [BiodiversityRepository]
/// Acts as a mediator between domain layer and data sources
class BiodiversityRepositoryImpl implements BiodiversityRepository {
  final BiodiversityLocalDataSource localDataSource;

  BiodiversityRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, BiodiversityEntry>> addEntry(
    BiodiversityEntry entry,
  ) async {
    try {
      final result = await localDataSource.addEntry(entry);
      return Right(result.toEntity());
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<BiodiversityEntry>>> getAllEntries() async {
    try {
      final result = await localDataSource.getAllEntries();
      return Right(result.map((model) => model.toEntity()).toList());
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BiodiversityEntry>> getEntry(String id) async {
    try {
      final result = await localDataSource.getEntry(id);
      return Right(result.toEntity());
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> deleteEntry(String id) async {
    try {
      final result = await localDataSource.deleteEntry(id);
      return Right(result);
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, BiodiversityEntry>> updateEntry(
    BiodiversityEntry entry,
  ) async {
    try {
      final result = await localDataSource.updateEntry(entry);
      return Right(result.toEntity());
    } on DatabaseException catch (e) {
      return Left(DatabaseFailure(e.message));
    } catch (e) {
      return Left(UnexpectedFailure(e.toString()));
    }
  }
}
