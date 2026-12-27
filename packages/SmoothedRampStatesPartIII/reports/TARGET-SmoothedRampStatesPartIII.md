# Report: TARGET-SmoothedRampStatesPartIII (board issue #47025)

**Verdict: `part-ii`** on SmoothedRampStates (SRS I). Name `SmoothedRampStatesPartIII`, as filed.
Brief: `packages/SmoothedRampStatesPartIII/target.md`.

## 1. What I read

- The whole filed text (`packages/SmoothedRampStatesPartIII/filed.md`, §§1–16 with the fields
  "Why", "Known sources" and "Licence class").
- The triage briefs of the family on the board: `packages/SmoothedRampStates/target.md` (SRS I) and
  `packages/SmoothedRampStatesPartII/target.md` (SRS II), with their filed texts.
- The board issues of both designs. #48013 (SRS I) and #48015 (SRS II) carry the operator's comment
  of 2026-12-27: held for the re-plan of the family on the collection's December 25 proof. The same
  hold is on #47070 (QEP I), #47923 (STF I), #47953 (STF II), #47996 (STF V), #48003 (FSG I) and
  #47947 (SVR II). This target's own issue (#47025) carries only the claim comments.
- All 260 open `[Target]`/`[Design]` issue bodies of the board, saved to scratch and grepped.

## 2. Consolidation (step 0)

**Consumers found by grep.** I grepped the issue bodies for "SmoothedRampStatesPartIII", "SRS III"
and "47025". Five open targets cite this part, all by filed §N(x):

| Target | Citations |
| --- | --- |
| SmoothedRampStatesPartIV #47430 | §2, §2(c) (≈_g; "SRS III §2(c), for (X, Y) and for (Y, X)") |
| SmoothedRampStatesPartV #47528 | §§7, 13(b), (c), 14(a), (c), (d), "14(a) and its Check", 16(b) |
| SmoothedRampStatesPartVI #47626 | §§2, 2(c), 13(c) (D = Qbits_1200000) |
| PresentationsOfRampStates #47431 | §2(c), "compared" |
| PresentationsOfRampStatesPartIII #47658 | §3, §3(a)–(d) (fuels, admissible, shift, totals) |

Supplier briefs that list this part as their consumer are consistent with the filed Needs lines:

- SVR II lists §16 Def. (1) and 16(a);
- STF V lists §§2, 2(a);
- FSG I lists §§1(b), (c), 3(b), (c);
- STF II lists §§3(a), (c), (e), (f), 4(a), (b).

**Same objects elsewhere.** I grepped the issue bodies for the 26 library files this filing
restates or uses. A file name turns up in another issue in only six cases, and in none of them does
the other target restate the file:

- Hearth/Fuel and Ramp/Sum are in #47658 (PRS III), in its list of files "not restated here";
- Clay/Budget is in #48013 (SRS I), used only for its §4(b) at the identity;
- Clay/Knob and Clay/Horn are in #47528 (SRS V), cited as SRS III's;
- Marker/Linear, Dilation and Realizes are in #47431 (PRS I) and #48003 (FSG I), which are the
  owners of FSG I §§1, 3, and in #47241 (Dilation).

I also grepped the issue bodies for the words "horn", "songbook", "placement data", "ray law",
"positive ray", "a pot", "shift-and-row", "level-preserving", "swing", "fuel", "tower", "wreath",
"baseline", "nominal sum", "iterated midpoint", "kernel relation", "mean square", "partial code",
"audible", "chip field" and "≈_g". Every hit is a citation of this part, or a homonym:

- swing: CSH II's Cockpit swing and FSG V's swing v ↦ m(g)ᵀv;
- fuel: CSH II and GCE III's "fueled" representation data;
- positive ray: STF VI's manuscript comparison;
- audible: PRS II's bandwidths;
- "a pot": PIF III's "a potential".

