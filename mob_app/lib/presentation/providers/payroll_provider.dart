import 'package:flutter/foundation.dart';
import '../../domain/entities/salary.dart';
import '../../domain/usecases/get_salaries_usecase.dart';
import '../../domain/usecases/set_salary_usecase.dart';
import '../../domain/usecases/get_my_salary_usecase.dart';
import '../../../core/exceptions.dart';

class PayrollProvider extends ChangeNotifier {
  final GetSalariesUseCase _getSalariesUseCase;
  final SetSalaryUseCase _setSalaryUseCase;
  final GetMySalaryUseCase _getMySalaryUseCase;

  PayrollProvider({
    required GetSalariesUseCase getSalariesUseCase,
    required SetSalaryUseCase setSalaryUseCase,
    required GetMySalaryUseCase getMySalaryUseCase,
  })  : _getSalariesUseCase = getSalariesUseCase,
        _setSalaryUseCase = setSalaryUseCase,
        _getMySalaryUseCase = getMySalaryUseCase;

  List<Salary> _salaries = [];
  bool _isLoading = false;
  String? _error;
  double? _mySalary;

  List<Salary> get salaries => _salaries;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double? get mySalary => _mySalary;

  Future<void> getSalaries() async {
    _setLoading(true);
    _clearError();

    try {
      _salaries = await _getSalariesUseCase.execute();
      notifyListeners();
    } on AuthorizationException catch (e) {
      _setError(e.message);
    } on NetworkException catch (e) {
      _setError(e.message);
    } on ServerException catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('An unexpected error occurred while loading salaries');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> setSalary(int employeeId, double baseSalary, DateTime effectiveDate) async {
    _setLoading(true);
    _clearError();

    try {
      await _setSalaryUseCase.execute(employeeId, baseSalary, effectiveDate);
      
      // Refresh the salaries list after setting
      await getSalaries();
    } on AuthorizationException catch (e) {
      _setError(e.message);
    } on NetworkException catch (e) {
      _setError(e.message);
    } on ServerException catch (e) {
      _setError(e.message);
    } on ValidationException catch (e) {
      _setError(e.message);
    } on ArgumentError catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('An unexpected error occurred while setting salary');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> getMySalary() async {
    _setLoading(true);
    _clearError();

    try {
      _mySalary = await _getMySalaryUseCase.execute();
      notifyListeners();
    } on AuthorizationException catch (e) {
      _setError(e.message);
    } on NetworkException catch (e) {
      _setError(e.message);
    } on ServerException catch (e) {
      _setError(e.message);
    } catch (e) {
      _setError('An unexpected error occurred while loading your salary');
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _clearError();
  }
}
