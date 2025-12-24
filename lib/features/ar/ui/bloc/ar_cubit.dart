
import 'package:ar_flutter_v1/features/ar/ui/bloc/state/ar_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/ar_channel_service.dart';

class ArCubit extends Cubit<ArState> {
  ArCubit() : super(ArState());

  Future<void> checkArSupport() async {
    final supported = await ArChannelService.checkSupport();
    emit(state.copyWith(isSupported: supported));
  }

  Future<void> openAr() async {
    await ArChannelService.openArView();
  }
}
