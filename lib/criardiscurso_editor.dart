import 'dart:convert';

import 'package:flutter_quill/flutter_quill.dart';
import 'package:esbocoreuniao/discurso_model.dart';
import 'package:esbocoreuniao/discurso_repository.dart';
import 'package:flutter/material.dart';

class CriarDiscursoEditor extends StatefulWidget {
  const CriarDiscursoEditor({super.key});

  @override
  State<CriarDiscursoEditor> createState() => _CriarDiscursoEditorState();
}

class _CriarDiscursoEditorState extends State<CriarDiscursoEditor> {
  final TextEditingController _titulo = TextEditingController();
  final QuillController _quillcontroller = QuillController.basic();

  final DiscursoRepository _repository = DiscursoRepository();
  String _categoria = 'Outros';

  final FocusNode _buttonFocusNode = FocusNode(debugLabel: 'Menu Button');

  Future<void> _adicionarDiscurso(String titulo, String deltaJson) async {
    final novoDiscurso = Discurso(
      titulo: titulo,
      descricao: deltaJson,
      dataCriacao: DateTime.now().toString(),
      categoria: _categoria,
    );

    await _repository.insertDiscurso(novoDiscurso);
  }

  void _atualizarCategoria(String novaCategoria) {
    setState(() {
      _categoria = novaCategoria;
    });
  }

  @override
  void dispose() {
    _quillcontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Criar Discurso Editor"),
        actions: [
          Text(_categoria),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: MenuAnchor(
              childFocusNode: _buttonFocusNode,
              menuChildren: <Widget>[
                MenuItemButton(
                  onPressed: () {
                    _atualizarCategoria('Publico');
                  },
                  child: const Text('Discurso Publico'),
                ),
                MenuItemButton(
                  onPressed: () {
                    _atualizarCategoria('Tesouros');
                  },
                  child: const Text('Tesouros'),
                ),
                MenuItemButton(
                  onPressed: () {
                    _atualizarCategoria('Campo');
                  },
                  child: const Text('Consideração Campo'),
                ),
                MenuItemButton(
                  onPressed: () {
                    _atualizarCategoria('Outros');
                  },
                  child: const Text('Outros'),
                ),
              ],
              builder: (_, MenuController controller, Widget? child) {
                return IconButton(
                  focusNode: _buttonFocusNode,
                  onPressed: () {
                    if (controller.isOpen) {
                      controller.close();
                    } else {
                      controller.open();
                    }
                  },
                  icon: const Icon(Icons.more_vert),
                );
              },
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextFormField(
                style: TextStyle(color: Colors.white),
                controller: _titulo,
                maxLines: null,
                minLines: 2,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  hint: Center(
                    child: Text(
                      "Digite o Titulo",
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ),
                  filled: true,
                  fillColor: const Color(0xFF4a6da7),
                ),
              ),
            ),
            QuillSimpleToolbar(
              controller: _quillcontroller,
              config: const QuillSimpleToolbarConfig(),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade400,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: QuillEditor.basic(
                          controller: _quillcontroller,
                          config: const QuillEditorConfig(
                            placeholder: 'Digite seu discurso aqui...',
                            scrollable: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_titulo.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Erro: O título é obrigatório!'),
                backgroundColor: Colors.red,
              ),
            );
          }
          final delta = _quillcontroller.document.toDelta();
          final deltaJson = jsonEncode(delta.toJson());

          _adicionarDiscurso(_titulo.text, deltaJson);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Discurso criado com sucesso'),
              backgroundColor: Colors.green,
            ),
          );

          Navigator.pop(context, true);
        },
        child: Icon(Icons.save),
      ),
    );
  }
}
