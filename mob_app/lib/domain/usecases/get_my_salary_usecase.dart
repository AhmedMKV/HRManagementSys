import '../repositories/payroll_repository.dart';

class GetMySalaryUseCase {
  final PayrollRepository _repository;

  GetMySalaryUseCase(this._repository);

  Future<double?> execute() async {
    return await _repository.getMySalary();
  }
}
