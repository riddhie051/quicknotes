/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:quicknotes_client/src/protocol/greetings/greeting.dart'
    as _i0jnsmmq;
import 'package:quicknotes_client/src/protocol/notes/note.dart' as _i604i0c7;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i0jnsmmq.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i0jnsmmq.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

/// Manages Create, Read, Update, and Delete (CRUD) operations for QuickNotes.
///
/// Accessed on the Flutter client via `client.note`.
/// {@category Endpoint}
class EndpointNote extends _isc.EndpointRef {
  EndpointNote(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'note';

  /// Returns all saved notes ordered by most recently updated first.
  _ida.Future<List<_i604i0c7.Note>> getAllNotes() =>
      caller.callServerEndpoint<List<_i604i0c7.Note>>(
        'note',
        'getAllNotes',
        {},
      );

  /// Returns a single note by [id], or `null` if it does not exist.
  _ida.Future<_i604i0c7.Note?> getNoteById(int id) =>
      caller.callServerEndpoint<_i604i0c7.Note?>(
        'note',
        'getNoteById',
        {'id': id},
      );

  /// Creates and persists a new note with [title] and [description].
  _ida.Future<_i604i0c7.Note> createNote(
    String title,
    String description,
  ) => caller.callServerEndpoint<_i604i0c7.Note>(
    'note',
    'createNote',
    {
      'title': title,
      'description': description,
    },
  );

  /// Updates an existing note's title and description.
  _ida.Future<_i604i0c7.Note> updateNote(_i604i0c7.Note note) =>
      caller.callServerEndpoint<_i604i0c7.Note>(
        'note',
        'updateNote',
        {'note': note},
      );

  /// Deletes the note with [id]. Returns `true` if deleted, `false` if missing.
  _ida.Future<bool> deleteNote(int id) => caller.callServerEndpoint<bool>(
    'note',
    'deleteNote',
    {'id': id},
  );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final EndpointNote note = EndpointNote(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'greeting': greeting,
    'note': note,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
