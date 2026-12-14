import 'package:flutter_test/flutter_test.dart';
import 'package:plugin_helper/widgets/phone_number/src/utils/phone_number.dart';
import 'package:plugin_helper/widgets/phone_number/src/utils/phone_number/phone_number_util.dart';

void main() {
  test('validates, normalizes, and formats an Australian mobile', () async {
    expect(
      await PhoneNumberUtil.isValidNumber(
        phoneNumber: '0412345678',
        isoCode: 'au',
      ),
      isTrue,
    );
    expect(
      await PhoneNumberUtil.isValidNumber(phoneNumber: '1', isoCode: 'AU'),
      isFalse,
    );
    expect(
      await PhoneNumberUtil.isValidNumber(
        phoneNumber: 'not-a-number',
        isoCode: 'AU',
      ),
      isFalse,
    );

    expect(
      await PhoneNumberUtil.normalizePhoneNumber(
        phoneNumber: '0412345678',
        isoCode: 'AU',
      ),
      '+61412345678',
    );

    final info = await PhoneNumberUtil.getRegionInfo(
      phoneNumber: '+61412345678',
      isoCode: 'AU',
    );
    expect(info.regionPrefix, '61');
    expect(info.isoCode, 'AU');
    expect(info.formattedPhoneNumber, isNotEmpty);

    final type = await PhoneNumberUtil.getNumberType(
      phoneNumber: '+61412345678',
      isoCode: 'AU',
    );
    expect(type, PhoneNumberType.MOBILE);
    expect(type.value, 1);
    expect(PhoneNumberType.PAGER.value, 8);

    expect(
      await PhoneNumberUtil.formatAsYouType(
        phoneNumber: '+61412345678',
        isoCode: 'au',
      ),
      '+61 412 345 678',
    );
  });
}