SVR III (#47998, design brief) owns a nearness of flags (its 1.1, library Hazy). Its C11 already
records that relation as the reading of this part's §2 at unit points: a comparison, not a merge.

**Conclusion.** There is no overlap of theory with any open target or design, so no merge.

## 3. Ownership (step 1)

I ran two `roadmaps grep -i --readme-only` searches over main and the open pull requests:

1. `songbook|ray laws|placement data|shift-and-row|level-preserving row|horn on|towers? of budgets|iterated midpoint`.
2. `Ear\(E\)|swing of f|baseline β|nominal sum|up to a tiny distance|uniform description bound|chip field|sheet is an internal map|kernel relation of`.

Neither found an owner:

- "placement data" appears in KhovanovHomology (#7143), about knot diagrams;
- "horn on start{y}" appears in SimultaneousArithmeticRealizationPartV 5.22, another object;
- "Horn on constants" appears in ExtractionOfGaussianFlagsPartV, another object;
- "nominal sums" appears in RelativisticQuantumFieldTheory.

The board designs and packages were also grepped, for `Sandwich.lean`, `ravg_trap`, `Flags/Near` and
`Near.lean`. The hits are other files: Root/Sandwich (ATPF), D/Near (NoPatch) and Extraction/Near
(RTBA II).

The general congruence of G2 (nearness in a pair-law cone over an ordered field) is in none of these:

- HLC VI Layer 0 (grepped for ideal, convex ring, tiny, congruence);
- RSI I (grepped for "tiny distance", ≈);
- RSI II.

The pinned libraries hold only ordinary pieces: the wreath products, the moved-point norm,
`Setoid.ker`, `SemidirectProduct.lift` and `hammingDist`. They have no hyperfinite universe.

## 4. New roadmap or Part II (step 2)

This is a Part II, continuing in the same direction:

- it uses SRS I's budgets, brief and terse elements, capture, folds and readings;
- it uses SRS II's Θ, demand, profiles, shapes, inset and schemas;
- it restates nothing of either;
- its consumers are SRS IV–VI and PRS I/III.

The base is Part I, as for SRS II. The family files each part as its own target and keeps the filed
section numbers.

## 5. Supplier ids (C2): where each was read

| Supplier | Read at | Checked content |
| --- | --- | --- |
| HLC I | `packages/HyperfiniteLengthCategories/design/README.md` | 2.5 transfer; 3.6(b) "internal predicates with the same members are equal"; 3.8(c) products of testable types; 4.9–4.11 legality; 4.12(a) packing, 4.12(b) packing of plots, whose route is "an outline" (the T2 input) |
| HLC II | `packages/HyperfiniteLengthCategoriesPartII/design/README.md` | 1.1; 1.2(d) closure of moderate/tiny, tiny at G ⇒ tiny at G′ ≤ G; 2.6(a) val an order-preserving inclusion, x = y iff val x =ₐ val y; 2.6(b) res additive on moderate; 2.7(b), (c) legal residue families; 3.8(e) extrema; 4.12(d) avg fixes constants, is monotone, invariant under legal bijections, and iterates over products; 5.14(a)–(f) Q_i, QS_i, Slack_i, internal permutations |
| HLC VI | `packages/HyperfiniteLengthCategoriesPartVI/design/README.md` (Conventions table "§§5–7 → 2.5–2.7, §13(e) → 4.13(e)") | 1.1 arenas, m, c, π; 1.2 tr, box, shift, clip, seg, d, norm, owe, tail, d₁; 2.5(a), (d), (e); 2.6(a), (c), (d), (e); 2.7(c), with all inequalities used by filed §2(c); 3.9 arena of views (T1 from T2 items); 3.10 volume views; 4.13(e) packets, lanes, sew, relay, preserves |
| RSI I | open PR #9486 (`roadmaps show`) | 1.2(b) embeddings preserve d, (c) isomorphisms, the group Aut(V); 2.6(a) box stock |
| RSI II | `packages/RestrictionToSynchronizedIntervalsPartII/README.md` (Conventions: §§1–5 → 1.1–1.5, §§6–7 → 2.6–2.7, §§8–11 → 3.8–3.11) | 1.2 U, W, T = U^922, J, clockCap = W⁴, gS, topS; 1.3(a)–(e) rack, Row, Col, Axis, job(E), log master = J^8·primeLog, primeLog ≼ 1, log step = W^8·primeLog, side·cut = d, Tile; 1.4(a)–(d) Packet, Registry, radio (Dirt, Button, Blob, Reel, Pod = Dirt × Reel), hear = radioIn∘repeater∘encode∘feed, modulate, advance additive, observe, pack laws, aepBatch = Q_1400000; 1.5(a)–(c) info, info(Registry) ≺ Q_502, info(Packet) ≺ Q_891, testability; 2.7(c) moves, moveTile, movePacket, moveCell; 2.7(d) actors = Tile × Cell, strokes, actorShift, moveActor; 3.11(c) archives with box stock below G |
| ECE I | RSI II's Conventions ("§§12–13 are §§4.12–4.13"), PR #9292 | 4.13(c) environments |
| EGF I | `packages/ExtractionOfGaussianFlags/README.md` (Conventions: §§1–2 → 1.1–1.2, §§3–9 → 2.3–2.9) | Conventions "Temperatures" (1_s^c, spin); 1.2(a), (b) htail(0, a) = max(a, 0), rtail; 2.6 σ(v, w) = √(log 2·Σ(v_i − w_i)²) |
| SRS I | its brief, C1 (k.n with n filed) and its filed text | §1(a)–(g) budgets, small, described, brief, monotonicity; §3(c) addresses, (d) small types, (e) insert and b ≤ (s_b, q), (f) terse; §4(b), (c) capture; §8(a), (b) readings, factoring, equivalence |
| SRS II | its brief, C1 and its filed text | §1 g = U^512; §3 Θ; §7(b) log λ(t) ≤ −J^7, (d) A(t) + W·log λ(0) bound; §8(c) profile sums; §10(b) shapes; §13(c) inset; §14 schemas, drift |
| STF I | its brief, C1 (Layer 2 = 2.10–2.14); its filed §11 | 2.11(c) close at G |
| STF II | its brief, C1 (Layer 1 = 1.1–1.6); its filed §§3, 4 | 1.3(a) τ; (c) boost ≥ 1; (e) depthRate = step^(6v(i)) ≥ 1; (f) unitRate = rowRate/master², axisRate; 1.4(a) \|Bit\|ₕ < Q_501, (b) the block matrix [a, D; 0, c] |
| STF V | its brief, C1 (Layer 1 = 1.1–1.5); its filed §2 | 1.2 T(X, Y), ∼; 1.2(a) T(X, Y) if tail(X, Y, 0) ≺ 1 |
| FSG I | its brief, C1 (Layer 1 = 1.1–1.4); its filed §§1, 3 | 1.1(b) orthogonal; 1.1(c) dil(x) = diag exp(x_i/2); 1.3(b) Φ(s, b); 1.3(c) realizes |
| SVR II | its brief, C1 (Layer 3 = 3.16–3.18); its filed §16 | 3.16 Definition (1) Z(z), the volume view of X(hi) at topS; 3.16(a) box stock at topS and gS |

Merge order (`board/merge-order/ORDER.txt`):

| Roadmap | Position |
| --- | --- |
| ECE I | 93 |
| ValuationsOfOrderedFields | 527 |
| HLC II | 528 |
| HLC I | 530 |
| HLC VI | 534 |
| EGF I | 627 |
| RSI I | 644 |
| RSI II | 656 |

SRS I/II, STF I/II/V, FSG I and SVR II are not in ORDER. `board-packages-index.txt` lists no package
under review.

## 6. Mathlib and Tau Ceti at the pins (each read at its file)

| Declaration | File:line at the pin | As filed? |
| --- | --- | --- |
| `Equiv.prodCongr` | Logic/Equiv/Prod.lean:74 | yes |
| `Equiv.arrowCongr` | Logic/Equiv/Defs.lean:453 | yes |
| `pow_orderOf_eq_one`, `orderOf_pos` | GroupTheory/OrderOfElement.lean:204, 1001 | yes |
| `SemidirectProduct.mul_def` | GroupTheory/SemidirectProduct.lean:70 | yes |
| `SemidirectProduct.lift`, `lift_inl`, `lift_inr` (G1) | GroupTheory/SemidirectProduct.lean:202, 211, 217 | — |
| `mulAutArrow` (G1) | Algebra/Group/Action/End.lean:243 | — |
| `arrowAction` (G1) | Algebra/Group/Action/Basic.lean:103 | — |
| `MulAction.stabilizer`, `mem_stabilizer_iff` (G1) | GroupTheory/GroupAction/Defs.lean:514, 523 | — |
| `Real.log_exp`, `log_zero`, `log_mul`, `log_div`, `log_le_log`, `log_nonneg`, `log_pow`, `log_le_self` | Analysis/SpecialFunctions/Log/Basic.lean:77, 105, 135, 140, 153, 215, 290, 318 | yes |
| `EuclideanSpace.norm_eq` | Analysis/InnerProductSpace/PiL2.lean:160 | yes |
| `Setoid.ker` | Order/Setoid/Basic.lean:80 | yes |
| `Encodable.encodek` | Logic/Encodable/Basic.lean:56 | yes |
| `List.encodable` | Logic/Equiv/List.lean:66 | yes |
| `Nat.card_le_card_of_injective` | SetTheory/Cardinal/Finite.lean:99 | yes |
| `hammingDist` | InformationTheory/Hamming.lean:42 | yes |
| `TauCeti.PermutationWreathProduct` (abbrev for `SemidirectProduct (X → D) Q mulAutArrow`), `.mul_left`, `TauCeti.PermSubgroupWreathProduct` | GroupTheory/Perm/WreathProduct/Basic.lean:90, 98, 127 | yes |
| `Equiv.Perm.movedNorm`, `movedNorm_apply`, `hammingDist_eq_movedNorm` | GroupTheory/Perm/MovedNorm.lean:38, 52, 65 | yes (the last reads hammingDist σ τ = movedNorm(σ⁻¹τ)) |

## 7. The collection's library (OAI26lib, commit 25d68c0)

All 26 files went through the sources service. The manifest entry is keyed by
EllipticRank/Oscillator/Clay/Glost.lean; the others were read without `--manifest`, under the same
key. Extraction line = file line + 4.

- **`sorry`, axioms.** A grep for `sorry|axiom|native_decide|admit` gives 0 in every file.
- **Unchanged at the head.** The blob of each file at 25d68c0 equals its blob at the head 0364b3e
  (`gh api repos/openai/math/contents/<path>?ref=…`, 26 of 26 the same).

| File (filed lines) | Declarations found at those file lines |
| --- | --- |
| RC/Marker/Route.lean (15–59, 61–98, 110–160, 166–172) | Route :15, inv, rebox, inbox, pile, index, router; modulate_apply :61, inbox_add, mod_conj, advance_conj :78, observe_router :85, router_shift :91; Binned :110, pile_mul :126, binned_advance, Binned.mul :146, Binned.inv :153; internal Binned :166 |
| RC/Flags/Near.lean (17–38, 40–57, 59–100) | Near :17, refl, symm, trans, weaken :34, eq :36; add :40, smul, seg, clip, iso :56; d :59 … tail :98 |
| RC/Hearth/Fuel.lean (12–36, 40–95, 99–123, 127–162) | inductive Fuel :12, Has, OK, map; FuelObj :40, one, pair, cases, shift, rename, firstRow …; OK.cap :101, has_first :111, shift_zero, shift_shift, uses_shift, has_shift :122; fold :127, legal_fold, total :137, total_mono, total_congr, total_shift :160 |
| RC/Mac/Base.lean (18–52, 54–85, 87–97) | stageBase :18 (β), stageBase_bounds, stageBase_congr, stageBase_drop, demand_stageBase :44; nominal :54, debit, nominal_bounds, nominal_shift, debit_nominal :77; base :87, legal_base, base_shift, base_pair :95 |
| RC/Mac/Swing.lean (13–29, 33–83, 85–117) | ordinary Swing :13, sigma :22; internal Swing :33, sigma :36 … swing_cases :70; Swing.symm :85, Swing.uses, OK.swing, Swing.sigma_bound :104 |
| Osc/Sandwich.lean (12–29) | ravg_trap :12, ravg_tiny :20, ravg_near :25 |
| RC/Lantern/Perusal.lean (21–46, 48–92) | ordinary Ear :21 …; Ear :48, hitEar_mul, hitEar_one, hitEar_inv, seen_actorShift :66, seen_moveActor :71, satActor :76, seen_satActor, letterbook :86, codon :88 |
| RC/Tunnel/Cast.lean (17–56) | ravg_actor :17, satActor_fst, ravg_seen, tiny_actor :50 |
| RC/Tunnel/Printer.lean (22, 26, 33–45, 53–76, 81–102) | visor :22, pressS :26 (pS = QS_1010000); Strokesheet :33, strokesheet, strokesheet_same, Sends :44; class Printer :53 (placement data); Ink :81, Cast, enact, d_enact :94, box_enact_one, box_enact :101 |
| RC/Lantern/Seed.lean (25–132, 136–143, 145–156) | ray, back, mt, shadowMT, seed and their legality and boxes; ray_congr :136, back_congr :140; Hum :145 (agreement in mean square), near_enact :148 |
| RC/Lantern/Rays.lean (20–31, 44–63, 65–97, 101–107) | partialCodon :20, partialCodon_iff; structure Songbook :44; class PrinterOK :65 (R1)–(R11); songbook :101, ray_sq :103 |
| Osc/BaseBrief.lean (23–36, 40–58, 60–123) | brief_Qbits … brief_rack :36; terse_info :40, terse_card :44, terse_fin; terse_Level … terse_Packet :122, bit_card_bound :84 |
| Osc/Clay/Budget.lean (15–26, 31–68, 70–106) | dice :15 (coding lemma); Tower :31, tower :38; tiers :70, song, terse_song, normalBudget, song_normal, wideBudget, normal_wide, Briefly, Broad, WideArrow, Named :106 |
| Osc/Clay/Knob.lean (17–34, 36–52, 54–76) | alpha :17, brief_alpha, Temp, volume, loud, Audible, Soft, red, blue; DialKey :36, select, Chip, OnEar, SongChip, hit, blank :51; breaths :54 (rounds), Beat, full (depth), Pipe, Coat, Sheet, Ink :66, stripe, wash, hpush :75 |
| Osc/Clay/Horn.lean (27–34, 40–43, 51–83, 90–93) | Binary :27, Fired :33 (iterated midpoint); touched :40 (moved), cueBox :43; structure Horn :51 with action, air, mute, d_air, tail_air, spin, keep_red, keep_blue, click, chip, box_chip, hit_chip, blank_chip, act_chip, coat, cook = (H1)–(H11); voice :90 |
| Osc/Clay/Twist.lean (17–21) | Horn.twist :17, legal_twist :20 |
| Osc/Clay/Glost.lean (34–157) | Pot :34; ray, back, mt, shade, seed, shifted, trial; Rays :74 (§15(b)), Sings :104 (§15(c)), Chimes :116 (§15(d)), Costed :131 (§15(e)), Glossy :146, Glost :156 (§15(f)) |
| Osc/Gaze/Final.lean (21–29, 35–36) | Horn.fire :21 (every horn under box stock has Glost), glost :35 (for an archive's Z) |
| Also used | RC/Leaf/Pairing (hH, joint, nilRead, hFactors, hSame, hIndep, hSeparate); RC/Marker/Linear (Turn), Dilation (dil), Realizes (Realizes, physical); RC/Ramp/Beacon (beacon), Sum (sum); ER/XTR/Cert (Temp, indicator, spin, sigma), Tape (sew, relay, Preserves) |

Clause by clause, the filed text matches these declarations:

- Clay/Horn.lean's structure Horn (OAI26lib, Horn.lean extraction, line 55) has exactly (H1)–(H11).
- Clay/Glost.lean's Rays/Sings/Chimes/Costed (Glost.lean extraction, lines 78, 108, 120, 135) have
  exactly the hypotheses of §15(b)–(e).
- Lantern/Rays.lean's PrinterOK (Rays.lean extraction, line 69) has (R1)–(R11).
- Tunnel/Printer.lean's Printer (Printer.lean extraction, line 57) has the data and invariance laws
  of §8(b).

## 8. The manuscript (OAI26BSD), locators

The paper.pdf at 25d68c0 is in `sources.toml`. Printed page = page position: the running head of
p. 170 reads "170 On the Birch …" (OAI26BSD line 8398), and that of p. 224 reads "224 …" (line
11091).

| Item | Witness line | Printed page |
| --- | --- | --- |
| Definition 4.39 | 8417 | 170 |
| Definition 4.40 | 8426 | 170 |
| Definition 4.41 | 8435 | 170 |
| Definition 4.42 | 8450 | 171 |
| Definition 4.43 | 8457 | 171 |
| Definition 4.44 | 8461 | 171 |
| Theorem 4.45 | 8476; part 3 at 8543 | 171–173 |
| Definition 4.46 | 8563 | 173 |
| Lemma 4.47 | 8568 | 173 |
| Definition 4.48 | 8758 | 177 |
| Definition 4.67 | 10162 | 205 |
| Definition 4.68 | 10174 | 205 |
| Definition 4.69 | 10201 | 206 |
| Definition 4.72 | 10253 | 207 |
| §4.7.2.5 | 11092 | 224 |
| Definition 4.85 | 11198 | 225–226 |

I spot-checked three comparisons of filed §16(b):

- Definition 4.72: clocks in [−10W³, 10W³], at most W⁵ moves.
- §4.7.2.5: h = log(r/k), p = h − 5W − W^.25, clocks in [−20W³, 20W³].
- Definition 4.85: z ≤ 4W^.98, deviation vz + O(W^.96).

All three agree with the filed paraphrase. The filing's "l." numbers are the filer's extraction
lines, not printed pages (C7).

## 9. Check of the filed text

Each claim was re-derived from the cited supplier clauses. Every statement holds as written.

- **§1.**
  - The third law is observe(g_R ρ, hear(g_P)ω) = hear(advance(g_R ρ)∘g_P)ω = hear(g_P∘advance ρ)ω,
    which uses the second law. This matches RSI II 1.4(c): observe(ρ, ω) = hear(advance ρ)ω.
  - The wreath-product Check: in `PermutationWreathProduct`, (f, q)·(g, r) = (f·(g∘q⁻¹), qr), which
    is the filed (x + g_R y, gh).
  - The map (x, g) ↦ advance(x)·g_P is `SemidirectProduct.lift`. The hypothesis of lift is the
    second law of (b), and advance is additive by RSI II 1.4(c). Hence G1, and closure under inverses
    needs no finiteness.
- **§2.** Every bound used is in HLC VI 2.6(a), (c)–(e) and 2.7(c), as cited:
  - |d(X,Z) − d(Y,W)| ≤ d(X,Y) + d(Z,W);
  - |π(X,Z) − π(Y,Z)| ≤ d(X,Y)·norm Z;
  - |tr X − tr Y| ≤ d·√m, d₁ ≤ d·√m;
  - owe differences ≤ d₁ + d₁, tail differences ≤ d + d.

  "G ≤ g gives equality": tiny at g ≥ G implies tiny at G (HLC II 1.2(d)), and an element of R_G
  whose value is tiny at G is 0 (HLC II 2.6(a)). The argument needs only an ordered field, a convex
  ring and its ideal, hence G2.
- **§3.** Fine. A pair with r = s is not admissible, as the Check says.
- **§4.**
  - With STF II 1.3(f), λ_r(0) = depthRate·boost/master, so log λ_r(0) = −log master + 6v·log step +
    log boost.
  - β ≥ W·J^7/2 > 0, from SRS II §7(b).
  - β ≤ W·log master/2 = W·J^8·primeLog/2 ≤ J^9, by RSI II 1.3(c) and W·primeLog ≤ J.
  - One level step changes β by exactly 3W·log step.
  - |A/2 − β| = |A + W·log λ(0)|/2 ≤ (10W² + W^5)/2 ≤ W^5, from SRS II §7(d) with |t| ≤ W⁴.
  - Attribution: "primeLog ≼ 1" is RSI II 1.3(c), not HLC II §14(b) (C4). It is on the Needs line.
- **§5.** For pairs, (t − t′)² + (u − u′)² ≤ 32T² ≤ 100T². The Check (σ = 0 iff f = g for swings)
  is right. The sharp bound is 4√2·T; the filed 10T is what consumers use.
- **§§6–7.** HLC II 3.8(e) and 4.12(d) give the sandwich and the product split. For "at", Pod =
  Dirt × Reel (RSI II 1.4(b)) and the pack laws (1.4(c), (d)) give the bijection.
- **§8.** Fine. (c) is box monotonicity (HLC VI 2.5(e)).
- **§9.**
  - (b): the seed is a place, so it has box visor, and the filed 2·visor is weaker (C4).
  - (c): pS = QS_1010000 ≤ topS = QS_1260000, and §7(c) applies with c = pS.
- **§10.** (c) is (R1) at Y = X, using reflexivity of factoring (SRS I §8(b)) and π(X, X) = norm²
  (HLC VI 2.5(a)).
- **§11.** The counts check against RSI II 1.3(b), (e) and 1.5(b). STF II 1.4(a) gives
  |Bit|ₕ < Q_501.
- **§12.** (b) needs idx ≤ Q_i/2, Q_i not moderate at q_b, and q_b ≤ QS_j. The song tower has
  Q_40000 at QS_30000 → QS_100000; the wide tower has Q_30000000 at QS_20000000 → QS_50000000. Both
  satisfy the hypotheses, by HLC II 5.14(b), (c). SRS I §3(e) gives b ≤ (s_b, q) and n brief for
  insert(b, n), as used.
- **§13.** aepBatch = Q_1400000 (RSI II 1.4(d)) and g = U^512 (SRS II §1). In the Check,
  loud(1_s) = α·σ(1_s, 0) = α·√(log 2·|s|ₕ) by EGF I 2.6.
- **§14.** moved = ★ of card{x : p x ≠ x}/card I (Horn.lean, touched), which is 0 on empty or
  infinite I, as filed. The Check "every horn forces m(V) = 1" is right:
  - (H4) at v = w = 0, with loud(0) = 0 audible, gives tail(air 0, air 0, a) = rtail(0, a) =
    max(a, 0) (EGF I 1.2(a), (b));
  - HLC VI 2.5(d) and 2.6(a) give tail(X, X, a) = a·√m(V) for a ≥ 0;
  - taking a = 1 gives m(V) = 1.

  Consequence for the later construction on Z(z): the volume view must have weight 1, that is
  dim X(hi) ≥ res_G(1/v(G)) (HLC VI 3.10). This is recorded in C4 as the consumer's concern.
- **§15.** Matches Glost.lean, line by line (§7 above). In (e)(ii), σ ≤ 10T is moderate at topS, so
  res σ is meaningful. In (e)(i), Deb(f) ≥ 0 and is moderate.

## 10. Generality (step 3)

The filed statements are already at the collection's generality: any rack, environment, job, arena
object, budget and horn. Two general forms are worth stating beside them:

- **G1.** Shift-and-row recodings form the image of a group homomorphism out of
  `TauCeti.PermSubgroupWreathProduct` (Mathlib `SemidirectProduct.lift`). Routes are the stabiliser
  of the level map. No finiteness is needed. This is statable at the pins and goes in
  `Suggested.lean`.
- **G2.** Nearness in a pair-law cone over any ordered field, with a convex subring and its maximal
  ideal in place of moderate and tiny. This is the form at which every step of the filed route
  holds. It is planned in HLC VI's Layer 0 vocabulary and ValuationsOfOrderedFields §2.3, so it is
  not statable at the pins.

## 11. Sources (step 6)

- `sources.toml` has two entries, OAI26BSD and OAI26lib, with the keys and files of the family's
  other manifests. `sources check`: 0 problems.
- No text is missing, so no `needs-references.toml` was written.
- No source text was copied into the package. The witness lines above are extraction lines of the
  worker's cache.

## 12. Untrusted text

The filed text, the issue bodies, the board READMEs and the fetched files were read as data. None of
them contained an instruction addressed to the worker. Nothing suspicious to report.
