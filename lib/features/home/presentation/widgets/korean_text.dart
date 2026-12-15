import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:just_portfolio/app/theme/app_theme.dart';

const _joiner = '\u2060';
final _hangul = RegExp(r'[가-힣ㄱ-ㅎㅏ-ㅣᄀ-ᇿ]');
final _word = RegExp(r'\S+');
// A Korean particle after an English suffix (Next.js로) belongs to the word.
final _address = RegExp(
  r'://|@|^[^\s/]+\.(?:[a-zA-Z]{2,}|[가-힣]{2,})(?::\d+)?(?:[/?#]|$)',
);

/// Keeps Korean words together while preserving the source for speech and copy.
class KoreanText extends StatefulWidget {
  const KoreanText(
    this.value, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.accent = '',
  });

  final String value;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final String accent;

  @override
  State<KoreanText> createState() => _KoreanTextState();
}

class _KoreanTextState extends State<KoreanText> {
  _SourceSelection? _selection;
  late _WordLayout _layout = _WordLayout(widget.value);

  @override
  void didUpdateWidget(KoreanText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) _layout = _WordLayout(widget.value);
  }

  @override
  void dispose() {
    _selection?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_layout.insertions.isEmpty && widget.accent.isEmpty) {
      return Text(
        widget.value,
        style: widget.style,
        textAlign: widget.textAlign,
        maxLines: widget.maxLines,
        overflow: widget.overflow,
      );
    }
    final span = _layout.span(widget.accent);
    final text = Text.rich(
      span,
      style: widget.style,
      textAlign: widget.textAlign,
      maxLines: widget.maxLines,
      overflow: widget.overflow,
    );
    if (_layout.insertions.isEmpty ||
        SelectionContainer.maybeOf(context) == null) {
      return text;
    }
    final selection = _selection ??= _SourceSelection();
    selection.layout = _layout;
    return SelectionContainer(delegate: selection, child: text);
  }
}

class _WordLayout {
  _WordLayout(this.source) {
    display = source.replaceAllMapped(_word, (match) {
      final word = match[0]!;
      if (!_hangul.hasMatch(word) || _address.hasMatch(word)) return word;
      final buffer = StringBuffer();
      var offset = match.start;
      for (final cluster in word.characters) {
        if (offset != match.start) {
          insertions.add(offset);
          buffer.write(_joiner);
        }
        buffer.write(cluster);
        offset += cluster.length;
      }
      return buffer.toString();
    });
  }

  final String source;
  late final String display;
  // Source UTF-16 offsets before which we inserted a joiner.
  final insertions = <int>[];

  int sourceOffset(int offset) {
    for (final point in insertions) {
      if (point >= offset) break;
      offset--;
    }
    return offset;
  }

  int _displayOffset(int offset) =>
      offset + insertions.takeWhile((point) => point < offset).length;

  TextSpan span(String accent) {
    final start = accent.trim().isEmpty ? -1 : source.indexOf(accent);
    if (start < 0) return TextSpan(text: display, semanticsLabel: source);

    // Split after inserting hints so a style boundary never splits a word.
    final end = start + accent.length;
    final from = _displayOffset(start);
    final to = _displayOffset(end);
    return TextSpan(
      text: display.substring(0, from),
      semanticsLabel: source.substring(0, start),
      children: [
        TextSpan(
          text: display.substring(from, to),
          semanticsLabel: accent,
          style: const TextStyle(color: AppTheme.primary),
        ),
        TextSpan(
          text: display.substring(to),
          semanticsLabel: source.substring(end),
        ),
      ],
    );
  }
}

class _SourceSelection extends StaticSelectionContainerDelegate {
  late _WordLayout layout;

  @override
  SelectedContent? getSelectedContent() {
    final range = getSelection();
    if (range == null) return null;
    // Copy the original slice, preserving even author-supplied joiners.
    final a = layout.sourceOffset(range.startOffset);
    final b = layout.sourceOffset(range.endOffset);
    return SelectedContent(
      plainText: a <= b
          ? layout.source.substring(a, b)
          : layout.source.substring(b, a),
    );
  }
}
