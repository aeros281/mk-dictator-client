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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'input.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'input.pbenum.dart';

/// One binary WebSocket message from client to server. Events run in order.
class ClientPacket extends $pb.GeneratedMessage {
  factory ClientPacket({
    $core.Iterable<Event>? events,
  }) {
    final result = ClientPacket._();
    if (events != null) result.events.addAll(events);
    return result;
  }

  ClientPacket._();

  factory ClientPacket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientPacket()..mergeFromBuffer(data, registry);
  factory ClientPacket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientPacket()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClientPacket',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: ClientPacket.$_createMessage)
    ..pPM<Event>(1, _omitFieldNames ? '' : 'events',
        subBuilder: Event.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientPacket clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientPacket copyWith(void Function(ClientPacket) updates) =>
      super.copyWith((message) => updates(message as ClientPacket))
          as ClientPacket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClientPacket() / ClientPacket.new instead')
  static ClientPacket create() => ClientPacket._();
  static $pb.GeneratedMessage $_createMessage() => ClientPacket._();
  @$core.override
  ClientPacket createEmptyInstance() => ClientPacket._();
  @$core.pragma('dart2js:noInline')
  static ClientPacket getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClientPacket>(
          ClientPacket.$_createMessage);
  static ClientPacket? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Event> get events => $_getList(0);
}

enum Event_Kind {
  pointerMove,
  pointerButton,
  scroll,
  key,
  text,
  releaseAll,
  ping,
  notSet
}

class Event extends $pb.GeneratedMessage {
  factory Event({
    PointerMove? pointerMove,
    PointerButton? pointerButton,
    Scroll? scroll,
    Key? key,
    Text? text,
    ReleaseAll? releaseAll,
    Ping? ping,
  }) {
    final result = Event._();
    if (pointerMove != null) result.pointerMove = pointerMove;
    if (pointerButton != null) result.pointerButton = pointerButton;
    if (scroll != null) result.scroll = scroll;
    if (key != null) result.key = key;
    if (text != null) result.text = text;
    if (releaseAll != null) result.releaseAll = releaseAll;
    if (ping != null) result.ping = ping;
    return result;
  }

  Event._();

