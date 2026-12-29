// This is a generated file - do not edit.
//
// Generated from mkdictator/v1/input.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use actionDescriptor instead')
const Action$json = {
  '1': 'Action',
  '2': [
    {'1': 'ACTION_UNSPECIFIED', '2': 0},
    {'1': 'ACTION_PRESS', '2': 1},
    {'1': 'ACTION_RELEASE', '2': 2},
    {'1': 'ACTION_CLICK', '2': 3},
  ],
};

/// Descriptor for `Action`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List actionDescriptor = $convert.base64Decode(
    'CgZBY3Rpb24SFgoSQUNUSU9OX1VOU1BFQ0lGSUVEEAASEAoMQUNUSU9OX1BSRVNTEAESEgoOQU'
    'NUSU9OX1JFTEVBU0UQAhIQCgxBQ1RJT05fQ0xJQ0sQAw==');

@$core.Deprecated('Use buttonDescriptor instead')
const Button$json = {
  '1': 'Button',
  '2': [
    {'1': 'BUTTON_UNSPECIFIED', '2': 0},
    {'1': 'BUTTON_LEFT', '2': 1},
    {'1': 'BUTTON_RIGHT', '2': 2},
    {'1': 'BUTTON_MIDDLE', '2': 3},
    {'1': 'BUTTON_BACK', '2': 4},
    {'1': 'BUTTON_FORWARD', '2': 5},
  ],
};

/// Descriptor for `Button`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List buttonDescriptor = $convert.base64Decode(
    'CgZCdXR0b24SFgoSQlVUVE9OX1VOU1BFQ0lGSUVEEAASDwoLQlVUVE9OX0xFRlQQARIQCgxCVV'
    'RUT05fUklHSFQQAhIRCg1CVVRUT05fTUlERExFEAMSDwoLQlVUVE9OX0JBQ0sQBBISCg5CVVRU'
    'T05fRk9SV0FSRBAF');

@$core.Deprecated('Use clientPacketDescriptor instead')
const ClientPacket$json = {
  '1': 'ClientPacket',
  '2': [
    {
      '1': 'events',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mkdictator.v1.Event',
      '10': 'events'
    },
  ],
};

/// Descriptor for `ClientPacket`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clientPacketDescriptor = $convert.base64Decode(
    'CgxDbGllbnRQYWNrZXQSLAoGZXZlbnRzGAEgAygLMhQubWtkaWN0YXRvci52MS5FdmVudFIGZX'
    'ZlbnRz');

@$core.Deprecated('Use eventDescriptor instead')
const Event$json = {
  '1': 'Event',
  '2': [
    {
      '1': 'pointer_move',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.PointerMove',
      '9': 0,
      '10': 'pointerMove'
    },
    {
      '1': 'pointer_button',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.PointerButton',
      '9': 0,
      '10': 'pointerButton'
    },
    {
      '1': 'scroll',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.Scroll',
      '9': 0,
      '10': 'scroll'
    },
    {
      '1': 'key',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.Key',
      '9': 0,
      '10': 'key'
    },
    {
      '1': 'text',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.Text',
      '9': 0,
      '10': 'text'
    },
    {
      '1': 'release_all',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.ReleaseAll',
      '9': 0,
      '10': 'releaseAll'
    },
    {
      '1': 'ping',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.Ping',
      '9': 0,
      '10': 'ping'
    },
  ],
  '8': [
    {'1': 'kind'},
  ],
};

/// Descriptor for `Event`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List eventDescriptor = $convert.base64Decode(
    'CgVFdmVudBI/Cgxwb2ludGVyX21vdmUYASABKAsyGi5ta2RpY3RhdG9yLnYxLlBvaW50ZXJNb3'
    'ZlSABSC3BvaW50ZXJNb3ZlEkUKDnBvaW50ZXJfYnV0dG9uGAIgASgLMhwubWtkaWN0YXRvci52'
    'MS5Qb2ludGVyQnV0dG9uSABSDXBvaW50ZXJCdXR0b24SLwoGc2Nyb2xsGAMgASgLMhUubWtkaW'
    'N0YXRvci52MS5TY3JvbGxIAFIGc2Nyb2xsEiYKA2tleRgEIAEoCzISLm1rZGljdGF0b3IudjEu'
    'S2V5SABSA2tleRIpCgR0ZXh0GAUgASgLMhMubWtkaWN0YXRvci52MS5UZXh0SABSBHRleHQSPA'
    'oLcmVsZWFzZV9hbGwYBiABKAsyGS5ta2RpY3RhdG9yLnYxLlJlbGVhc2VBbGxIAFIKcmVsZWFz'
    'ZUFsbBIpCgRwaW5nGAcgASgLMhMubWtkaWN0YXRvci52MS5QaW5nSABSBHBpbmdCBgoEa2luZA'
    '==');

