import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';

class BuyersViewModel extends ViewModel {
  final List<AddPartnersItemViewModel> buyers;
  BuyersViewModel({required this.buyers});

  @override
  List<Object?> get props => [];
}
