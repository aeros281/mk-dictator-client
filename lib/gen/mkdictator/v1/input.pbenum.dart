// This is a generated file - do not edit.
//
// Generated from mkdictator/v1/input.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Action extends $pb.ProtobufEnum {
  static const Action ACTION_UNSPECIFIED =
      Action._(0, _omitEnumNames ? '' : 'ACTION_UNSPECIFIED');
  static const Action ACTION_PRESS =
      Action._(1, _omitEnumNames ? '' : 'ACTION_PRESS');
  static const Action ACTION_RELEASE =
      Action._(2, _omitEnumNames ? '' : 'ACTION_RELEASE');

  /// Press immediately followed by release.
  static const Action ACTION_CLICK =
      Action._(3, _omitEnumNames ? '' : 'ACTION_CLICK');

  static const $core.List<Action> values = <Action>[
    ACTION_UNSPECIFIED,
    ACTION_PRESS,
    ACTION_RELEASE,
    ACTION_CLICK,
  ];

  static final $core.List<Action?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Action? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Action._(super.value, super.name);
}

class Button extends $pb.ProtobufEnum {
  static const Button BUTTON_UNSPECIFIED =
      Button._(0, _omitEnumNames ? '' : 'BUTTON_UNSPECIFIED');
  static const Button BUTTON_LEFT =
      Button._(1, _omitEnumNames ? '' : 'BUTTON_LEFT');
  static const Button BUTTON_RIGHT =
      Button._(2, _omitEnumNames ? '' : 'BUTTON_RIGHT');
  static const Button BUTTON_MIDDLE =
      Button._(3, _omitEnumNames ? '' : 'BUTTON_MIDDLE');
  static const Button BUTTON_BACK =
      Button._(4, _omitEnumNames ? '' : 'BUTTON_BACK');
  static const Button BUTTON_FORWARD =
      Button._(5, _omitEnumNames ? '' : 'BUTTON_FORWARD');

  static const $core.List<Button> values = <Button>[
    BUTTON_UNSPECIFIED,
    BUTTON_LEFT,
    BUTTON_RIGHT,
    BUTTON_MIDDLE,
    BUTTON_BACK,
    BUTTON_FORWARD,
  ];

  static final $core.List<Button?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static Button? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Button._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
