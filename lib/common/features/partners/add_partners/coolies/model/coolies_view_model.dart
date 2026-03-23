import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';

class CooliesViewModel extends ViewModel {
  final List<AddPartnersItemViewModel> coolies;
  CooliesViewModel({required this.coolies});
  @override
  List<Object?> get props => [];
}
