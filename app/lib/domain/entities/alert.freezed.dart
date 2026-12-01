// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Alert {

 AlertKind get kind; int get offsetMin; String? get sound;/// Rings as an alarm instead of a notification (ED-526): on the device
/// that rings ("Alarm sounds on", ED-084) while `Settings.taskAlarms`
/// is on; a notification everywhere else. A field in the alerts JSON,
/// so no schema change; a missing key reads as a notification.
 bool get alarm;
/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlertCopyWith<Alert> get copyWith => _$AlertCopyWithImpl<Alert>(this as Alert, _$identity);

  /// Serializes this Alert to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Alert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Alert&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.offsetMin, _this.offsetMin) || other.offsetMin == _this.offsetMin)&&(identical(other.sound, _this.sound) || other.sound == _this.sound)&&(identical(other.alarm, _this.alarm) || other.alarm == _this.alarm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Alert;
  return Object.hash(runtimeType,_this.kind,_this.offsetMin,_this.sound,_this.alarm);
}

@override
String toString() {
  final _this = this as Alert;
  return 'Alert(kind: ${_this.kind}, offsetMin: ${_this.offsetMin}, sound: ${_this.sound}, alarm: ${_this.alarm})';
}


}

/// @nodoc
abstract mixin class $AlertCopyWith<$Res>  {
  factory $AlertCopyWith(Alert value, $Res Function(Alert) _then) = _$AlertCopyWithImpl;
@useResult
$Res call({
 AlertKind kind, int offsetMin, String? sound, bool alarm
});




}
/// @nodoc
class _$AlertCopyWithImpl<$Res>
    implements $AlertCopyWith<$Res> {
  _$AlertCopyWithImpl(this._self, this._then);

  final Alert _self;
  final $Res Function(Alert) _then;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? offsetMin = null,Object? sound = freezed,Object? alarm = null,}) {
  return _then(Alert(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AlertKind,offsetMin: null == offsetMin ? _self.offsetMin : offsetMin // ignore: cast_nullable_to_non_nullable
as int,sound: freezed == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as String?,alarm: null == alarm ? _self.alarm : alarm // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Alert].
extension AlertPatterns on Alert {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Alert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Alert value)  $default,){
final _that = this;
switch (_that) {
case _Alert():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Alert value)?  $default,){
final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AlertKind kind,  int offsetMin,  String? sound,  bool alarm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that.kind,_that.offsetMin,_that.sound,_that.alarm);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AlertKind kind,  int offsetMin,  String? sound,  bool alarm)  $default,) {final _that = this;
switch (_that) {
case _Alert():
return $default(_that.kind,_that.offsetMin,_that.sound,_that.alarm);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AlertKind kind,  int offsetMin,  String? sound,  bool alarm)?  $default,) {final _that = this;
switch (_that) {
case _Alert() when $default != null:
return $default(_that.kind,_that.offsetMin,_that.sound,_that.alarm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Alert implements Alert {
  const _Alert({required this.kind, this.offsetMin = 0, this.sound, this.alarm = false});
  factory _Alert.fromJson(Map<String, dynamic> json) => _$AlertFromJson(json);

@override final  AlertKind kind;
@override@JsonKey() final  int offsetMin;
@override final  String? sound;
/// Rings as an alarm instead of a notification (ED-526): on the device
/// that rings ("Alarm sounds on", ED-084) while `Settings.taskAlarms`
/// is on; a notification everywhere else. A field in the alerts JSON,
/// so no schema change; a missing key reads as a notification.
@override@JsonKey() final  bool alarm;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlertCopyWith<_Alert> get copyWith => __$AlertCopyWithImpl<_Alert>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlertToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Alert&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.offsetMin, offsetMin) || other.offsetMin == offsetMin)&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.alarm, alarm) || other.alarm == alarm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,offsetMin,sound,alarm);
}

@override
String toString() {
    return 'Alert(kind: $kind, offsetMin: $offsetMin, sound: $sound, alarm: $alarm)';
}


}

