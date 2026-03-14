import '../entities/salary.dart';
import '../repositories/payroll_repository.dart';

class GetSalariesUseCase {
  final PayrollRepository _repository;

  GetSalariesUseCase(this._repository);

  Future<List<Salary>> execute() async {
    return await _repository.getSalaries();
  }
}
