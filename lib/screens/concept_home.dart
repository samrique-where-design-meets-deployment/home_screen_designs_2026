import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/screen_spec.dart';
import '../state/design_gallery_controller.dart';
import '../widgets/design_action_button.dart';
import '../widgets/design_bottom_bar.dart';
import '../widgets/design_charts.dart';

class ConceptHome extends StatefulWidget {
  const ConceptHome({
    super.key,
    required this.spec,
    required this.controller,
    required this.screenIndex,
  });
  final ScreenSpec spec;
  final DesignGalleryController controller;
  final int screenIndex;
  @override
  State<ConceptHome> createState() => _ConceptHomeState();
}

class _ConceptHomeState extends State<ConceptHome> {
  ScreenSpec get s => widget.spec;

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value:
        (s.bg.computeLuminance() < .45
                ? SystemUiOverlayStyle.light
                : SystemUiOverlayStyle.dark)
            .copyWith(
              systemNavigationBarColor: s.bg,
              systemNavigationBarDividerColor: s.bg,
            ),
    child: ColoredBox(
      color: s.bg,
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
                child: _content(),
              ),
            ),
            DesignBottomBar(
              spec: s,
              controller: widget.controller,
              screenIndex: widget.screenIndex,
            ),
          ],
        ),
      ),
    ),
  );

  Widget _content() {
    switch (s.kind) {
      case 'finance':
        return _finance();
      case 'run':
        return _run();
      case 'weather':
        return _weather();
      case 'music':
        return _music();
      case 'transit':
        return _transit();
      case 'calendar':
        return _calendarScreen();
      case 'cycling':
        return _cycling();
      case 'calm':
        return _calm();
      case 'sports':
        return _sports();
      case 'focus':
        return _focus();
      default:
        return _editorial();
    }
  }

  Widget _top() => Row(
    children: [
      Expanded(
        child: Text(
          s.brand,
          style: TextStyle(
            fontSize: 22,
            height: 1.1,
            fontWeight: FontWeight.w700,
            letterSpacing: s.brand == 'HOUSE LIGHTS' ? -1 : -.5,
            fontFamily: _serifBrands.contains(s.brand) ? 'serif' : null,
            color: s.ink,
          ),
        ),
      ),
      _pill(s.badge, fill: s.surface, color: s.accent),
    ],
  );

  static const _serifBrands = {
    'Wayfare',
    'First Pour',
    'Marginalia',
    'FORME',
    'Supper Club',
    'Open Hall',
  };
  Widget _pill(String text, {Color? fill, Color? color}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
    decoration: BoxDecoration(
      color: fill ?? s.surface,
      borderRadius: BorderRadius.circular(24),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: color ?? s.accent,
        fontSize: 10,
        fontWeight: FontWeight.w800,
        letterSpacing: .5,
      ),
    ),
  );
  Widget _kicker(String t) => Text(
    t.toUpperCase(),
    style: TextStyle(
      color: s.accent,
      fontSize: 10,
      fontWeight: FontWeight.w800,
      letterSpacing: 1.5,
    ),
  );
  Widget _heading(String t, {double size = 32, bool serif = true}) => Text(
    t,
    style: TextStyle(
      fontSize: size,
      height: .99,
      letterSpacing: -1.1,
      fontWeight: FontWeight.w700,
      fontFamily: serif ? 'serif' : null,
      color: s.ink,
    ),
  );
  Widget _body(String t, {double size = 14}) => Text(
    t,
    style: TextStyle(fontSize: size, height: 1.35, color: s.muted),
  );
  Widget _sectionTitle(String title, {String trailing = 'View all ↗'}) =>
      Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: s.ink,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -.5,
                  fontFamily: _serifBrands.contains(s.brand) ? 'serif' : null,
                ),
              ),
            ),
            Text(
              trailing,
              style: TextStyle(
                fontSize: 11,
                color: s.accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );

  Widget _editorial() {
    final photo = s.hero != null;
    final hasFeature = s.featureTitle != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _top(),
        if (s.brand == 'First Pour') ...[
          const SizedBox(height: 16),
        ] else if (s.brand == 'Wayfare' ||
            s.brand == 'FORME' ||
            s.brand == 'Marginalia' ||
            s.brand == 'Open Hall' ||
            s.brand == 'Supper Club') ...[
          const SizedBox(height: 22),
          _kicker(s.kicker),
          const SizedBox(height: 10),
          _heading(s.title, size: s.brand == 'Open Hall' ? 42 : 37),
          const SizedBox(height: 7),
          if (s.subtitle.isNotEmpty) _body(s.subtitle),
        ] else ...[
          const SizedBox(height: 20),
          _kicker(s.kicker),
          const SizedBox(height: 9),
          _heading(s.title, size: s.brand == 'First Pour' ? 35 : 36),
          const SizedBox(height: 8),
          if (s.subtitle.isNotEmpty) _body(s.subtitle),
        ],
        if (s.brand == 'Wayfare') ...[
          _searchBox(s.action ?? ''),
          const SizedBox(height: 12),
        ],
        if (photo) ...[
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(
              s.brand == 'FORME' || s.brand == 'Open Hall' ? 4 : 18,
            ),
            child: AspectRatio(
              aspectRatio: s.brand == 'FORME'
                  ? 1.38
                  : (s.brand == 'Open Hall'
                        ? 1.62
                        : (s.brand == 'Supper Club' ? 1.6 : 1.7)),
              child: Image.asset(s.hero!, fit: BoxFit.cover),
            ),
          ),
        ],
        if (hasFeature) ...[
          const SizedBox(height: 14),
          if (s.kicker.isNotEmpty && s.brand != 'Wayfare') _kicker(s.kicker),
          if (s.brand == 'Wayfare') const SizedBox(height: 2),
          const SizedBox(height: 5),
          _heading(s.featureTitle!, size: 29),
          if (s.featureSubtitle != null) ...[
            const SizedBox(height: 5),
            _body(s.featureSubtitle!),
          ],
          if (s.action != null &&
              s.brand != 'Wayfare' &&
              s.brand != 'Marginalia' &&
              s.brand != 'FORME') ...[
            const SizedBox(height: 12),
            DesignActionButton(
              label: s.action!,
              palette: s.palette,
              controller: widget.controller,
              screenIndex: widget.screenIndex,
            ),
          ],
        ],
        _sectionTitle(
          s.section,
          trailing: s.brand == 'Basket Day'
              ? 'All aisles ↗'
              : s.brand == 'Marginalia'
              ? 'My library ↗'
              : 'View all ↗',
        ),
        _itemCards(),
        if (s.brand == 'Marginalia')
          _goalCard('June reading goal', '67%', 0.67),
        if (s.brand == 'Basket Day')
          _infoStrip(
            'Next delivery window',
            'Today, 5:00–6:00 PM  ·  11201',
            'BOOK',
          ),
        if (s.brand == 'First Pour')
          _infoStrip(
            'Pickup at First Pour',
            '8 Orchard St  ·  Ready in 8–12 min',
            'PICKUP',
          ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _searchBox(String hint) => Container(
    height: 44,
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      color: s.surface,
      borderRadius: BorderRadius.circular(24),
    ),
    child: Row(
      children: [
        Icon(Icons.search_rounded, size: 17, color: s.muted),
        const SizedBox(width: 8),
        Text(hint, style: TextStyle(color: s.muted, fontSize: 13)),
      ],
    ),
  );
  Widget _itemCards() => Column(
    children: [
      for (int i = 0; i < s.items.length; i++) _itemRow(s.items[i], i),
    ],
  );
  Widget _itemRow(String item, int index) {
    final p = item.split('|');
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: s.surface,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            width: 29,
            height: 29,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: s.bg.withValues(alpha: .5),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              (index + 1).toString().padLeft(2, '0'),
              style: TextStyle(
                color: s.accent,
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p[0],
                  style: TextStyle(
                    color: s.ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (p.length > 1)
                  Text(p[1], style: TextStyle(color: s.muted, fontSize: 11)),
              ],
            ),
          ),
          if (p.length > 2)
            Text(
              p[2],
              style: TextStyle(
                color: s.ink,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          Icon(Icons.chevron_right_rounded, size: 17, color: s.accent),
        ],
      ),
    );
  }

  Widget _infoStrip(String title, String subtitle, String trailing) =>
      Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: s.ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(color: s.muted, fontSize: 10, height: 1.3),
                  ),
                ],
              ),
            ),
            Text(
              trailing,
              style: TextStyle(
                color: s.accent,
                fontSize: 9,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      );
  Widget _goalCard(String title, String value, double percent) => Container(
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: s.surface,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(color: s.ink, fontWeight: FontWeight.w700),
              ),
            ),
            Text(
              value,
              style: TextStyle(color: s.accent, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: percent,
          minHeight: 5,
          borderRadius: BorderRadius.circular(6),
          backgroundColor: s.bg,
          color: s.accent,
        ),
      ],
    ),
  );

  Widget _finance() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 24),
      _kicker(s.kicker),
      const SizedBox(height: 8),
      Text(
        s.title,
        style: TextStyle(
          color: s.ink,
          fontSize: 38,
          fontWeight: FontWeight.w800,
          letterSpacing: -1.8,
        ),
      ),
      Text(
        s.subtitle,
        style: TextStyle(
          color: s.accent,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 18),
      Container(
        height: 190,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'THIS MONTH',
              style: TextStyle(
                color: Color(0xff9aabc0),
                fontSize: 9,
                letterSpacing: 1.8,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            SizedBox(
              height: 78,
              width: double.infinity,
              child: CustomPaint(painter: LineChartPainter(s.accent)),
            ),
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'JUN 01',
                  style: TextStyle(color: Color(0xff9aabc0), fontSize: 9),
                ),
                Text(
                  'JUN 10',
                  style: TextStyle(color: Color(0xff9aabc0), fontSize: 9),
                ),
                Text(
                  'JUN 20',
                  style: TextStyle(color: Color(0xff9aabc0), fontSize: 9),
                ),
                Text(
                  'JUN 30',
                  style: TextStyle(color: Color(0xff9aabc0), fontSize: 9),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(child: _metric(s.featureTitle!)),
          const SizedBox(width: 8),
          Expanded(child: _metric(s.featureSubtitle!)),
        ],
      ),
      _sectionTitle(s.section, trailing: 'See all ↗'),
      _itemCards(),
    ],
  );
  Widget _metric(String text) {
    final p = text.split('|');
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: s.surface,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            p[0],
            style: TextStyle(
              color: s.ink,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            p.length > 1 ? p[1] : '',
            style: TextStyle(color: s.muted, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _run() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 24),
      _kicker(s.kicker),
      const SizedBox(height: 10),
      _heading(s.title, size: 40),
      const SizedBox(height: 9),
      _body(s.subtitle),
      const SizedBox(height: 20),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: s.accent,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _kicker('01 / TODAY’S SESSION'),
            const SizedBox(height: 12),
            Text(
              s.featureTitle!,
              style: TextStyle(
                color: s.bg,
                fontWeight: FontWeight.w900,
                fontSize: 21,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              s.featureSubtitle!,
              style: TextStyle(color: s.bg.withValues(alpha: .8), fontSize: 12),
            ),
            const SizedBox(height: 13),
            DesignActionButton(
              label: s.action!,
              palette: s.palette,
              controller: widget.controller,
              screenIndex: widget.screenIndex,
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(child: _metric('24.6 km|This week')),
          const SizedBox(width: 10),
          Expanded(child: _metric('3 / 4|Sessions')),
        ],
      ),
      _sectionTitle(s.section, trailing: 'This week ↗'),
      Container(
        height: 102,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            7,
            (i) => Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 24,
                  height: [24, 43, 35, 60, 22, 39, 30][i].toDouble(),
                  decoration: BoxDecoration(
                    color: i == 3 ? s.accent : const Color(0xff596052),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'MTWTFSS'[i],
                  style: TextStyle(color: s.muted, fontSize: 9),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );

  Widget _weather() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 18),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _kicker('WILLIAMSBURG  ·  TUE, JUN 17'),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  '24°',
                  style: TextStyle(
                    fontSize: 72,
                    height: .95,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -4,
                    color: s.ink,
                  ),
                ),
                const Spacer(),
                Icon(Icons.wb_sunny_rounded, size: 70, color: s.accent),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              'Mostly sunny',
              style: TextStyle(
                color: s.ink,
                fontWeight: FontWeight.w700,
                fontSize: 19,
              ),
            ),
            _body('High 27° / Low 17° · Feels like 25°'),
          ],
        ),
      ),
      _sectionTitle('Hour by hour', trailing: '10-day view ↗'),
      Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .6),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ['Now', '1 PM', '2 PM', '3 PM']
              .map(
                (t) => Column(
                  children: [
                    Text(t, style: TextStyle(color: s.muted, fontSize: 10)),
                    const SizedBox(height: 10),
                    Icon(Icons.wb_sunny_outlined, color: s.accent, size: 20),
                    const SizedBox(height: 6),
                    Text(
                      '${24 + ['Now', '1 PM', '2 PM', '3 PM'].indexOf(t)}°',
                      style: TextStyle(
                        color: s.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
      ),
      _sectionTitle(s.section),
      _itemCards(),
    ],
  );

  Widget _music() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 18),
      Wrap(
        spacing: 7,
        children: ['For you', 'New drops', 'Jazz', 'Ambient']
            .map(
              (e) => _pill(
                e,
                fill: e == 'For you' ? s.accent : s.surface,
                color: e == 'For you' ? s.bg : s.ink,
              ),
            )
            .toList(),
      ),
      const SizedBox(height: 14),
      ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: AspectRatio(
          aspectRatio: 1.42,
          child: Image.asset(s.hero!, fit: BoxFit.cover),
        ),
      ),
      const SizedBox(height: 12),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _kicker(s.kicker),
            const SizedBox(height: 8),
            Text(
              s.title,
              style: TextStyle(
                color: s.ink,
                fontSize: 25,
                fontWeight: FontWeight.w800,
                letterSpacing: -.8,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _body(s.subtitle)),
                DesignActionButton(
                  label: s.action!,
                  palette: s.palette,
                  controller: widget.controller,
                  screenIndex: widget.screenIndex,
                ),
              ],
            ),
          ],
        ),
      ),
      _sectionTitle(s.section, trailing: 'Your queue ↗'),
      _itemCards(),
      _infoStrip('Now playing', 'Velvet Receiver · Nia Kova', 'Ⅱ'),
    ],
  );

  Widget _transit() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 24),
      _kicker(s.kicker),
      const SizedBox(height: 7),
      _heading(s.title, size: 40, serif: false),
      _body(s.subtitle),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.my_location, size: 15, color: s.accent),
                const SizedBox(width: 9),
                Text(
                  'Current location',
                  style: TextStyle(
                    color: s.ink,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Icon(Icons.swap_vert, color: s.accent),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: s.bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, color: s.muted, size: 17),
                  const SizedBox(width: 8),
                  _body('Search for a destination'),
                ],
              ),
            ),
            const SizedBox(height: 10),
            DesignActionButton(
              label: s.action!,
              palette: s.palette,
              controller: widget.controller,
              screenIndex: widget.screenIndex,
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          _pill('⌂  Home', fill: s.surface),
          const SizedBox(width: 8),
          _pill('▣  Work', fill: s.surface),
          const SizedBox(width: 8),
          _pill('+  Save a place', fill: s.surface),
        ],
      ),
      _sectionTitle(s.section, trailing: 'Live board ↗'),
      _itemCards(),
      _infoStrip(
        'Service advisory',
        'F trains run via the A between Jay St and 4 Av tonight.',
        'F LINE',
      ),
    ],
  );

  Widget _calendarScreen() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 22),
      _kicker(s.kicker),
      const SizedBox(height: 7),
      _heading(s.title, size: 33),
      const SizedBox(height: 12),
      Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:
              ['M\n16', 'T\n17', 'W\n18', 'T\n19', 'F\n20', 'S\n21', 'S\n22']
                  .map(
                    (e) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: e.contains('17') ? s.accent : Colors.transparent,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Text(
                        e,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: e.contains('17') ? s.bg : s.ink,
                          fontSize: 10,
                          height: 1.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                  .toList(),
        ),
      ),
      _sectionTitle('Today’s agenda', trailing: 'June 2025'),
      ...[
        '09:00|Design sync|45 min / Studio',
        '11:30|Lunch with Alex|1 hr / At Flora',
        '14:00|Deep work|90 min / Focus block',
        '16:30|Weekly review|30 min / Personal',
      ].map((e) {
        final p = e.split('|');
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: s.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Text(
                p[0],
                style: TextStyle(
                  color: s.accent,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p[1],
                      style: TextStyle(
                        color: s.ink,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    Text(p[2], style: TextStyle(color: s.muted, fontSize: 10)),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
      _sectionTitle(s.section, trailing: 'Tomorrow ↗'),
      _itemCards(),
      _infoStrip('Next open slot', '3:30–4:30 PM  ·  1 hour free', 'FREE'),
    ],
  );

  Widget _cycling() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 18),
      Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _kicker(s.kicker),
            const SizedBox(height: 9),
            Text(
              s.title,
              style: TextStyle(
                color: s.ink,
                fontSize: 27,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 130,
              width: double.infinity,
              child: CustomPaint(
                painter: LineChartPainter(s.accent, fill: s.bg),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['36.4 km|DISTANCE', '610 m|CLIMB', '2h 10m|EST. TIME']
                  .map((e) {
                    final p = e.split('|');
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p[0],
                          style: TextStyle(
                            color: s.ink,
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          p[1],
                          style: TextStyle(
                            color: s.muted,
                            fontSize: 8,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    );
                  })
                  .toList(),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      DesignActionButton(
        label: s.action!,
        palette: s.palette,
        controller: widget.controller,
        screenIndex: widget.screenIndex,
      ),
      _sectionTitle(s.section, trailing: 'All routes ↗'),
      _itemCards(),
      _infoStrip(
        'Saved offline',
        'This route map is ready without a signal.',
        'OFFLINE',
      ),
    ],
  );

  Widget _calm() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 20),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 23, 20, 22),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          children: [
            Icon(Icons.nightlight_round, size: 70, color: s.accent),
            const SizedBox(height: 16),
            _kicker(s.kicker),
            const SizedBox(height: 13),
            _heading(s.title, size: 34),
            const SizedBox(height: 8),
            _body(s.subtitle),
            const SizedBox(height: 16),
            DesignActionButton(
              label: s.action!,
              palette: s.palette,
              controller: widget.controller,
              screenIndex: widget.screenIndex,
            ),
          ],
        ),
      ),
      _sectionTitle(s.section, trailing: 'See all ↗'),
      _itemCards(),
      _infoStrip(
        'Your bedtime reminder',
        'Wind-down starts at 10:15 PM',
        'SET',
      ),
    ],
  );

  Widget _sports() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 22),
      _kicker(s.kicker),
      const SizedBox(height: 9),
      _heading(s.title, size: 35),
      const SizedBox(height: 14),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: s.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Row(
              children: [
                _pill('● LIVE', fill: s.accent, color: Colors.white),
                const Spacer(),
                Text(
                  '68′  ·  MATCHWEEK 32',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text(
                  'ARS',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
                Text(
                  '2 : 1',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 33,
                  ),
                ),
                Text(
                  'BRE',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              s.subtitle,
              style: const TextStyle(color: Colors.white70, fontSize: 10),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          _pill('Following', fill: s.accent, color: Colors.white),
          const SizedBox(width: 8),
          _pill('All matches', fill: s.surface),
          const SizedBox(width: 8),
          _pill('Tables', fill: s.surface),
        ],
      ),
      _sectionTitle(s.section, trailing: 'Fixtures ↗'),
      _itemCards(),
      _infoStrip(
        'Next up on matchday',
        'Sunday’s fixtures begin at 2:00 PM.',
        'SUN',
      ),
    ],
  );

  Widget _focus() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _top(),
      const SizedBox(height: 15),
      Center(
        child: Column(
          children: [
            _kicker(s.kicker),
            const SizedBox(height: 13),
            Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: s.surface, width: 15),
              ),
              child: CustomPaint(
                painter: DialPainter(s.accent),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        s.title,
                        style: TextStyle(
                          color: s.ink,
                          fontSize: 35,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        s.subtitle,
                        style: TextStyle(
                          color: s.muted,
                          fontSize: 9,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 13),
            Wrap(
              spacing: 8,
              children: ['Focus', 'Short break', 'Long break']
                  .map(
                    (e) => _pill(
                      e,
                      fill: e == 'Focus' ? s.accent : s.surface,
                      color: e == 'Focus' ? s.bg : s.ink,
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 13),
            DesignActionButton(
              label: s.action!,
              palette: s.palette,
              controller: widget.controller,
              screenIndex: widget.screenIndex,
            ),
          ],
        ),
      ),
      _sectionTitle(s.section, trailing: 'Session log ↗'),
      Row(
        children: s.items
            .map(
              (e) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _metric(e),
                ),
              ),
            )
            .toList(),
      ),
      _infoStrip('Up next', 'Read and outline the project brief', '01 TASK'),
    ],
  );
}
