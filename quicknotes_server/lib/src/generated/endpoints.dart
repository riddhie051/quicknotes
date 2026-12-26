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
import 'package:quicknotes_server/src/generated/notes/note.dart' as _i6lc3jo7;
import 'package:serverpod/serverpod.dart' as _is;
import '../greetings/greeting_endpoint.dart' as _il624ik7;
import '../notes/note_endpoint.dart' as _i08kpkwd;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
      'note': _i08kpkwd.NoteEndpoint()
        ..initialize(
          server,
          'note',
          null,
        ),
    };
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
    connectors['note'] = _is.EndpointConnector(
      name: 'note',
      endpoint: endpoints['note']!,
      methodConnectors: {
        'getAllNotes': _is.MethodConnector(
          name: 'getAllNotes',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['note'] as _i08kpkwd.NoteEndpoint)
                  .getAllNotes(session),
        ),
        'getNoteById': _is.MethodConnector(
          name: 'getNoteById',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['note'] as _i08kpkwd.NoteEndpoint).getNoteById(
                    session,
                    params['id'],
                  ),
        ),
        'createNote': _is.MethodConnector(
          name: 'createNote',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['note'] as _i08kpkwd.NoteEndpoint).createNote(
                    session,
                    params['title'],
                    params['description'],
                  ),
        ),
        'updateNote': _is.MethodConnector(
          name: 'updateNote',
          params: {
            'note': _is.ParameterDescription(
              name: 'note',
              type: _is.getType<_i6lc3jo7.Note>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['note'] as _i08kpkwd.NoteEndpoint).updateNote(
                    session,
                    params['note'],
                  ),
        ),
        'deleteNote': _is.MethodConnector(
          name: 'deleteNote',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['note'] as _i08kpkwd.NoteEndpoint).deleteNote(
                    session,
                    params['id'],
                  ),
        ),
      },
    );
  }
}
