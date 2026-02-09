import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/biodiversity_entry.dart';

/// Abstract repository interface for biodiversity entries
/// This defines the contract that any data source implementation must follow
abstract class BiodiversityRepository {
  /// Adds a new biodiversity entry
  /// Returns the added entry on success or a [Failure] on error
  Future<Either<Failure, BiodiversityEntry>> addEntry(BiodiversityEntry entry);

  /// Gets all biodiversity entries
  /// Returns a list of entries on success or a [Failure] on error
  Future<Either<Failure, List<BiodiversityEntry>>> getAllEntries();

  /// Gets a specific biodiversity entry by ID
  /// Returns the entry on success or a [Failure] on error
  Future<Either<Failure, BiodiversityEntry>> getEntry(String id);

  /// Deletes a biodiversity entry by ID
  /// Returns true on success or a [Failure] on error
  Future<Either<Failure, bool>> deleteEntry(String id);

  /// Updates an existing biodiversity entry
  /// Returns the updated entry on success or a [Failure] on error
  Future<Either<Failure, BiodiversityEntry>> updateEntry(
    BiodiversityEntry entry,
  );
}
