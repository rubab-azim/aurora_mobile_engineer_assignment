
import 'package:aurora_image_app/core/utils/constants/api_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../src/data/image_repository_impl.dart';
import '../../../src/domain/image_repository.dart';
import '../../../src/presentation/cubit/image_cubit.dart';
import '../network/api_service.dart';

part 'injection_container.dart';