@$core.Deprecated('Use pointerMoveDescriptor instead')
const PointerMove$json = {
  '1': 'PointerMove',
  '2': [
    {'1': 'dx', '3': 1, '4': 1, '5': 2, '10': 'dx'},
    {'1': 'dy', '3': 2, '4': 1, '5': 2, '10': 'dy'},
  ],
};

/// Descriptor for `PointerMove`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pointerMoveDescriptor = $convert.base64Decode(
    'CgtQb2ludGVyTW92ZRIOCgJkeBgBIAEoAlICZHgSDgoCZHkYAiABKAJSAmR5');

@$core.Deprecated('Use pointerButtonDescriptor instead')
const PointerButton$json = {
  '1': 'PointerButton',
  '2': [
    {
      '1': 'button',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.mkdictator.v1.Button',
      '10': 'button'
    },
    {
      '1': 'action',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.mkdictator.v1.Action',
      '10': 'action'
    },
    {
      '1': 'motion',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.MotionTotals',
      '10': 'motion'
    },
  ],
};

/// Descriptor for `PointerButton`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pointerButtonDescriptor = $convert.base64Decode(
    'Cg1Qb2ludGVyQnV0dG9uEi0KBmJ1dHRvbhgBIAEoDjIVLm1rZGljdGF0b3IudjEuQnV0dG9uUg'
    'ZidXR0b24SLQoGYWN0aW9uGAIgASgOMhUubWtkaWN0YXRvci52MS5BY3Rpb25SBmFjdGlvbhIz'
    'CgZtb3Rpb24YAyABKAsyGy5ta2RpY3RhdG9yLnYxLk1vdGlvblRvdGFsc1IGbW90aW9u');

@$core.Deprecated('Use scrollDescriptor instead')
const Scroll$json = {
  '1': 'Scroll',
  '2': [
    {'1': 'dx', '3': 1, '4': 1, '5': 2, '10': 'dx'},
    {'1': 'dy', '3': 2, '4': 1, '5': 2, '10': 'dy'},
    {'1': 'finish', '3': 3, '4': 1, '5': 8, '10': 'finish'},
  ],
};

/// Descriptor for `Scroll`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List scrollDescriptor = $convert.base64Decode(
    'CgZTY3JvbGwSDgoCZHgYASABKAJSAmR4Eg4KAmR5GAIgASgCUgJkeRIWCgZmaW5pc2gYAyABKA'
    'hSBmZpbmlzaA==');

@$core.Deprecated('Use keyDescriptor instead')
const Key$json = {
  '1': 'Key',
  '2': [
    {'1': 'hid_usage', '3': 1, '4': 1, '5': 13, '10': 'hidUsage'},
    {
      '1': 'action',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.mkdictator.v1.Action',
      '10': 'action'
    },
  ],
};

/// Descriptor for `Key`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keyDescriptor = $convert.base64Decode(
    'CgNLZXkSGwoJaGlkX3VzYWdlGAEgASgNUghoaWRVc2FnZRItCgZhY3Rpb24YAiABKA4yFS5ta2'
    'RpY3RhdG9yLnYxLkFjdGlvblIGYWN0aW9u');

@$core.Deprecated('Use textDescriptor instead')
const Text$json = {
  '1': 'Text',
  '2': [
    {'1': 'text', '3': 1, '4': 1, '5': 9, '10': 'text'},
  ],
};

/// Descriptor for `Text`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List textDescriptor =
    $convert.base64Decode('CgRUZXh0EhIKBHRleHQYASABKAlSBHRleHQ=');

@$core.Deprecated('Use releaseAllDescriptor instead')
const ReleaseAll$json = {
  '1': 'ReleaseAll',
};

/// Descriptor for `ReleaseAll`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List releaseAllDescriptor =
    $convert.base64Decode('CgpSZWxlYXNlQWxs');

@$core.Deprecated('Use pingDescriptor instead')
const Ping$json = {
  '1': 'Ping',
  '2': [
    {'1': 'nonce', '3': 1, '4': 1, '5': 4, '10': 'nonce'},
  ],
};

/// Descriptor for `Ping`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pingDescriptor =
    $convert.base64Decode('CgRQaW5nEhQKBW5vbmNlGAEgASgEUgVub25jZQ==');

