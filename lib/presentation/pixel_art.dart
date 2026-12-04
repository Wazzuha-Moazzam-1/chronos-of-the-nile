import 'package:flutter/material.dart';

/// A local visual style for the player's pixel-art character. It is deliberately
/// presentation-only until profile persistence is introduced.
class AvatarStyle {
  const AvatarStyle({
    required this.skin,
    required this.robe,
    required this.headdress,
  });

  static const defaults = AvatarStyle(
    skin: AvatarSkin.warm,
    robe: AvatarRobe.lapis,
    headdress: AvatarHeaddress.nemesh,
  );

  final AvatarSkin skin;
  final AvatarRobe robe;
  final AvatarHeaddress headdress;

  AvatarStyle copyWith({
    AvatarSkin? skin,
    AvatarRobe? robe,
    AvatarHeaddress? headdress,
  }) =>
      AvatarStyle(
        skin: skin ?? this.skin,
        robe: robe ?? this.robe,
        headdress: headdress ?? this.headdress,
      );
}

enum AvatarSkin { warm, sunlit, deep }

enum AvatarRobe { lapis, linen, papyrus }

enum AvatarHeaddress { nemesh, circlet, bare }

enum AvatarView {
  front('Front'),
  threeQuarter('3/4'),
  side('Side'),
  back('Back');

  const AvatarView(this.label);
  final String label;
}

enum PixelCharacterKind { avatar, anubis, ra, isis, horus, osiris, bastet }

extension PixelCharacterDetails on PixelCharacterKind {
  String get name => switch (this) {
        PixelCharacterKind.avatar => 'Explorer',
        PixelCharacterKind.anubis => 'Anubis',
        PixelCharacterKind.ra => 'Ra',
        PixelCharacterKind.isis => 'Isis',
        PixelCharacterKind.horus => 'Horus',
        PixelCharacterKind.osiris => 'Osiris',
        PixelCharacterKind.bastet => 'Bastet',
      };

  String get title => switch (this) {
        PixelCharacterKind.avatar => 'Nile explorer',
        PixelCharacterKind.anubis => 'Guardian of the scales',
        PixelCharacterKind.ra => 'Keeper of the sun disk',
        PixelCharacterKind.isis => 'Mistress of healing',
        PixelCharacterKind.horus => 'Watcher of the horizon',
        PixelCharacterKind.osiris => 'Lord of renewal',
        PixelCharacterKind.bastet => 'Protector of the hearth',
      };
}

/// Original 16-bit inspired character art drawn on a small fixed grid. Drawing
/// it in code keeps the client self-contained and avoids unlicensed art assets.
class PixelCharacter extends StatelessWidget {
  const PixelCharacter({
    super.key,
    required this.kind,
    this.avatarStyle = AvatarStyle.defaults,
    this.avatarView = AvatarView.front,
    this.size = 112,
    this.label,
  });

  final PixelCharacterKind kind;
  final AvatarStyle avatarStyle;
  final AvatarView avatarView;
  final double size;
  final String? label;

  @override
  Widget build(BuildContext context) => Semantics(
        image: true,
        label: label ?? '${kind.name}, ${kind.title}, pixel-art character',
        child: ExcludeSemantics(
          child: RepaintBoundary(
            child: CustomPaint(
              size: Size.square(size),
              painter: _PixelCharacterPainter(kind, avatarStyle, avatarView),
            ),
          ),
        ),
      );
}

class _PixelCharacterPainter extends CustomPainter {
  const _PixelCharacterPainter(this.kind, this.avatarStyle, this.avatarView);

  final PixelCharacterKind kind;
  final AvatarStyle avatarStyle;
  final AvatarView avatarView;