  factory Event.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Event()..mergeFromBuffer(data, registry);
  factory Event.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Event()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Event_Kind> _Event_KindByTag = {
    1: Event_Kind.pointerMove,
    2: Event_Kind.pointerButton,
    3: Event_Kind.scroll,
    4: Event_Kind.key,
    5: Event_Kind.text,
    6: Event_Kind.releaseAll,
    7: Event_Kind.ping,
    0: Event_Kind.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Event',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Event.$_createMessage)
    ..oo(0, [1, 2, 3, 4, 5, 6, 7])
    ..aOM<PointerMove>(1, _omitFieldNames ? '' : 'pointerMove',
        subBuilder: PointerMove.$_createMessage)
    ..aOM<PointerButton>(2, _omitFieldNames ? '' : 'pointerButton',
        subBuilder: PointerButton.$_createMessage)
    ..aOM<Scroll>(3, _omitFieldNames ? '' : 'scroll',
        subBuilder: Scroll.$_createMessage)
    ..aOM<Key>(4, _omitFieldNames ? '' : 'key', subBuilder: Key.$_createMessage)
    ..aOM<Text>(5, _omitFieldNames ? '' : 'text',
        subBuilder: Text.$_createMessage)
    ..aOM<ReleaseAll>(6, _omitFieldNames ? '' : 'releaseAll',
        subBuilder: ReleaseAll.$_createMessage)
    ..aOM<Ping>(7, _omitFieldNames ? '' : 'ping',
        subBuilder: Ping.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Event clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Event copyWith(void Function(Event) updates) =>
      super.copyWith((message) => updates(message as Event)) as Event;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Event() / Event.new instead')
  static Event create() => Event._();
  static $pb.GeneratedMessage $_createMessage() => Event._();
  @$core.override
  Event createEmptyInstance() => Event._();
  @$core.pragma('dart2js:noInline')
  static Event getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Event>(Event.$_createMessage);
  static Event? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  Event_Kind whichKind() => _Event_KindByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  void clearKind() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  PointerMove get pointerMove => $_getN(0);
  @$pb.TagNumber(1)
  set pointerMove(PointerMove value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPointerMove() => $_has(0);
  @$pb.TagNumber(1)
  void clearPointerMove() => $_clearField(1);
  @$pb.TagNumber(1)
  PointerMove ensurePointerMove() => $_ensure(0);

  @$pb.TagNumber(2)
  PointerButton get pointerButton => $_getN(1);
  @$pb.TagNumber(2)
  set pointerButton(PointerButton value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPointerButton() => $_has(1);
  @$pb.TagNumber(2)
  void clearPointerButton() => $_clearField(2);
  @$pb.TagNumber(2)
  PointerButton ensurePointerButton() => $_ensure(1);

  @$pb.TagNumber(3)
  Scroll get scroll => $_getN(2);
  @$pb.TagNumber(3)
  set scroll(Scroll value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasScroll() => $_has(2);
  @$pb.TagNumber(3)
  void clearScroll() => $_clearField(3);
  @$pb.TagNumber(3)
  Scroll ensureScroll() => $_ensure(2);

  @$pb.TagNumber(4)
  Key get key => $_getN(3);
  @$pb.TagNumber(4)
  set key(Key value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearKey() => $_clearField(4);
  @$pb.TagNumber(4)
  Key ensureKey() => $_ensure(3);

  @$pb.TagNumber(5)
  Text get text => $_getN(4);
  @$pb.TagNumber(5)
  set text(Text value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasText() => $_has(4);
  @$pb.TagNumber(5)
  void clearText() => $_clearField(5);
  @$pb.TagNumber(5)
  Text ensureText() => $_ensure(4);

  @$pb.TagNumber(6)
  ReleaseAll get releaseAll => $_getN(5);
  @$pb.TagNumber(6)
  set releaseAll(ReleaseAll value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasReleaseAll() => $_has(5);
  @$pb.TagNumber(6)
  void clearReleaseAll() => $_clearField(6);
  @$pb.TagNumber(6)
  ReleaseAll ensureReleaseAll() => $_ensure(5);

  @$pb.TagNumber(7)
  Ping get ping => $_getN(6);
  @$pb.TagNumber(7)
  set ping(Ping value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasPing() => $_has(6);
  @$pb.TagNumber(7)
  void clearPing() => $_clearField(7);
  @$pb.TagNumber(7)
  Ping ensurePing() => $_ensure(6);
}

/// Relative motion in pixels. +x is right, +y is down. Fractions accumulate.
class PointerMove extends $pb.GeneratedMessage {
  factory PointerMove({
    $core.double? dx,
    $core.double? dy,
  }) {
    final result = PointerMove._();
    if (dx != null) result.dx = dx;
    if (dy != null) result.dy = dy;
    return result;
  }

  PointerMove._();

  factory PointerMove.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PointerMove()..mergeFromBuffer(data, registry);
  factory PointerMove.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PointerMove()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PointerMove',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: PointerMove.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'dx', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'dy', fieldType: $pb.PbFieldType.OF)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointerMove clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointerMove copyWith(void Function(PointerMove) updates) =>
      super.copyWith((message) => updates(message as PointerMove))
          as PointerMove;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PointerMove() / PointerMove.new instead')
  static PointerMove create() => PointerMove._();
  static $pb.GeneratedMessage $_createMessage() => PointerMove._();
  @$core.override
  PointerMove createEmptyInstance() => PointerMove._();
  @$core.pragma('dart2js:noInline')
  static PointerMove getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PointerMove>(
          PointerMove.$_createMessage);
  static PointerMove? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get dx => $_getN(0);
  @$pb.TagNumber(1)
  set dx($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDx() => $_has(0);
  @$pb.TagNumber(1)
  void clearDx() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get dy => $_getN(1);
  @$pb.TagNumber(2)
  set dy($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDy() => $_has(1);
  @$pb.TagNumber(2)
  void clearDy() => $_clearField(2);
}

class PointerButton extends $pb.GeneratedMessage {
  factory PointerButton({
    Button? button,
    Action? action,
    MotionTotals? motion,
  }) {
    final result = PointerButton._();
    if (button != null) result.button = button;
    if (action != null) result.action = action;
    if (motion != null) result.motion = motion;
    return result;
  }

  PointerButton._();

  factory PointerButton.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PointerButton()..mergeFromBuffer(data, registry);
  factory PointerButton.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PointerButton()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PointerButton',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: PointerButton.$_createMessage)
    ..aE<Button>(1, _omitFieldNames ? '' : 'button', enumValues: Button.values)
    ..aE<Action>(2, _omitFieldNames ? '' : 'action', enumValues: Action.values)
    ..aOM<MotionTotals>(3, _omitFieldNames ? '' : 'motion',
        subBuilder: MotionTotals.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointerButton clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PointerButton copyWith(void Function(PointerButton) updates) =>
      super.copyWith((message) => updates(message as PointerButton))
          as PointerButton;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PointerButton() / PointerButton.new instead')
  static PointerButton create() => PointerButton._();
  static $pb.GeneratedMessage $_createMessage() => PointerButton._();
  @$core.override
  PointerButton createEmptyInstance() => PointerButton._();
  @$core.pragma('dart2js:noInline')
  static PointerButton getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PointerButton>(
          PointerButton.$_createMessage);
  static PointerButton? _defaultInstance;

  @$pb.TagNumber(1)
  Button get button => $_getN(0);
  @$pb.TagNumber(1)
  set button(Button value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasButton() => $_has(0);
  @$pb.TagNumber(1)
  void clearButton() => $_clearField(1);

  @$pb.TagNumber(2)
  Action get action => $_getN(1);
  @$pb.TagNumber(2)
  set action(Action value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);

  /// Set by clients that send motion over UDP: the latest totals sent, so the
  /// pointer is in the right place even if those datagrams are late or lost.
  @$pb.TagNumber(3)
  MotionTotals get motion => $_getN(2);
  @$pb.TagNumber(3)
  set motion(MotionTotals value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMotion() => $_has(2);
  @$pb.TagNumber(3)
  void clearMotion() => $_clearField(3);
  @$pb.TagNumber(3)
  MotionTotals ensureMotion() => $_ensure(2);
}

/// In wheel notches; fractions allowed. +y scrolls down, +x scrolls right.
class Scroll extends $pb.GeneratedMessage {
  factory Scroll({
    $core.double? dx,
    $core.double? dy,
    $core.bool? finish,
  }) {
    final result = Scroll._();
    if (dx != null) result.dx = dx;
    if (dy != null) result.dy = dy;
    if (finish != null) result.finish = finish;
    return result;
  }

  Scroll._();

  factory Scroll.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Scroll()..mergeFromBuffer(data, registry);
  factory Scroll.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Scroll()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Scroll',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Scroll.$_createMessage)
    ..aD(1, _omitFieldNames ? '' : 'dx', fieldType: $pb.PbFieldType.OF)
    ..aD(2, _omitFieldNames ? '' : 'dy', fieldType: $pb.PbFieldType.OF)
    ..aOB(3, _omitFieldNames ? '' : 'finish')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Scroll clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Scroll copyWith(void Function(Scroll) updates) =>
      super.copyWith((message) => updates(message as Scroll)) as Scroll;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Scroll() / Scroll.new instead')
  static Scroll create() => Scroll._();
  static $pb.GeneratedMessage $_createMessage() => Scroll._();
  @$core.override
  Scroll createEmptyInstance() => Scroll._();
  @$core.pragma('dart2js:noInline')
  static Scroll getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Scroll>(Scroll.$_createMessage);
  static Scroll? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get dx => $_getN(0);
  @$pb.TagNumber(1)
  set dx($core.double value) => $_setFloat(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDx() => $_has(0);
  @$pb.TagNumber(1)
  void clearDx() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get dy => $_getN(1);
  @$pb.TagNumber(2)
  set dy($core.double value) => $_setFloat(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDy() => $_has(1);
  @$pb.TagNumber(2)
  void clearDy() => $_clearField(2);

  /// Last event of a touchpad scroll (fingers lifted).
  @$pb.TagNumber(3)
  $core.bool get finish => $_getBF(2);
  @$pb.TagNumber(3)
  set finish($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFinish() => $_has(2);
  @$pb.TagNumber(3)
  void clearFinish() => $_clearField(3);
}

class Key extends $pb.GeneratedMessage {
  factory Key({
    $core.int? hidUsage,
    Action? action,
  }) {
    final result = Key._();
    if (hidUsage != null) result.hidUsage = hidUsage;
    if (action != null) result.action = action;
    return result;
  }

  Key._();

  factory Key.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Key()..mergeFromBuffer(data, registry);
  factory Key.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Key()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Key',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Key.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'hidUsage', fieldType: $pb.PbFieldType.OU3)
    ..aE<Action>(2, _omitFieldNames ? '' : 'action', enumValues: Action.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Key clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Key copyWith(void Function(Key) updates) =>
      super.copyWith((message) => updates(message as Key)) as Key;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Key() / Key.new instead')
  static Key create() => Key._();
  static $pb.GeneratedMessage $_createMessage() => Key._();
  @$core.override
  Key createEmptyInstance() => Key._();
  @$core.pragma('dart2js:noInline')
  static Key getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Key>(Key.$_createMessage);
  static Key? _defaultInstance;

  /// Full USB HID usage, (page << 16) | id. Example: 0x00070004 is "A".
  @$pb.TagNumber(1)
  $core.int get hidUsage => $_getIZ(0);
  @$pb.TagNumber(1)
  set hidUsage($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHidUsage() => $_has(0);
  @$pb.TagNumber(1)
  void clearHidUsage() => $_clearField(1);

  @$pb.TagNumber(2)
  Action get action => $_getN(1);
  @$pb.TagNumber(2)
  set action(Action value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);
}

/// Unicode text to type, from one character to a whole batch.
class Text extends $pb.GeneratedMessage {
  factory Text({
    $core.String? text,
  }) {
    final result = Text._();
    if (text != null) result.text = text;
    return result;
  }

  Text._();

  factory Text.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Text()..mergeFromBuffer(data, registry);
  factory Text.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Text()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Text',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Text.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Text clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Text copyWith(void Function(Text) updates) =>
      super.copyWith((message) => updates(message as Text)) as Text;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Text() / Text.new instead')
  static Text create() => Text._();
  static $pb.GeneratedMessage $_createMessage() => Text._();
  @$core.override
  Text createEmptyInstance() => Text._();
  @$core.pragma('dart2js:noInline')
  static Text getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Text>(Text.$_createMessage);
  static Text? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => $_clearField(1);
}

/// Releases every button and key this session holds.
class ReleaseAll extends $pb.GeneratedMessage {
  factory ReleaseAll() => ReleaseAll._();

  ReleaseAll._();

  factory ReleaseAll.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseAll()..mergeFromBuffer(data, registry);
  factory ReleaseAll.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ReleaseAll()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReleaseAll',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: ReleaseAll.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseAll clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseAll copyWith(void Function(ReleaseAll) updates) =>
      super.copyWith((message) => updates(message as ReleaseAll)) as ReleaseAll;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ReleaseAll() / ReleaseAll.new instead')
  static ReleaseAll create() => ReleaseAll._();
  static $pb.GeneratedMessage $_createMessage() => ReleaseAll._();
  @$core.override
  ReleaseAll createEmptyInstance() => ReleaseAll._();
  @$core.pragma('dart2js:noInline')
  static ReleaseAll getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReleaseAll>(ReleaseAll.$_createMessage);
  static ReleaseAll? _defaultInstance;
}

class Ping extends $pb.GeneratedMessage {
  factory Ping({
    $fixnum.Int64? nonce,
  }) {
    final result = Ping._();
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  Ping._();

  factory Ping.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ping()..mergeFromBuffer(data, registry);
  factory Ping.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ping()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Ping',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Ping.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ping clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ping copyWith(void Function(Ping) updates) =>
      super.copyWith((message) => updates(message as Ping)) as Ping;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Ping() / Ping.new instead')
  static Ping create() => Ping._();
  static $pb.GeneratedMessage $_createMessage() => Ping._();
  @$core.override
  Ping createEmptyInstance() => Ping._();
  @$core.pragma('dart2js:noInline')
  static Ping getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Ping>(Ping.$_createMessage);
  static Ping? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get nonce => $_getI64(0);
  @$pb.TagNumber(1)
  set nonce($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);
}

enum ServerPacket_Kind { welcome, pong, error, notSet }

/// One binary WebSocket message from server to client.
class ServerPacket extends $pb.GeneratedMessage {
  factory ServerPacket({
    Welcome? welcome,
    Pong? pong,
    Error? error,
  }) {
    final result = ServerPacket._();
    if (welcome != null) result.welcome = welcome;
    if (pong != null) result.pong = pong;
    if (error != null) result.error = error;
    return result;
  }

  ServerPacket._();

  factory ServerPacket.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServerPacket()..mergeFromBuffer(data, registry);
  factory ServerPacket.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServerPacket()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ServerPacket_Kind> _ServerPacket_KindByTag =
      {
    1: ServerPacket_Kind.welcome,
    2: ServerPacket_Kind.pong,
    3: ServerPacket_Kind.error,
    0: ServerPacket_Kind.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServerPacket',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: ServerPacket.$_createMessage)
    ..oo(0, [1, 2, 3])
    ..aOM<Welcome>(1, _omitFieldNames ? '' : 'welcome',
        subBuilder: Welcome.$_createMessage)
    ..aOM<Pong>(2, _omitFieldNames ? '' : 'pong',
        subBuilder: Pong.$_createMessage)
    ..aOM<Error>(3, _omitFieldNames ? '' : 'error',
        subBuilder: Error.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerPacket clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServerPacket copyWith(void Function(ServerPacket) updates) =>
      super.copyWith((message) => updates(message as ServerPacket))
          as ServerPacket;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ServerPacket() / ServerPacket.new instead')
  static ServerPacket create() => ServerPacket._();
  static $pb.GeneratedMessage $_createMessage() => ServerPacket._();
  @$core.override
  ServerPacket createEmptyInstance() => ServerPacket._();
  @$core.pragma('dart2js:noInline')
  static ServerPacket getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ServerPacket>(
          ServerPacket.$_createMessage);
  static ServerPacket? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  ServerPacket_Kind whichKind() => _ServerPacket_KindByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  void clearKind() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  Welcome get welcome => $_getN(0);
  @$pb.TagNumber(1)
  set welcome(Welcome value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWelcome() => $_has(0);
  @$pb.TagNumber(1)
  void clearWelcome() => $_clearField(1);
  @$pb.TagNumber(1)
  Welcome ensureWelcome() => $_ensure(0);

  @$pb.TagNumber(2)
  Pong get pong => $_getN(1);
  @$pb.TagNumber(2)
  set pong(Pong value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPong() => $_has(1);
  @$pb.TagNumber(2)
  void clearPong() => $_clearField(2);
  @$pb.TagNumber(2)
  Pong ensurePong() => $_ensure(1);

  @$pb.TagNumber(3)
  Error get error => $_getN(2);
  @$pb.TagNumber(3)
  set error(Error value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(3)
  void clearError() => $_clearField(3);
  @$pb.TagNumber(3)
  Error ensureError() => $_ensure(2);
}

/// Always the first message on a connection.
class Welcome extends $pb.GeneratedMessage {
  factory Welcome({
    $core.int? protocolVersion,
    $fixnum.Int64? sessionId,
    $core.int? udpPort,
    $core.String? platform,
  }) {
    final result = Welcome._();
    if (protocolVersion != null) result.protocolVersion = protocolVersion;
    if (sessionId != null) result.sessionId = sessionId;
    if (udpPort != null) result.udpPort = udpPort;
    if (platform != null) result.platform = platform;
    return result;
  }

  Welcome._();

  factory Welcome.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Welcome()..mergeFromBuffer(data, registry);
  factory Welcome.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Welcome()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Welcome',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Welcome.$_createMessage)
    ..aI(1, _omitFieldNames ? '' : 'protocolVersion',
        fieldType: $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'sessionId', $pb.PbFieldType.OF6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aI(3, _omitFieldNames ? '' : 'udpPort', fieldType: $pb.PbFieldType.OU3)
    ..aOS(4, _omitFieldNames ? '' : 'platform')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Welcome clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Welcome copyWith(void Function(Welcome) updates) =>
      super.copyWith((message) => updates(message as Welcome)) as Welcome;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Welcome() / Welcome.new instead')
  static Welcome create() => Welcome._();
  static $pb.GeneratedMessage $_createMessage() => Welcome._();
  @$core.override
  Welcome createEmptyInstance() => Welcome._();
  @$core.pragma('dart2js:noInline')
  static Welcome getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Welcome>(Welcome.$_createMessage);
  static Welcome? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get protocolVersion => $_getIZ(0);
  @$pb.TagNumber(1)
  set protocolVersion($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get sessionId => $_getI64(1);
  @$pb.TagNumber(2)
  set sessionId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSessionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSessionId() => $_clearField(2);

  /// 0 when UDP is disabled.
  @$pb.TagNumber(3)
  $core.int get udpPort => $_getIZ(2);
  @$pb.TagNumber(3)
  set udpPort($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUdpPort() => $_has(2);
  @$pb.TagNumber(3)
  void clearUdpPort() => $_clearField(3);

  /// "windows" or "linux".
  @$pb.TagNumber(4)
  $core.String get platform => $_getSZ(3);
  @$pb.TagNumber(4)
  set platform($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => $_clearField(4);
}

class Pong extends $pb.GeneratedMessage {
  factory Pong({
    $fixnum.Int64? nonce,
  }) {
    final result = Pong._();
    if (nonce != null) result.nonce = nonce;
    return result;
  }

  Pong._();

  factory Pong.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pong()..mergeFromBuffer(data, registry);
  factory Pong.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Pong()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Pong',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Pong.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'nonce', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pong clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pong copyWith(void Function(Pong) updates) =>
      super.copyWith((message) => updates(message as Pong)) as Pong;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Pong() / Pong.new instead')
  static Pong create() => Pong._();
  static $pb.GeneratedMessage $_createMessage() => Pong._();
  @$core.override
  Pong createEmptyInstance() => Pong._();
  @$core.pragma('dart2js:noInline')
  static Pong getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Pong>(Pong.$_createMessage);
  static Pong? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get nonce => $_getI64(0);
  @$pb.TagNumber(1)
  set nonce($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNonce() => $_has(0);
  @$pb.TagNumber(1)
  void clearNonce() => $_clearField(1);
}

class Error extends $pb.GeneratedMessage {
  factory Error({
    $core.String? message,
  }) {
    final result = Error._();
    if (message != null) result.message = message;
    return result;
  }

  Error._();

  factory Error.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Error()..mergeFromBuffer(data, registry);
  factory Error.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Error()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Error',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: Error.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Error clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Error copyWith(void Function(Error) updates) =>
      super.copyWith((message) => updates(message as Error)) as Error;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Error() / Error.new instead')
  static Error create() => Error._();
  static $pb.GeneratedMessage $_createMessage() => Error._();
  @$core.override
  Error createEmptyInstance() => Error._();
  @$core.pragma('dart2js:noInline')
  static Error getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Error>(Error.$_createMessage);
  static Error? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get message => $_getSZ(0);
  @$pb.TagNumber(1)
  set message($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessage() => $_clearField(1);
}

/// Motion since the session began, not since the previous message.
class MotionTotals extends $pb.GeneratedMessage {
  factory MotionTotals({
    $fixnum.Int64? seq,
    $core.double? totalX,
    $core.double? totalY,
  }) {
    final result = MotionTotals._();
    if (seq != null) result.seq = seq;
    if (totalX != null) result.totalX = totalX;
    if (totalY != null) result.totalY = totalY;
    return result;
  }

  MotionTotals._();

  factory MotionTotals.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MotionTotals()..mergeFromBuffer(data, registry);
  factory MotionTotals.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MotionTotals()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MotionTotals',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: MotionTotals.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aD(2, _omitFieldNames ? '' : 'totalX')
    ..aD(3, _omitFieldNames ? '' : 'totalY')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionTotals clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionTotals copyWith(void Function(MotionTotals) updates) =>
      super.copyWith((message) => updates(message as MotionTotals))
          as MotionTotals;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MotionTotals() / MotionTotals.new instead')
  static MotionTotals create() => MotionTotals._();
  static $pb.GeneratedMessage $_createMessage() => MotionTotals._();
  @$core.override
  MotionTotals createEmptyInstance() => MotionTotals._();
  @$core.pragma('dart2js:noInline')
  static MotionTotals getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MotionTotals>(
          MotionTotals.$_createMessage);
  static MotionTotals? _defaultInstance;

  /// Starts at 1 and increases with every datagram.
  @$pb.TagNumber(1)
  $fixnum.Int64 get seq => $_getI64(0);
  @$pb.TagNumber(1)
  set seq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.double get totalX => $_getN(1);
  @$pb.TagNumber(2)
  set totalX($core.double value) => $_setDouble(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalX() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalX() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.double get totalY => $_getN(2);
  @$pb.TagNumber(3)
  set totalY($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalY() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalY() => $_clearField(3);
}

/// One UDP datagram from client to server.
class MotionDatagram extends $pb.GeneratedMessage {
  factory MotionDatagram({
    $fixnum.Int64? sessionId,
    MotionTotals? motion,
  }) {
    final result = MotionDatagram._();
    if (sessionId != null) result.sessionId = sessionId;
    if (motion != null) result.motion = motion;
    return result;
  }

  MotionDatagram._();

  factory MotionDatagram.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MotionDatagram()..mergeFromBuffer(data, registry);
  factory MotionDatagram.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MotionDatagram()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MotionDatagram',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'mkdictator.v1'),
      createEmptyInstance: MotionDatagram.$_createMessage)
    ..a<$fixnum.Int64>(
        1, _omitFieldNames ? '' : 'sessionId', $pb.PbFieldType.OF6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<MotionTotals>(2, _omitFieldNames ? '' : 'motion',
        subBuilder: MotionTotals.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionDatagram clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MotionDatagram copyWith(void Function(MotionDatagram) updates) =>
      super.copyWith((message) => updates(message as MotionDatagram))
          as MotionDatagram;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MotionDatagram() / MotionDatagram.new instead')
  static MotionDatagram create() => MotionDatagram._();
  static $pb.GeneratedMessage $_createMessage() => MotionDatagram._();
  @$core.override
  MotionDatagram createEmptyInstance() => MotionDatagram._();
  @$core.pragma('dart2js:noInline')
  static MotionDatagram getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MotionDatagram>(
          MotionDatagram.$_createMessage);
  static MotionDatagram? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get sessionId => $_getI64(0);
  @$pb.TagNumber(1)
  set sessionId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSessionId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSessionId() => $_clearField(1);

  @$pb.TagNumber(2)
  MotionTotals get motion => $_getN(1);
  @$pb.TagNumber(2)
  set motion(MotionTotals value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMotion() => $_has(1);
  @$pb.TagNumber(2)
  void clearMotion() => $_clearField(2);
  @$pb.TagNumber(2)
  MotionTotals ensureMotion() => $_ensure(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
