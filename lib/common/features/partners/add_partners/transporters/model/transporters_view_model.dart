import 'package:clean_framework/clean_framework.dart';
import 'package:learn_app/common/features/partners/add_partners/model/add_partners_view_model.dart';

class TransportersViewModel extends ViewModel {
  final List<AddPartnersItemViewModel> transporter;
  TransportersViewModel({required this.transporter});
  @override
  List<Object?> get props => [];
}