  @override
  void paint(Canvas canvas, Size size) {
    final pixels = _spriteFor(kind, avatarView);
    final cell = size.width / 16;
    final inset = (size.height - cell * pixels.length) / 2;
    final colors = _colorsFor(kind, avatarStyle);
    final paint = Paint()..isAntiAlias = false;

    for (var y = 0; y < pixels.length; y++) {
      for (var x = 0; x < pixels[y].length; x++) {
        final color = colors[pixels[y][x]];
        if (color == null) continue;
        paint.color = color;
        canvas.drawRect(
          Rect.fromLTWH(x * cell, inset + y * cell, cell.ceilToDouble(),
              cell.ceilToDouble()),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _PixelCharacterPainter oldDelegate) =>
      oldDelegate.kind != kind ||
      oldDelegate.avatarStyle != avatarStyle ||
      oldDelegate.avatarView != avatarView;
}

const _avatar = <String>[
  '................',
  '.....gggggg.....',
  '....g######g....',
  '....g#hhhh#g....',
  '....g#hssh#g....',
  '....g#ssss#g....',
  '.....#ssss#.....',
  '.....##gg##.....',
  '......rrrr......',
  '.....rrrrrr.....',
  '....rrgrrgrr....',
  '....rrrrrrrr....',
  '....rrr##rrr....',
  '.....rr##rr.....',
  '.....rr..rr.....',
  '....rr....rr....',
  '....bb....bb....',
  '................',
];

const _avatarThreeQuarter = <String>[
  '................',
  '......ggggg.....',
  '.....g####g.....',
  '.....g#hhh#g....',
  '.....g#hss#g....',
  '.....g#ssss#....',
  '......#ssss#....',
  '......##gg##....',
  '.......rrrr.....',
  '......rrrrrr....',
  '.....rrgrrrr....',
  '.....rrrrrrr....',
  '......rr##rr....',
  '......rr##rr....',
  '......rr..rr....',
  '.....rr....rr...',
  '.....bb....bb...',
  '................',
];

const _avatarSide = <String>[
  '................',
  '.......ggg......',
  '......g###g.....',
  '......g#hh#g....',
  '......g#hss#....',
  '.......#sss#....',
  '.......#sss#....',
  '.......##g##....',
  '.......rrrr.....',
  '......rrrrr.....',
  '......rrgrr.....',
  '......rrrrr.....',
  '.......r##r.....',
  '.......r##r.....',
  '.......r..r.....',
  '......rr..rr....',
  '......bb..bb....',
  '................',
];

const _avatarBack = <String>[
  '................',
  '.....gggggg.....',
  '....g######g....',
  '....g#hhhh#g....',
  '....g#hhhh#g....',
  '....g#hhhh#g....',
  '.....#hhhh#.....',
  '.....##gg##.....',
  '......rrrr......',
  '.....rrrrrr.....',
  '....rrgrrgrr....',
  '....rrrrrrrr....',
  '....rrrrrrrr....',
  '.....rr##rr.....',
  '.....rr..rr.....',
  '....rr....rr....',
  '....bb....bb....',
  '................',
];

const _anubis = <String>[
  '......kk........',
  '.....kkkk.......',
  '.....kkkk.......',
  '.....k##k.......',
  '.....#kk#.......',
  '.....#kk#.......',
  '.....#ss#.......',
  '....gg##gg......',
  '.....bbbb.......',
  '....bbbbbb......',
  '...bbgbbgbb.....',
  '...bbbbbbbb.....',
  '...bbb##bbb.....',
  '....bb##bb......',
  '....bb..bb......',
  '...bb....bb.....',
  '...kk....kk.....',
  '................',
];

const _ra = <String>[
  '....g.ggg.g.....',
  '.....ggggg......',
  '....ggggggg.....',
  '.....ggggg......',
  '......###.......',
  '.....#yyy#......',
  '.....#yyy#......',
  '....gg##gg......',
  '......rrrr......',
  '.....rrrrrr.....',
  '....rrgrrgrr....',
  '....rrrrrrrr....',
  '....rrr##rrr....',
  '.....rr##rr.....',
  '.....rr..rr.....',
  '....rr....rr....',
  '....bb....bb....',
  '................',
];

const _isis = <String>[
  '......g.........',
  '.....ggg........',
  '....ggggg.......',
  '.....###........',
  '.....#sss#......',
  '.....#sss#......',
  '....gg##gg......',
  '.....pppp.......',
  '....pppppp......',
  '...ppgppgpp.....',
  '...pppppppp.....',
  '...ppp##ppp.....',
  '....pp##pp......',
  '....pp..pp......',
  '...pp....pp.....',
  '...bb....bb.....',
  '................',
  '................',
];

const _horus = <String>[
  '......kk........',
  '.....kkkk.......',
  '....kk##kk......',
  '....k#ww#k......',
  '.....#ww#.......',
  '.....#ss#.......',
  '....gg##gg......',
  '......llll......',
  '.....llllll.....',
  '....llgllgll....',
  '....llllllll....',
  '....lll##lll....',
  '.....ll##ll.....',
  '.....ll..ll.....',
  '....ll....ll....',
  '....bb....bb....',
  '................',
  '................',
];

const _osiris = <String>[
  '......g.........',
  '.....ggg........',
  '.....###........',
  '.....#gg#.......',
  '.....#sss#......',
  '.....#sss#......',
  '....gg##gg......',
  '......vvvv......',
  '.....vvvvvv.....',
  '....vvgvvgvv....',
  '....vvvvvvvv....',
  '....vvv##vvv....',
  '.....vv##vv.....',
  '.....vv..vv.....',
  '....vv....vv....',
  '....bb....bb....',
  '................',
  '................',
];

const _bastet = <String>[
  '....k......k....',
  '....kk....kk....',
  '.....kkkkk......',
  '.....k##kk......',
  '.....#kk#.......',
  '.....#ss#.......',
  '....gg##gg......',
  '......tttt......',
  '.....tttttt.....',
  '....ttgttgtt....',
  '....tttttttt....',
  '....ttt##ttt....',
  '.....tt##tt.....',
  '.....tt..tt.....',
  '....tt....tt....',
  '....kk....kk....',
  '................',
  '................',
];

List<String> _spriteFor(PixelCharacterKind kind, AvatarView avatarView) =>
    switch (kind) {
      PixelCharacterKind.avatar => switch (avatarView) {
          AvatarView.front => _avatar,
          AvatarView.threeQuarter => _avatarThreeQuarter,
          AvatarView.side => _avatarSide,
          AvatarView.back => _avatarBack,
        },
      PixelCharacterKind.anubis => _anubis,
      PixelCharacterKind.ra => _ra,
      PixelCharacterKind.isis => _isis,
      PixelCharacterKind.horus => _horus,
      PixelCharacterKind.osiris => _osiris,
      PixelCharacterKind.bastet => _bastet,
    };

Map<String, Color> _colorsFor(PixelCharacterKind kind, AvatarStyle style) {
  const outline = Color(0xff201b24);
  final skin = switch (style.skin) {
    AvatarSkin.warm => const Color(0xffc98256),
    AvatarSkin.sunlit => const Color(0xffe2aa73),
    AvatarSkin.deep => const Color(0xff80513f),
  };
  final robe = switch (style.robe) {
    AvatarRobe.lapis => const Color(0xff2d5b9b),
    AvatarRobe.linen => const Color(0xffece2c4),
    AvatarRobe.papyrus => const Color(0xff647a4e),
  };
  final headwear = switch (style.headdress) {
    AvatarHeaddress.nemesh => const Color(0xffd6a33a),
    AvatarHeaddress.circlet => const Color(0xffbc8530),
    AvatarHeaddress.bare => const Color(0xff59392b),
  };
  return {
    '#': outline,
    's': kind == PixelCharacterKind.avatar ? skin : const Color(0xffb9784f),
    'r': kind == PixelCharacterKind.avatar ? robe : const Color(0xffa13c36),
    'h': const Color(0xff382a2a),
    'g': kind == PixelCharacterKind.avatar ? headwear : const Color(0xffd7a735),
    'k': const Color(0xff35313a),
    'b': const Color(0xff252b40),
    'y': const Color(0xfff2c84b),
    'p': const Color(0xff8664a7),
    'w': const Color(0xffe8e4d7),
    'l': const Color(0xff476f9f),
    'v': const Color(0xff476e5a),
    't': const Color(0xffa96b4c),
  };
}
