import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';

class SellersViewModel extends ViewModel {
  final List<AddPartnersItemViewModel> viewModelcode;
  SellersViewModel({required this.viewModelcode});
  @override
  List<Object?> get props => [];
}
