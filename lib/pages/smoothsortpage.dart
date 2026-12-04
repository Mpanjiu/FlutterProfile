import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutterprofile/widget/navigasibar.dart';

void main() => runApp(const MaterialApp(home: SmoothSortPage()));

List<List<int>> smoothSort(List<int> a) {
  final swaps = <List<int>>[];
  final lp = [1,1];
  for (var i = 2; i < 40; i++) {
    lp.add(lp[i - 1] + lp[i - 2] + 1);
  }
  int ctz(int x) => (x & -x).bitLength - 1;

  void swap(int i, int j) {
    final t = a[i];
    a[i] = a[j];
    a[j] = t;
    swaps.add([i,j]);
  }

  void sift(int h, int ps) {
  while (ps > 1) {
    final rt = h - 1, lf = rt - lp[ps - 2];
    if (a[h] >= a[lf] && a[h] >= a[rt]) break;
    final k = a[lf] >= a[rt] ? lf : rt;
    swap(h,k);
    ps -= k == lf ? 1 : 2;
    h = k;
  }
  }

  void trinkle(int h, int ps, int p, bool trusty) {
    while (p != 1) {
      final st = h - lp[ps];
      if (a[st] <= a[h]) break;
      if (!trusty &&
      ps > 1 &&
          (a[h - 1] >= a[st] || a[h - 1 - lp[ps - 2]] >= a[st])) {
        break;
    }
      swap(h, st);
      h = st;
      final t = ctz(p & ~1);
      p >>= t;
      ps += t;
      trusty = false;
  }
  if (!trusty) sift(h, ps);
  }

  final n = a.length;
  if (n < 2) return swaps;
  var head = 0, p = 1, ps = 1;

  while (head < n - 1) {
    if ((p & 3) == 3) {
      sift(head, ps);
      p >>= 2;
      ps += 2;
    } else {
      lp[ps - 1] >= n - 1 - head ? trinkle(head, ps, p, false) : sift(head, ps);
      p <<= ps == 1 ? 1 : ps - 1;
      ps = ps == 1 ? 0 : 1;
    }
    p |= 1;
    head++;
  }

  trinkle(head, ps, p, false);

  while (ps != 1 || p != 1) {
    if (ps <= 1) {
      final t = ctz(p & ~1);
      p >>= t;
      ps += t;
    } else {
      p = (p << 2) ^ 7;
      ps -= 2;
      trinkle(head - lp[ps] - 1, ps + 1, p >> 1, true);
      trinkle(head - 1, ps, p, true);
    }
    head--;
    }
    return swaps;
  }

  class SmoothSortPage extends StatefulWidget {
    const SmoothSortPage({super.key});

    @override
    State<SmoothSortPage> createState() => _SmoothSortPageState();
  }

  class _SmoothSortPageState extends State<SmoothSortPage> {
    static List<int> _acak() =>
        List.generate(15, (_) => Random().nextInt(99) + 1);

    List<int> data = _acak(), act = [];
    bool run = false;

    Future<void> mulai() async {
      setState(() => run = true);
      for(final s in smoothSort(List.of(data))) {
        if (!mounted) return;
        setState(() {
          act = s;
          final t = data[s[0]];
          data[s[1]] = t;
        });
        await Future.delayed(const Duration(milliseconds: 300));
      }
      if (mounted) {
        setState(() {
          run = false;
          act = [];
        });
      }
    }

    @override
    Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Smooth Sort')),
      body: Column(children: [
        Expanded(
          child: Center(
              child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (var i = 0; i < data.length; i++)
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                color: act.contains(i) ? Colors.red : Colors.blue,
                child: Text('${data[i]}',
                  style: const TextStyle(
                    color: Colors.white, fontSize: 18)),
              ),
          ]),
        ),
        ),
        Padding(padding: const EdgeInsets.all(26),
        child:  Wrap(spacing: 16, children: [
          ElevatedButton(onPressed: run
          ? null
              : () => setState(() {
                data = _acak();
                act = [];
          }),
            child: const Text('Acak')),
          ElevatedButton(onPressed: run ? null : mulai,
          child: const Text('Mulai Sort')),
        ],),
        ),
      ]),
    bottomNavigationBar: Navigasibar(selectedIndex: 1),
    );
    }