/// @nodoc
abstract mixin class _$AlertCopyWith<$Res> implements $AlertCopyWith<$Res> {
  factory _$AlertCopyWith(_Alert value, $Res Function(_Alert) _then) = __$AlertCopyWithImpl;
@override @useResult
$Res call({
 AlertKind kind, int offsetMin, String? sound, bool alarm
});




}
/// @nodoc
class __$AlertCopyWithImpl<$Res>
    implements _$AlertCopyWith<$Res> {
  __$AlertCopyWithImpl(this._self, this._then);

  final _Alert _self;
  final $Res Function(_Alert) _then;

/// Create a copy of Alert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? offsetMin = null,Object? sound = freezed,Object? alarm = null,}) {
  return _then(_Alert(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as AlertKind,offsetMin: null == offsetMin ? _self.offsetMin : offsetMin // ignore: cast_nullable_to_non_nullable
as int,sound: freezed == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as String?,alarm: null == alarm ? _self.alarm : alarm // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SubtaskTemplateItem {

 String get id; String get title; double get sortOrder;/// Optional step length in minutes, copied to each occurrence (11 B2).
 int? get durationMin;
/// Create a copy of SubtaskTemplateItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubtaskTemplateItemCopyWith<SubtaskTemplateItem> get copyWith => _$SubtaskTemplateItemCopyWithImpl<SubtaskTemplateItem>(this as SubtaskTemplateItem, _$identity);

  /// Serializes this SubtaskTemplateItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SubtaskTemplateItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubtaskTemplateItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SubtaskTemplateItem;
  return Object.hash(runtimeType,_this.id,_this.title,_this.sortOrder,_this.durationMin);
}

@override
String toString() {
  final _this = this as SubtaskTemplateItem;
  return 'SubtaskTemplateItem(id: ${_this.id}, title: ${_this.title}, sortOrder: ${_this.sortOrder}, durationMin: ${_this.durationMin})';
}


}

/// @nodoc
abstract mixin class $SubtaskTemplateItemCopyWith<$Res>  {
  factory $SubtaskTemplateItemCopyWith(SubtaskTemplateItem value, $Res Function(SubtaskTemplateItem) _then) = _$SubtaskTemplateItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, double sortOrder, int? durationMin
});




}
/// @nodoc
class _$SubtaskTemplateItemCopyWithImpl<$Res>
    implements $SubtaskTemplateItemCopyWith<$Res> {
  _$SubtaskTemplateItemCopyWithImpl(this._self, this._then);

  final SubtaskTemplateItem _self;
  final $Res Function(SubtaskTemplateItem) _then;

/// Create a copy of SubtaskTemplateItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? sortOrder = null,Object? durationMin = freezed,}) {
  return _then(SubtaskTemplateItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as double,durationMin: freezed == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [SubtaskTemplateItem].
extension SubtaskTemplateItemPatterns on SubtaskTemplateItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubtaskTemplateItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubtaskTemplateItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubtaskTemplateItem value)  $default,){
final _that = this;
switch (_that) {
case _SubtaskTemplateItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubtaskTemplateItem value)?  $default,){
final _that = this;
switch (_that) {
case _SubtaskTemplateItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  double sortOrder,  int? durationMin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubtaskTemplateItem() when $default != null:
return $default(_that.id,_that.title,_that.sortOrder,_that.durationMin);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  double sortOrder,  int? durationMin)  $default,) {final _that = this;
switch (_that) {
case _SubtaskTemplateItem():
return $default(_that.id,_that.title,_that.sortOrder,_that.durationMin);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  double sortOrder,  int? durationMin)?  $default,) {final _that = this;
switch (_that) {
case _SubtaskTemplateItem() when $default != null:
return $default(_that.id,_that.title,_that.sortOrder,_that.durationMin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SubtaskTemplateItem implements SubtaskTemplateItem {
  const _SubtaskTemplateItem({required this.id, required this.title, this.sortOrder = 0, this.durationMin});
  factory _SubtaskTemplateItem.fromJson(Map<String, dynamic> json) => _$SubtaskTemplateItemFromJson(json);

@override final  String id;
@override final  String title;
@override@JsonKey() final  double sortOrder;
/// Optional step length in minutes, copied to each occurrence (11 B2).
@override final  int? durationMin;

/// Create a copy of SubtaskTemplateItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubtaskTemplateItemCopyWith<_SubtaskTemplateItem> get copyWith => __$SubtaskTemplateItemCopyWithImpl<_SubtaskTemplateItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SubtaskTemplateItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubtaskTemplateItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,sortOrder,durationMin);
}

@override
String toString() {
    return 'SubtaskTemplateItem(id: $id, title: $title, sortOrder: $sortOrder, durationMin: $durationMin)';
}


}

/// @nodoc
abstract mixin class _$SubtaskTemplateItemCopyWith<$Res> implements $SubtaskTemplateItemCopyWith<$Res> {
  factory _$SubtaskTemplateItemCopyWith(_SubtaskTemplateItem value, $Res Function(_SubtaskTemplateItem) _then) = __$SubtaskTemplateItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, double sortOrder, int? durationMin
});




}
/// @nodoc
class __$SubtaskTemplateItemCopyWithImpl<$Res>
    implements _$SubtaskTemplateItemCopyWith<$Res> {
  __$SubtaskTemplateItemCopyWithImpl(this._self, this._then);

  final _SubtaskTemplateItem _self;
  final $Res Function(_SubtaskTemplateItem) _then;

/// Create a copy of SubtaskTemplateItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? sortOrder = null,Object? durationMin = freezed,}) {
  return _then(_SubtaskTemplateItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as double,durationMin: freezed == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
