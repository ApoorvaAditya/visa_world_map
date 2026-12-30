# 29. Collections in value types are immutable types

Status: accepted

## Context

Dart's `List`, `Set` and `Map` compare by identity and can be changed in place. freezed (with `makeCollectionsUnmodifiable`, on by default) gives a collection field deep equality and an unmodifiable view, but the view is of the very list the caller passed in: when they change it, the value object changes with it and its hash code moves under any set or map that holds it. A call to `add` on the view compiles and throws `UnsupportedError` at run time, which the template's rule that nothing throws does not allow. Most value types copied by hand (`List.unmodifiable`), but nothing enforced it, and `@immutable` (package:meta) only checks that fields are `final`, not what is inside them.

## Decision

Value objects, entities, states and every other freezed or `@immutable` type keep their collections as `IList`, `ISet` or `IMap` from fast_immutable_collections, or as a `NonEmptyList` (app_core, itself an `IList` now). `create` may take a plain collection and keeps `.lock` of it: a copy that has no method that changes it (`add` returns a new one) and compares by its elements. `test/architecture/immutable_collections_test.dart` fails on a `List`, `Set`, `Map` or `Iterable` field in such a type and on `makeCollectionsUnmodifiable` turned off. JSON DTOs (with `fromJson`) are exempt: their shape is the wire format, and `toDomain` builds the immutable types.

## Consequences

A value object cannot be changed through a list someone else holds, and changing one is a compile error instead of a crash. Code that hands a collection to an API that wants a `List` calls `.unlock` (a mutable copy). Packages with such types depend on fast_immutable_collections.

In Visado, the catalog of places and rules, the world outline, a place's access and ways in, the map view, the timeline, the visa and permit ideas, document impacts, localized texts and the screens' documents keep `IList`, `ISet` and `IMap`, with the same contents as before. Helpers that only read take an `Iterable`, and the globe reads the outline through `unlockView`, a view that copies nothing. The guard also reads freezed classes written with the newer unnamed `factory(` syntax, which the template's first version skipped. One trap: a list pattern (`changes: []`, `[final only]`) only matches a `List`, so on an `IList` it quietly never matches; such checks are written as `when changes.isEmpty`.
