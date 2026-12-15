//  Skyle API
//
//  Created by Konstantin Wachendorff.
//  Copyright © 2022 eyeV GmbH. All rights reserved.
//

import 'package:skyle_api/api.dart';
import 'package:skyle_api/src/generated/Skyle.pb.dart';
import 'package:test/expect.dart';
import 'package:test/scaffolding.dart';

void main() {
  group('test', () {
    test('toIPadOptionsIPadModel', () {
      for (final model in IPadModel.values) {
        final otherModel = model.toIPadOptionsIPadModel();
        final otherOtherModel = IPadModel.fromIPadOptionsIPadModel(otherModel);
        print('${model.name} == ${otherOtherModel.name}');
        expect(model, otherOtherModel);
      }
    });

    test('fromIPadOptionsIPadModel', () {
      for (final model in IPadOptions_iPadModel.values) {
        final otherModel = IPadModel.fromIPadOptionsIPadModel(model);
        final otherOtherModel = otherModel.toIPadOptionsIPadModel();
        print('${model.name} == ${otherOtherModel.name}');
        expect(model, otherOtherModel);
      }
    });

    test('iPad Air (M4) has the same display as iPad Air (M3)', () {
      expect(IPadModel.iPad16_8.screenSizeMM, IPadModel.iPad15_3.screenSizeMM);
      expect(IPadModel.iPad16_9.screenSizeMM, IPadModel.iPad15_4.screenSizeMM);
      expect(IPadModel.iPad16_10.screenSizeMM, IPadModel.iPad15_5.screenSizeMM);
      expect(IPadModel.iPad16_11.screenSizeMM, IPadModel.iPad15_6.screenSizeMM);
      expect(IPadModel.iPad16_8.label, 'iPad Air 11-inch (M4)');
      expect(IPadModel.iPad16_10.label, 'iPad Air 13-inch (M4)');
    });

    test('iPad mini (A20 Pro) display', () {
      expect(IPadModel.iPad19_1.screenSizePixel, (2316, 1512));
      expect(IPadModel.iPad19_2.pixelPerInch, 326);
      expect(IPadModel.iPad19_1.hasMoreSpaceAsDisplayZoom, isFalse);
      expect(IPadModel.iPad19_1.substitute, IPadModel.iPad13_1);
      expect(IPadModel.iPad19_1.label, 'iPad mini (A20 Pro)');
    });
  });
}

class IpadModelTest {
  static void run(TestClient client, TestServer server) {}
}
