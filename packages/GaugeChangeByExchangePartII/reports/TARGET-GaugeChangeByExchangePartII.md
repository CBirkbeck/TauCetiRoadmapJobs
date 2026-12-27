# Report: TARGET-GaugeChangeByExchangePartII (board issue #47576)

Verdict: **part-ii**, name GaugeChangeByExchangePartII, base GaugeChangeByExchange, no owner. The
brief is `packages/GaugeChangeByExchangePartII/target.md`.

## 1. What I read

- The whole filed text (`packages/GaugeChangeByExchangePartII/filed.md`): §§1–6 with routes, Needs,
  Source lines and statuses, the Notation, "Why it matters", Known sources and the licence note.
- Part I's brief and report (`packages/GaugeChangeByExchange/target.md`,
  `reports/TARGET-GaugeChangeByExchange.md`) and its filing (§§1, 7, 11, 12(b), 13).
- Sibling and neighbour filings, read-only:
  - GaugeChangeByExchangePartIII (#47618) and StabilityCriterionForTranslationsPartII (#47628),
    through `gh issue view`;
  - the SimultaneousVerticalRestriction filing (§12).
- The briefs and designs of every supplier:
  - HyperfiniteLengthCategories I–IV, VI (design READMEs);
  - HorizontalLengthAndPrimeStencils and its PartII (briefs and filings);
  - SlotBundlesOfStations, InternalWeakCurves and its PartII (briefs and filings);
  - the board package READMEs of RestrictionSpacesOfStations I–II and
    RestrictionToSynchronizedIntervals I, III, VI.
- At the heads of their open pull requests (`roadmaps show`): RestrictionSpacesOfStations (#9131),
  its PartII (#9230), RestrictionToSynchronizedIntervals (#9486), its PartIII (#9483), its PartVI
  (#9546), and ContinuousRankLatticesAndFiltrationsPartIII (#7443).
- `merge-order/ORDER.txt`, `scratch/open-pull-requests.md`, `scratch/board-packages-index.txt` (no
  package under review) and `roadmaps list`.

## 2. Consolidation (step 0)

Every open target and design of the brief's list was compared by object.
- **GaugeChangeByExchange (Part I, DESIGN #48066).**
  - Part I is the base, not an overlap. It owns f_* (its 1.1(a)), domination and the normalising
    lemma (2.7(a), (b), (d)), stability in integrated leakage (3.12(b)) and red_(s,p,m) (4.13).
  - This part uses them and restates none.
  - Part I's brief lists this target as its Part II and consumer.
- **GaugeChangeByExchangePartIII (#47618, available).**
  - Its Notation takes "Λ_e, π_e: Part II §2(a); VL_e(F) for a flag F: Part II §5(a)". Its §8(d)
    forms a quotient by the range of p^e at a landing of any mode, which it compares with Λ_e
    (Part II §6(a)).
  - It is a consumer. It restates no clause of this part.
- **HorizontalLengthAndPrimeStencilsPartII (DESIGN #47807, blocked).**
  - Vertical-lens shapes and models (filed §2(g)) and the fee (§2(h)) are leakages
    leak(R(U), range f(i)). No quotient object is formed. Its Relation compares the leakage with
    the length of the manuscript's quotient.
  - This target's 2.3(a) reads the fee as dim VL_e(U), through 1.1(a) for π_e, and translates
    precision at v(g) into precision at γ.
  - What the fee does not give, this target adds: relative ranks of two images (2.3(c)–(f)), the
    depth comparison (2.4) and flags (3.5).
  - HPS II's brief lists this target among its consumers (§§2(g), (g)(2), (g)(5), (h), (h)(5), (k),
    (l)). No overlap.
- **StabilityCriterionForTranslationsPartII (#47628).**
  - Its §1 has the prefix quotient X^c = X/Im_c(X) with q_c and induced maps. Its §§4–10 have the
    digit chamber of a hot section and the dimensions of images in it.
  - This target's 1.1(b) compares maps whose kernels are Im_s and Im_t, of which q_s is an instance.
    But the statements differ: a cross multiplication t·D(f(U), f(V)) ≤ s·D(f′(U), f′(V)) on a free
    object, against STF II's bound by c times the original relative rank and its descent laws.
  - The digit chamber is not Λ_i. STF II cites GaugeChangeByExchange §§1, 13 and not this part;
    this part cites no STF part. No overlap, so comparison prose only (brief C8).
- **SimultaneousVerticalRestriction (DESIGN #47932).** Its §12 lens drive is an automorphism of the
  two-slot node Lens(s, t, p) (beam), not of Λ_i. The filing distinguishes the two in §2(a).
- **Others.** The other open entries share at most a word ("lens", "vault", "etch"):
  - ArithmeticTensorProductFormulaPartIII Coffer/Vault, a vault permutation in
    FrobeniusShearsOnGridsPartII, GlobalAndLocalRegistersPartV FQ/Kiln vault;
  - RankTestsAndBlockApproximation vaults, RestrictionToSynchronizedIntervalsPartV ER/Rebase etch.

  These are all other objects. GitHub's issue search for "vertical lens" also returned #43305 and
  #47862. Neither body nor their comments contain the phrase; the search matched the words
  separately.

## 3. Ownership, suppliers and their clauses

**Searches by object, `roadmaps grep -i`, main and every open roadmap pull request:**
- "vertical lens", "thicker lens" and "Pas/Delta": no match.
- "vertical speciali[sz]ation": only SchemeAndStackFoundations, ℤ_p → 𝔽_p, unrelated.
- "midpoint convex": metric spaces and convex functions, exact forms.
- "maximum principle": complex analysis and PDE.
- "band ratio": PressureLawsAndTaggedPackets, another band.
- "cross multiplication", "lens.*quotient": lens spaces and other topics.

None owns a filed clause.

**Board packages.** I grepped every `filed.md` and `target.md` for "vertical lens", "vertical
specialisation", VL_, vault, etch and engrave, and for the collection's files Pas/Delta/{Depth,
Vault, Measure, Convex, Engrave}.
- The Pas/Delta files occur only in this filing. Part I's filing and brief name Pas/Delta/Spill,
  its own file.
- Square/STA/{Slot, Paint} occur in SlotBundlesOfStations (its 3.13, 3.14) and in
  SimultaneousVerticalRestriction (other declarations).

**Supplier ids** (brief C2). Each was read where it stands.
- *HyperfiniteLengthCategoriesPartII* design: 1.1(a) relations, (b) laws; 1.2(a) H, (b) scales,
  (c) order, (d) moderate and tiny; 2.6(a) residue field, (b) residue map; 2.7(a)–(c) the law,
  lifts, legal maps of R_G.
- *HyperfiniteLengthCategories* design: 4.9(c) constructions, (d) calculus; 4.10(b) internal maps
  legal.
- *HyperfiniteLengthCategoriesPartIII* design:
  - 2.4; 2.6(b) ⊓ and ⊔ legal; 2.6(e) dim legal; 2.8(b) the triangle law and
    D(U ⊔ V, W ⊔ Z) ≤ D(U, W) + D(V, Z);
  - 3.9(b), (c) (D(U, V) = dim(U ⊔ V) − dim V, modular law); 3.12(b) images, ⊔; 3.12(c)
    rank–nullity; 3.12(d) D(f(U), V) = D(U, f⁻¹V); 3.13(a) surjective ⟺ range ⊤;
  - 3.14(a) quotients, projection surjective with kernel U; 3.14(b) maps do not increase D;
  - 0.21, Γ-valued isotone valuations (for G2).
- *HyperfiniteLengthCategoriesPartIV* design: 1.2 flags (equal cuts give equal flags); 1.3(a) cut
  maps and their action; 1.3(d) legality of cut maps; 4.12(a) and the fitting laws.
- *HyperfiniteLengthCategoriesPartVI* design: 3.10, the volume unit max(dim V, res(1/v(G))).
- *RestrictionSpacesOfStations*, at #9131:
  - 1.5(b) 1/2 ≤ log p; 1.6(a), (b) b ≤ 2a, μ/b ≤ ν ≤ μ/a, 0 < ℓ < 1; 1.7(c);
  - 2.8 rolling actions; 2.9(a) leak(U, Im_t) = min(t⁺, B)·m in a free object; 2.9(b) concavity
    s·depth(t) ≤ t·depth(s); 2.10(d) depth_(X/U)(t) = leak(⊤, U ⊔ Im_t);
  - 3.12(c) sized views, dim U moderate at g under Mod_g(s).
- *RestrictionSpacesOfStationsPartII*, at #9230:
  - 1.1(b) u < d; 1.1(c) live slots; 1.2(a) fare; 1.2(c) fare_add; 1.2(d) fare ≥ 0 and monotone;
  - 1.4(a), (b): motor (C, H, B), X(s) = V(μ_s). This is the filed "RSS II §4", by the numbering
    its Conventions state.
  - 1.6(a), (b) modes, canon, valid, twist; 2.7 printings Y, radY, powY; 3.16(a), (b) factories,
    dim X(s) = res μ_s.
- *RestrictionToSynchronizedIntervals*, at #9486: 4.12(c) stations.
- *RestrictionToSynchronizedIntervalsPartIII*, at #9483: 1.7(c), a legal f on [0, n] with n ≼ 1
  relative to the horizon has a maximum.
- *RestrictionToSynchronizedIntervalsPartVI*, at #9546:
  - 1.10(c) powY(0) = id, powY(e + e′) = powY(e)∘powY(e′);
  - 1.10(d) dim range powY(s, p, m, e) = unit·(B·res μ_s − res(fare(p, e)·ν_s)) for valid m and
    d-moderate load. This is the input of the Corollary of §3, and of G3 at any valid m.
- *HorizontalLengthAndPrimeStencils*, brief C2 (filed §k → k.k) and filing:
  - 2.2(b) rate, warm, in range; 2.2(c)(3) the slope bounds by res(1/b_s) and res(1/a_s); 2.2(h)
    hl(⊤) =ₐ k·ν_s for P sized on (s, k);
  - 3.3(a) stable; 3.3(b) ⊤ and joins; 3.3(c) radial actions; 3.3(d)(4) v(powMat(p, e))(U)
    ⊆ₐ[g] U.
- *HorizontalLengthAndPrimeStencilsPartII*, brief C1 (§N(x) = N.m, m the letter's position):
  - 2.7 shapes and models, with f(i + j) = f(i)∘f(j), f(0) = id and the inclusion
    f(i)(R(U)) ≤ R(v_i U);
  - 2.7(2) the Lipschitz bound of the leakage; 2.7(5) the cocycle;
  - 2.8(5) the fee for stable subobjects; 2.11 halves and sizing; 2.12 station models, for every
    valid m with θ = t_s·log p·flag(m).
- *SlotBundlesOfStations*, brief C1 and filing: 3.13 S(s, x, M) for every slot; 3.14(c)
  home(s, m) = S(s, 0, const m) and paint.
- *InternalWeakCurves*, brief C1 and filing: 1.3(3), (6); 1.4(5) red(p, ⊤) = ⊤; 1.4(7) monotone;
  1.4(a) red(p, ⊥) = ⊥; 3.13 grading.
- *InternalWeakCurvesPartII*, brief C1 (2.7–2.12, fallback 2.1–2.6) and filing: 2.9 the yard, roof
  primes = menu; 2.12 the curve, graded.
- *GaugeChangeByExchange*, brief C1 and filing:
  - 1.1(a); 2.7(a) domination; 2.7(b) its consequences; 2.7(d) the normalising lemma, with exactly
    the hypotheses 3.5(d), (f) verify;
  - 3.11 (opening: the station setting); 3.12(b); 4.13 and 4.13(a), cuts of red are paint of cuts.
- *ContinuousRankLatticesAndFiltrationsPartIII*, at #7443: 2.1(b) rel(a, b) = val(a ⊔ b) − val(b);
  2.1(d) the triangle inequality (for G2).

**Additions.** One: the legality of the slot-bundle family and of home and paint (brief C5).
- The collection proves `legal_slot` (Square/STA/Slot.lean, beside `slot`) and `legal_home`,
  `legal_paint` (Square/STA/Paint.lean).
- SlotBundlesOfStations' brief restates both files: 3.13 lists slot, intercept, slot_eq, …,
  slot_spec_change; 3.14 lists pull_MM, …, home_spec_res. It omits these three.
- Its filing mentions "legal" four times, none about S, home or paint.
- GaugeChangeByExchange 4.13 asserts "this is legal" for red_(s,p,m) without a cited clause, and
  rests on the same fact.
- No other supplier needs an addition: every cited clause exists with the content used.

**Merge order.**
- Suppliers in ORDER.txt: ContinuousRankLatticesAndFiltrationsPartIII at 7; HLC II, I, III, IV, VI
  at 528–534; RSS I at 625; RSS II at 636; RSI I at 644; RSI III at 658; RSI VI at 661.
- Not yet in ORDER.txt: GaugeChangeByExchange, HPS I, HPS II, SBS, IWC I, IWC II. This roadmap
  follows all of them, and GaugeChangeByExchangePartIII follows it.
- No supplier filing cites this part except as a consumer (HPS II's brief, Part I's brief), so
  there is no cycle.

**Consumers.**
- `gh issue list --search '"GaugeChangeByExchangePartII" in:body'` returns #47576 only.
- `"GaugeChangeByExchange and its PartII" in:body` returns #47576 and #47618.
- `"GCE II" in:body` returns #47513 and #47628. Neither body contains "GCE II"; they hit "GCE I".
- Board packages naming the name: Part I's and HPS II's briefs (as consumer), the InterpolationByReferenceFlags brief
  (which says this target cites none of its ids), CalibrationOfShiftedHeightPartII,
  SimultaneousTranslatedFlagsPartIV and SimultaneousVerticalRestriction (only Part III is named
  there).

## 4. Libraries

- The pinned Mathlib and Tau Ceti have no length categories at a scale, R_G, rolling actions,
  stations or flags of this kind (as Part I's and HPS II's reports found).
- The six names of the filed Classification exist with the filed content:
  - `TauCeti.natCast_mul_le_of_two_mul_le_add` (Sequence/Basic.lean line 486: k·d_j ≤ (k − j)·d_0
    + j·d_k from 2d_j ≤ d_(j−1) + d_(j+1));
  - `TauCeti.IsConvexSeq.chord_inequality` (line 282, WithTop ℝ values, finite endpoints);
  - `TauCeti.IsConvexSeq.le_max` (line 341);
  - `TauCeti.le_chord_of_midpoint` (Midpoint.lean line 45, upper semicontinuous on [0, 1]);
  - `ConvexOn.secant_mono` (Slope.lean line 205);
  - `ConvexOn.le_max_of_mem_Icc` (Jensen.lean line 402).
- For G2: Tau Ceti has `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean line 56). It
  has no lemma of G2's shape. I grepped Submodular.lean's theorems and searched Tau Ceti and Mathlib
  for midpoint-convexity defects: the only hits are KullbackLeibler/Convex, unrelated.
- Mathlib has `Module.length` with `Module.length_eq_add_of_exact`, `length_submodule` and
  `length_quotient` (RingTheory/Length.lean). It has no join or image inequality of G2's shape.
  Tau Ceti's CategoryTheory/Subobject/Length.lean has lengths of subobjects and images, with no
  such inequality.
- So G2 is statable at the pins and is in neither library.

## 5. Checks of the filed mathematics and locators

**Routes re-derived** (each holds as written):
- 1.1(a)–(c):
  - (a) by HLC III 3.12(b)–(d).
  - (b) by RSS I 2.9(a), (b) and 2.10(d): cancel stm; for the third claim, D(V, Im_s) = s·n for V
    free in X free.
  - (c) R = f(M) ≤ f(L) = M by monotonicity, and the triangle law at (f(L), f(W ⊔ M), W ⊔ R).
    Three identities follow: D(f(L), W ⊔ R) = dim(W ⊔ M) − dim(W ⊔ R);
    D(L, W ⊔ M) = dim(W ⊔ L) − dim(W ⊔ M); D(f(W) ⊔ R, W ⊔ R) = D(f(W), W ⊔ R).
- G2: the same chain in a lattice. Its triangle inequality needs only val(x) + val(y) ≥
  val(x ⊓ y) + val(x ⊔ y) at x = a ⊔ b, y = b ⊔ c, with monotonicity. So monotone submodular val
  suffices; isotone valuations are the family's case.
- 1.2(c): IWC I 1.4(5), (7), (a) for the reduction of home(s, canon) at a menu prime (the roof's
  primes are the menu, IWC II 2.9, 2.12); then images under the surjective π_i.
- 2.3:
  - The precision argument: val γ and v(g) differ by a G-tiny amount, so ≼ at γ and at v(g)
    agree.
  - (a) HPS II 2.8(5) and 1.1(a); (b) (a) at ⊤ with HPS I 2.2(h).
  - (c), (d) HPS I 2.2(c)(3); (e) HPS II 2.7(2) at (U ⊔ V, V); (f) (e) with c moderate at g.
  - Corollary: RSI VI 1.10(d) at e and at 0, φ_0 = id. load(e) = fare/log p ≤ 2·fare by
    RSS I 1.5(b), so twist(canon, e) is valid. Then dim Λ_e = res(fare·ν_s) = τ(e)·res ν_s exactly,
    with dim Λ_0 = 0.
- 2.4:
  - (a) RSS II 1.2(c), (d).
  - The maximum principle: x a maximiser on [0, e] (RSI III 1.7(c)). If 2x ≤ e use (a, k) = (0, x);
    otherwise (a, k) = (2x − e, e − x). In both cases 2F(x) ≤ₐ F(x).
  - (b): Φ(x) = τ(e)ψ(x) − τ(min(x, e))ψ(e) vanishes at 0 and e. 2τ(k + a) = τ(a) + τ(2k + a) by
    additivity, and the size bound e ≤ 2·fare·n < H³ uses "n below the horizon".
  - (c): §1(c) for φ_k with L = K_a, M = K_(k+a), R = K_(2k+a) (K_(k+a) ≤ K_a, φ_k(K_b) = K_(k+b)).
    The defect is ≤ₐ 0 by the shift estimate: φ_k(P(U)) ≤ P(ver(powMat(p, k))(U)), HPS I
    3.3(d)(4), 2.3(f), and D(π A, π A′) = D(A, ker π ⊔ A′). The identity
    dim(W ⊔ K_x) =ₐ f(x) + dim Y − τ(x)(res ν_s − hl_s(V)) makes the τ-terms cancel, since
    2τ(x₁) = τ(a) + τ(x₂). f(0) = 0 because K_0 = ⊤.
  - At i = 0 both sides of (c) vanish.
- G1: the route of (b) uses only that τ vanishes at 0, satisfies the midpoint identity on [0, e],
  and has 0 ≤ τ(e) ≼ 1 at the precision.
- 3.5:
  - (a) via Part I 1.1(a), 4.13(a) and HLC IV 1.3(a).
  - (b) 1 ≤ b_s/a_s ≤ 2.
  - (c) res(1/v(G)) ≤ γ^(−m−1) ≤ dim Λ_i, so u_(Λ_i) = dim Λ_i.
  - (e) R_band·res(1/b_s) = res(1/a_s) and μ/b ≤ ν ≤ μ/a.
  - (d) Part I 2.7(d) with (a, b, c) = (τ(j), τ(i), 1); the hypothesis b·u_W ≤ₐ c·a·u_V reads
    τ(i)·u_(Λ_j) =ₐ τ(i)τ(j)·res ν_s =ₐ τ(j)·u_(Λ_i).
  - (f) Part I 2.7(d) with (1, τ(i)·res(1/a_s), R_band(s)), using (e) and 2.3(c).
  - Both orders by symmetry of the hypotheses.
- G3: every input used at canon holds at a valid mode m (HPS II 2.12 for valid m; RSI VI 1.10(d)
  for valid m; IWC I 1.4 for any m; Part I 4.13(a) for any m), with θ_m ≤ t_s·log p.

**Library locators.** The five Pas/Delta files and the two Square/STA files were read at commit
25d68c0 through the sources service. OAI26lib is keyed by Depth.lean; the other four Pas/Delta files
went into scratch manifests, and Slot.lean and Paint.lean were already cached. Each extraction has a
four-line header, so file line = extraction line − 4. Every filed Source line lands on its
declaration:
- *Depth.lean*: dim_image_eq_leak :16, leak_image_split :21, leak_roll_eq :28, leak_roll_ratio :34,
  bar_leak_ratio :41, dim_convex :56 (OAI26lib lines 20–60).
- *Vault.lean*:
  - vault :16, vl :20, legal_vault and legal_vl :23–24, vl_surjective :26, vl_ker :29;
  - etch :34, legal_etch :37, dim_etch_eq :40;
  - etch_mono :46, etch_bot :49, etch_top :52, leak_etch_le :56.
- *Measure.lean*:
  - Room :14; gu, gd, sm, hp, mp, mf, live :23–29; atDepth :32; model :36;
  - dim_etch :43, leak_etch :53, dim_vault :59;
  - leak_contract :69, gap_lower :77, leak_coarse :87, inclusion :96, agree :104.
- *Convex.lean*:
  - mono :31, fare_nonneg :34, fare_mod :35, fare_add :38;
  - private maximum :45, ratio :63;
  - private shift :103, private chart :115, leak_ratio :129.
- *Engrave.lean*:
  - engrave :18, legal_engrave :21, etching :24, legal_etching :27, cut_engrave :29,
    engrave_eq :33, engrave_fits :37;
  - SheetStable :48, Vaulted :54, band :58, legal_band :63, band_one :65;
  - room, good, hp :83–85; fare_pos :87, fare_mod :88, fare_large :89;
  - private dim_est :96, volume_eq :103, volume :107, volume_mod :108, volume_large :109;
  - Vaulted.toward :116, volume_X :136, band_both :145, Vaulted.contract :168.
- *Square/STA/Slot.lean*: slot :25, legal_slot :35.
- *Square/STA/Paint.lean*: home :64–65, paint :68–69, legal_home :72, legal_paint :73.

The Lean matches the filed statements:
- Room is the six standing hypotheses, with BelowHorizon z.n.
- Vaulted adds Good_g(s) and 1 ≼ fare(p, i) at v(g).
- Engrave imports Pas/Delta/Spill, Assembly/Maps and WFlags/Home, which are Part I's 2.7, 1.1 and
  4.13.

**Manuscript locators.** OAI26BSD: printed page = page position, with running heads read on pp. 122,
302 and 372.
- Definition 4.12 and Definition 4.13: p. 122 (OAI26BSD lines 6035, 6041).
- Theorem 4.14 and its local comparison (L): p. 123 (lines 6062–6079).
- The positivity remark before Definition 5.4: p. 302 (lines 14979–14980).
- §5.1.2.1: pp. 302–303 (lines 14992–15031). The L_0/L_d identification, the layer formula,
  additivity and the length formula are on p. 302; the contraction of d₁ and d₂² is on p. 303.
- Definition 6.9, the paragraph on the lens at a test prime after it, and Proposition 6.10: p. 359
  (lines 17884–17901).
- §6.2.2.1: begins p. 361 (line 17965). μ = tL, ν and L ≤ .54 are on p. 362 (line 18032). The
  whole lens d·log p·ν, the meet inclusion and e^L < 2 are on p. 363 (lines 18068–18090).
- The full digit layers and the remainder at the end of the proof of Proposition 6.10: p. 372
  (lines 18518–18530).
- The filed "l." numbers are another extraction's, with offsets of about 250 to 750 lines, and are
  not used.

## 6. Sources

`packages/GaugeChangeByExchangePartII/sources.toml` records two entries, both `author-page`,
certified, Apache-2.0, with keys as in the family's other manifests:
- OAI26BSD (paper.pdf at commit 25d68c0);
- OAI26lib (keyed by Pas/Delta/Depth.lean at 25d68c0).

`sources check` reports 0 problems. No text was unreadable, so I made no `needs-references.toml`
request.

## 7. Suspicious text

None. The filed text and the issues I read contain no instruction addressed to the agent.