@$core.Deprecated('Use serverPacketDescriptor instead')
const ServerPacket$json = {
  '1': 'ServerPacket',
  '2': [
    {
      '1': 'welcome',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.Welcome',
      '9': 0,
      '10': 'welcome'
    },
    {
      '1': 'pong',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.Pong',
      '9': 0,
      '10': 'pong'
    },
    {
      '1': 'error',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.Error',
      '9': 0,
      '10': 'error'
    },
  ],
  '8': [
    {'1': 'kind'},
  ],
};

/// Descriptor for `ServerPacket`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List serverPacketDescriptor = $convert.base64Decode(
    'CgxTZXJ2ZXJQYWNrZXQSMgoHd2VsY29tZRgBIAEoCzIWLm1rZGljdGF0b3IudjEuV2VsY29tZU'
    'gAUgd3ZWxjb21lEikKBHBvbmcYAiABKAsyEy5ta2RpY3RhdG9yLnYxLlBvbmdIAFIEcG9uZxIs'
    'CgVlcnJvchgDIAEoCzIULm1rZGljdGF0b3IudjEuRXJyb3JIAFIFZXJyb3JCBgoEa2luZA==');

@$core.Deprecated('Use welcomeDescriptor instead')
const Welcome$json = {
  '1': 'Welcome',
  '2': [
    {'1': 'protocol_version', '3': 1, '4': 1, '5': 13, '10': 'protocolVersion'},
    {'1': 'session_id', '3': 2, '4': 1, '5': 6, '10': 'sessionId'},
    {'1': 'udp_port', '3': 3, '4': 1, '5': 13, '10': 'udpPort'},
    {'1': 'platform', '3': 4, '4': 1, '5': 9, '10': 'platform'},
  ],
};

/// Descriptor for `Welcome`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List welcomeDescriptor = $convert.base64Decode(
    'CgdXZWxjb21lEikKEHByb3RvY29sX3ZlcnNpb24YASABKA1SD3Byb3RvY29sVmVyc2lvbhIdCg'
    'pzZXNzaW9uX2lkGAIgASgGUglzZXNzaW9uSWQSGQoIdWRwX3BvcnQYAyABKA1SB3VkcFBvcnQS'
    'GgoIcGxhdGZvcm0YBCABKAlSCHBsYXRmb3Jt');

@$core.Deprecated('Use pongDescriptor instead')
const Pong$json = {
  '1': 'Pong',
  '2': [
    {'1': 'nonce', '3': 1, '4': 1, '5': 4, '10': 'nonce'},
  ],
};

/// Descriptor for `Pong`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pongDescriptor =
    $convert.base64Decode('CgRQb25nEhQKBW5vbmNlGAEgASgEUgVub25jZQ==');

@$core.Deprecated('Use errorDescriptor instead')
const Error$json = {
  '1': 'Error',
  '2': [
    {'1': 'message', '3': 1, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `Error`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List errorDescriptor =
    $convert.base64Decode('CgVFcnJvchIYCgdtZXNzYWdlGAEgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use motionTotalsDescriptor instead')
const MotionTotals$json = {
  '1': 'MotionTotals',
  '2': [
    {'1': 'seq', '3': 1, '4': 1, '5': 4, '10': 'seq'},
    {'1': 'total_x', '3': 2, '4': 1, '5': 1, '10': 'totalX'},
    {'1': 'total_y', '3': 3, '4': 1, '5': 1, '10': 'totalY'},
  ],
};

/// Descriptor for `MotionTotals`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List motionTotalsDescriptor = $convert.base64Decode(
    'CgxNb3Rpb25Ub3RhbHMSEAoDc2VxGAEgASgEUgNzZXESFwoHdG90YWxfeBgCIAEoAVIGdG90YW'
    'xYEhcKB3RvdGFsX3kYAyABKAFSBnRvdGFsWQ==');

@$core.Deprecated('Use motionDatagramDescriptor instead')
const MotionDatagram$json = {
  '1': 'MotionDatagram',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 6, '10': 'sessionId'},
    {
      '1': 'motion',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mkdictator.v1.MotionTotals',
      '10': 'motion'
    },
  ],
};

/// Descriptor for `MotionDatagram`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List motionDatagramDescriptor = $convert.base64Decode(
    'Cg5Nb3Rpb25EYXRhZ3JhbRIdCgpzZXNzaW9uX2lkGAEgASgGUglzZXNzaW9uSWQSMwoGbW90aW'
    '9uGAIgASgLMhsubWtkaWN0YXRvci52MS5Nb3Rpb25Ub3RhbHNSBm1vdGlvbg==');
