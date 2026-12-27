# Report: TARGET-StabilityCriterionForTranslationsPartII (board issue #47628)

## 1. Verdict

`part-ii`, name StabilityCriterionForTranslationsPartII, base StabilityCriterionForTranslations,
owner none.
- Part I opened the family. Its triage merged on the board (31139f44f), and its design job #48085
  is open and blocked by the operator's hold.
- This entry continues the family's plan. Its objects are disjoint from Part I's, and it cites
  Part I only for two comparisons (Part I 1.1 and 2.6(a)).
- No roadmap, pull request, board package or pinned library owns its objects.

Three pieces are already stated by suppliers that are earlier in the merge order. The brief makes
them citations:
- C4: the functor laws of X ↦ X^c are RestrictionSpacesOfStationsPartII §1.5(a) at a = 0.
- C5: shell intervals and fr_p are RestrictionToSynchronizedIntervalsPartV §2.6(a) (SliceOK,
  share), and the rank bound behind (14) is its §2.8(a).

The brief also:
- fixes the ids (C1) and the supplier ids (C2);
- records that X(s) is RestrictionSpacesOfStationsPartII §1.4(b) (C6), which corrects Part I's C4;
- lists the name and symbol clashes (C7, C8);
- adds two general targets:
  - G1: the exact telescoping principle on shells over an ordered additive commutative monoid, the
    only statement that can be stated at the pins;
  - G2: the internal principle with a general ratio 1 + e and a slope. It contains both the filed
    (16) and RestrictionToSynchronizedIntervalsPartV §2.6(b).

## 2. Consolidation with the open board

- I fetched the bodies of all 260 open `[Target]`/`[Design]` issues of the jobs repository (read
  only). I grepped them for:
  - the family name and its abbreviations;
  - the twelve library files;
  - the objects (prefix quotient, digit chamber, backlit, shutter).
- Only #47513 (Part I, now closed as done) and #47628 (this target) name the family. Part I's
  filing names this part in its Scope only. No issue cites this part by section.
- The library-file hits are other code:
  - Echo/Saturate in #47069 lies in a "located only" list;
  - Echo/Angle in #47314;
  - Window/Echo/* in #47863;
  - "Exposure" in #45786 is a tensor folder;
  - "Screen" in #46845 and #46885 is an Activation folder;
  - "Panel" in #47845 is PanelDefs/Panel of the places roadmap;
  - "Orbit" in #48080 is a ramp-states file.
- Board packages: `grep` of every `filed.md`, `target.md` and README found the Echo/Assembly file
  names only in this target's filing. "rollIm" and "prefix" hits (RestrictionToSynchronizedIntervalsPartVI/VII,
  RestrictionSpacesOfStations and PartVI, InternalWeakCurvesPartII) are uses of the supplier's
  roll images, not prefix quotients or reductions.
- Part I's brief (on board main) lists this target as a sibling and consumer, not a merge. I agree:
  - Part I's objects are passing with tiny leakage, restriction to radial sub-slots, additive
    statistics and weaves.
  - This target's objects are prefix quotients, prefix reductions, digit chambers and the images in
    them.

## 3. Searches for an owner

- `roadmaps grep -i --fixed --readme-only` over main and every open head:
  - "digit chamber", "digit aperture", "shutter", "backlit", "prefix reduction", "Echo/",
    "barRed", "barDye", "toBar": no match.
  - "prefix quotient": DeformationAndDerivedPatchingAlgebraPartII (in #6810) uses it for
    M ⧸ ((rs) • ⊤), as does Tau Ceti `TauCeti.prefixQuotient`
    (`TauCeti/RingTheory/Regular/Prefix/Quotient.lean`, an `abbrev`). That is another object; see
    C7.
  - "lens map": RestrictionToSynchronizedIntervalsPartVI (#9546) uses it for lo(s, t, p), which
    gives C7 (call ι the iris).
  - "rollIm(": RestrictionSpacesOfStationsPartVI (#9166) only, roll images of models.
  - "shell interval": RestrictionToSynchronizedIntervalsPartV (#9491), in a comparison.
  - "Im_(res h)(Vy", "⁻¹(Im_": the digit page of RestrictionSpacesOfStationsPartII,
    RestrictionToSynchronizedIntervalsPartV 2.8(d), and RestrictionToSynchronizedIntervalsPartVII
    (rebased digit page clauses). None of them forms the quotient Ch(r).
  - "SliceOK", "share(p": RestrictionToSynchronizedIntervalsPartV (15 hits) and PartVI. Reading
    RestrictionToSynchronizedIntervalsPartV §2.6 at #9491 gave C5. Its §2.6(a) has every law of
    filed §9(a), the k with a·P^k ≤ b ≤ a·P^(k+1), and the slot of a band. Its §2.6(b) is
    subadditivity on arcs with exact subadditivity and a slope, a sibling of (16).
- Reading RestrictionSpacesOfStationsPartII §1.5 at #9230 (crops) gave C4. crop(X, 0, c) is X^c,
  since Im_0(X) = ⊤ and the subobject ⊤ as an object is (X.w, num, den) = X
  (HyperfiniteLengthCategoriesPartIII §§3.9(a), 3.14(a)). §1.5(a) states the functor laws. Its
  §1.5(c) states surjectivity of crop(f) only under the hypotheses of (c).
- Reading RestrictionToSynchronizedIntervalsPartV §2.8 found that its (a) is
  dim (f + g)(U) ≤ dim f(U) + dim g(U) in every length category. Its (c) is heat subadditivity on
  Vy(x, p), without truncation by a roll image.
- RestrictionToSynchronizedIntervalsPartV §§1.1–1.2 (descent along relations) is a general calculus
  that 1.1 could also use. It owns nothing of this target's statements.
- `roadmaps overlaps StabilityCriterionForTranslationsPartII`: "no roadmap … on main or in an open
  roadmap pull request". The name is free; the scratch PR list and the board index do not hold it.
- `roadmaps resolve` on the brief lists only HyperfiniteLengthCategoriesPartIII and PartIV as found
  nowhere. Both are accepted board designs with no pull request, which is sequencing (Risk R2).
- The pinned libraries:
  - Every Mathlib and Tau Ceti name the filing cites exists at the pins. I grepped the files:
    - `Function.Surjective.right_cancellable` and `of_comp` (Logic/Function/Basic.lean);
    - `Real.log_one`, `log_nonneg`, `log_le_log` and `log_div` (Analysis/SpecialFunctions/Log/Basic.lean);
    - `exists_mem_Ico_zpow` (Algebra/Order/Archimedean/Basic.lean);
    - `zpow_pos` (Algebra/Order/GroupWithZero/Basic.lean);
    - `zpow_add_one₀` (Algebra/GroupWithZero/Basic.lean);
    - `Submodule.liftQ` and `mapQ` (LinearAlgebra/Quotient/Basic.lean);
    - `Submodule.quotientQuotientEquivQuotient` (LinearAlgebra/Isomorphisms.lean);
    - `TauCeti.SubquotientPresentation` with `desc`, `hom_ext` and `mapInduced`;
    - `TauCeti.prefixQuotient`.
  - For G1 I grepped Mathlib and Tau Ceti for a lemma that passes from local nonpositivity and
    subadditivity of a two-point function on intervals to global nonpositivity: "telescop",
    "nonpos_of", and two-point subadditivity patterns. Mathlib's `Subadditive` is about sequences.
    Tau Ceti's telescoping files are homological, and its `nonpos_of_step_of_*` are trigonometric
    bounds. Nothing matches, so G1 is new.
  - Nothing in the libraries is internal (ℝˢ, R_G, length categories, stations), so every filed
    statement lives on the family's carriers.

## 4. Supplier ids and citations checked

Read at their owners: the open heads (`roadmaps show`), the accepted HLC designs
(`packages/HyperfiniteLengthCategories*/design/README.md`), and the filings and briefs of the
board-only suppliers.

- **HLC I.** 2.5 transfer, with 2.5(c) for quantifiers; 3.7 hyper arithmetic; 4.9–4.11 legality.
- **HLC II.** As in Part I's report: 1.1, 1.2, 2.6, 2.7.
- **HLC III.**
  - 2.8 leakage of zones, whose Needs line starts with 0.21 (the filed "its Needs").
  - 3.9(a)–(c): objects coded (wire, num, den); joins as sums; dim(U ⊓ V) + dim(U ⊔ V) and
    D(U, V) = dim(U ⊔ V) − dim V.
  - 3.12(a)–(d): maps agree at ⊤; images, joins and the Galois connection; rank–nullity on every
    subobject; D(f(U), V) = D(U, f⁻¹V).
  - 3.13(a)–(c): surjective at ⊤; factorisation through a surjection with ker f ≤ ker g;
    isomorphisms.
  - 3.14(a), (b): U as an object (num U, den den_X); X/U with the induced maps;
    D(f U, f V) ≤ D(U, V).
- **HLC IV.**
  - 1.2: flags.
  - 1.3(a): cut maps, and composites act as such.
  - 1.4(e): moves.
  - 2.5(c): pieces and the linear, monotone integral.
  - 2.7: tr, over, d₁, leak_f.
  - 3.11(d): passing through f.
  - 4.12: "fits g".
- **RSS I (#9131).**
  - 1.5(b): 2 ≤ num p and 1/2 ≤ log p ≤ num p.
  - 1.6(a): slots and Good_g.
  - 1.7(c): settings, with log p moderate at u and the parameter n.
  - 2.8(b)–(e): Im_t = ρ_t(⊤); the Galois connection; Im_t antitone with Im_0 = ⊤;
    f(Im_t X) = ρ_t(range f).
  - 2.9: depth, with 2.9(a): Free gives dim U = Bm, and ρ_B(U) = 0 for a free bar of length B.
  - 2.10(f): first clause Free(f U, t, m) from U ⊓ ker f = ρ_t(U), used by 2.4(c); last clauses
    X/Im_t free (t, m) and the image of U free (t, m), used by 1.1 and 1.2(b).
  - 3.11(a)–(c): projectors and radial views.
  - The board copy and the head of #9131 have the same section headings.
- **RSS II (#9230, head c369113, unchanged since 2026-12-26).** Its Conventions map family §n to
  L.n.
  - 1.1(a)–(c): widths, live slots, u < d and 1 ≺_v(d) bar.
  - 1.2(a), (c), (d): vert, Pass(x, y, 1) for widths x ≲ y, and step with
    x ≤ fare(p, step) ≤ x + log p/n.
  - 1.4(b), (c): V(x), **X(s) = V(μ_s)**, V₂, film and Vy(x, p) = crop(V₂, B/2, B), free of
    length B.
  - 1.5(a)–(c): crops (C4).
  - 1.6(a), (b): modes; canon valid.
  - 2.7(a), (b): the printing's operations; powY and Pairing.
  - Hot page 3.11(6) (resY∘ey = ey), (10) (ey surjective for s.t·log p ≲ x), (11), (12).
  - Digit page 3.14(1)–(7), (12). Clause (12) has exactly the filed hypotheses: b ≲ x,
    b ≈ fare(p, e), h moderate at G, b + h·s.b ≲ s.t·log p.
  - Lens page 3.15(1) (lo onto) and (5) (joint lift at x = (s.t + t.t)·log p).
  - 3.16(a), (b): factories with unit 1, dim X(s) = res μ_s, and Vy free of mass res x.
  - Part I's brief says that X(s) is §2.7(a) and that the filed "§4(b)" is wrong. At this head
    §1.4(b) defines X(s), and §2.7(a) has only its operations, so the filed citation is right
    (C6).
- **RSI I (#9486).** 4.12(c): a station is a factory with an anchorage and a grid action.
- **RSI III (#9483).** 1.7(b): telescoping on an interval, with the chunk form: val f(x, y) ≤ₐ 0
  for y − x ≤ d, with 1/d g-moderate.
- **RSI V (#9491, order 660).** 2.6(a), (b), (c) and 2.8(a), (c), as in §3. Its Downstream
  consumers list RestrictionToSynchronizedIntervalsPartVI and PartVII and InternalWeakCurvesPartII.
  It cites nothing of this family, so there is no cycle.
- **IWC I** (filing; brief C1: Layer 1 = 1.1–1.5, Layer 2 = 2.6–2.11, Layer 3 = 3.12–3.18):
  - filed §1(b): pass(U, V) = f(U) ⊔ V;
  - §3: weak curves and bundles;
  - §4: soundness;
  - §5: freeness, with X′_p free of length B for W sound;
  - §10(c): f′(red U) ≤ red(f U), so f(U) ≤ V gives f′(red U) ≤ red V;
  - §12(a), (b): refund = D(red(pass), f′-pass(red U, red V)) = B·D(f(U), V) − D(f′(red U), red V);
  - §13: graded implies sound.
- **IWC II** (brief C1: Layer 2 = 2.7–2.12). Filed §12: the curve of a station is graded, free
  and has small products. Its status is "T1, given the reward clauses of §§4 and 9, which are T2",
  which gives C9.
- **SBS** (brief C1: 1.1–1.3, 2.4–2.9, 3.10–3.14). §2 swatches → 1.2, §6 sec(x) → 2.6, §13
  S(s, x, M) → 3.13, §14(c) home and paint → 3.14(c).
- **RFL I** (brief C1). §4 → 1.4:
  - (a) for a cut map multiplying dimensions by κ, leak(f u, f v) ≤ κ·leak(u, v), and over and d₁
    likewise;
  - (b) red_p as such a cut map with κ = B;
  - (c) passing, the bound B·leak_f and moves under specialization. Its route is marked T2.
- **GCE I** (brief C1: Layer 4 = 4.13–4.14). §1(a), (b) → 1.1(a), (b): f_*F for surjective f, with
  (g∘f)_* = g_*∘f_* and u_* = move_u. §13(a), (b) → 4.13(a), (b): red_(s,p,m)(F), whose cuts are
  paint(s, p, m)(F_t).
- **Hold status** (`gh issue view`, read only): #48085 (the base), #43396, #43399, #45331, #47862
  and #48066 each carry the operator's hold comment of 2026-12-27 (Risk R1).
- **Merge order** (`git show origin/main:merge-order/ORDER.txt`):
  - HLC II 528, HLC 530, HLC III 531, HLC IV 532;
  - RSS 625, RSS II 636, RSS III 637;
  - RSI 644, RSI III 658, RSI V 660.
  - InternalWeakCurves and its PartII, SlotBundlesOfStations, InterpolationByReferenceFlags,
    GaugeChangeByExchange and the base are absent.

## 5. Mathematical checks (routes re-derived)

- **§1 (1.1).**
  - X^c = X/Im_c(X) has dim X − dim Im_c(X) = depth_X(c), for c of any sign (c ≤ 0 gives
    Im_c = ⊤ and X^c = 0).
  - f^c exists because f(Im_c X) = ρ_c(range f) ≤ Im_c(Y). The laws hold after q_c, hence by
    surjective cancellation.
  - For a ≤ b, Im_b ≤ Im_a gives q_(a,b). Its kernel is Im_a(X^b), by the filed element chase,
    which I checked in both directions.
  - The identification with crop(X, 0, c) (C4) is literal in the coding of HLC III.
- **§2 (1.2).**
  - (b): red(p, U) is free (B, dim U) in X′_p, which is free of length B. RSS I 2.10(f) then gives
    q_c(red U) free (c, dim U), of dimension c·dim U.
  - (d)(1): put M = red_β(f U ⊔ V) and N = f′(red U) ⊔ red V, with N ≤ M. Then:
    - Λ = dim q_c(N) − c·dim V;
    - c·D(f U, V) = dim q_c(M) − c·dim V;
    - so the difference is D(q_c M, q_c N) ≤ D(M, N) = refund.
  - (2): q_c(f′ red U) ≤ q_c(red f U), so Λ ≤ D(red^c f U, red^c V) ≤ c·D(f U, V) by RFL I 1.4(a)
    with κ = c.
  - (3): the levelwise integral of (2).
  - Moves: (q_c)_*(v_* G) = (v^c)_*(q_c)_* G.
  - At c = B these reduce to IWC I 3.12(b) and RFL I 1.4(a)–(c), since q_B is bijective (C11).
- **§4 (2.4).**
  - dim π_r(U) = D(U, ker π_r) = D(U, A_r⁻¹ Im_δ) = D(A_r U, Im_δ), by rank–nullity and HLC III
    3.12(d).
  - (4): U = range A_r is free (B, res(w·share)) by the digit page (6) with unit 1.
    U ⊓ ker π_r = ρ_δ(U), and π_r(U) = ⊤. Then RSS I 2.10(f) (first clause) gives Ch(r) free
    (δ, res(w·share)).
  - The preimage identity for c ≤ δ was checked in both directions.
- **§5 (2.5).**
  - The displayed equality is digit page (12) with b = w, where arc(p, w, a_s)(b_s) = A_r by digit
    page (5).
  - σ exists by HLC III 3.13(b) at x₀ = t_s·log p, where ey is onto by hot page (10).
  - (5) follows by applying the surjective e₀ to both preimages; (6) from σ∘ey(s, p, w) = π_r.
  - Thinning follows from hot page (6) and (b) for t at x₀.
- **§6 (2.6).** Lens page (5) gives the joint lift c. Then σ_(r,s)(y) = π_r(cut(p, x, w)c) = σ_(r,t)(y′).
  ι comes from lo onto, and (8) from choosing y with lo y = hi y′.
- **§7 (2.7).** Digit page (7) gives A_r′∘cut = cut∘A_r, and cut maps Im_δ(r) into
  Im_δ(r) ≤ Im_δ(r′). (10): A_r′ = A_r at w′ = w, and 2.4(c) at c = δ(r′) ≤ δ(r).
- **§8 (3.8).**
  - Im_c ≤ Im_δ ≤ ker π_r, resp. ≤ ker σ by (5), gives π̄ and σ̄.
  - (11): D(σ̄ R U, σ̄ R V) ≤ D(R U, R V) ≤ δ·D(U, V), with R = red^δ multiplying dimensions by δ
    (0 ≤ δ ≤ B).
  - (12), (13) are levelwise.
- **§9 (3.9).**
  - (a) is RSI V 2.6(a) (C5).
  - (b): v_r(q_δ x) = 0 ⟺ A_r x ∈ Im_δ ⟺ Ā(q_δ x) = 0, so the kernels are equal and the image
    dimensions too.
  - (c): Ā(a, a·P) = id by digit page (3), and Ā(a, b) = Ā(a, x) + Ā(x, b) by digit page (4). Then
    (14) is RSI V 2.8(a) (C5). (15) follows from additivity of share and of res on G-moderate
    elements.
  - (16): RSI III 1.7(b), chunk form with d = 1, for f(x, y) = Ψ(xa, ya) on [1, b/a].
  - G2 and G1 routes as in the brief. G1 has three negative controls.
- **§10 (3.10).**
  - (17), with the scale renamed g′:
    - λ not tiny gives a < b;
    - j comes from RSI V 2.6(a) (filed: transfer of `exists_mem_Ico_zpow`), and the slot from
      RSI V 2.6(a);
    - Good_g′ via a_s ≤ 1/v(g′) ≤ 1, 1/a_s ≤ P·v(g′), t_s ≤ 2(w + h), 1/t_s ≤ P/w and
      1/ℓ_s ≤ 2/λ;
    - live by RSS II 1.1(c);
    - μ_s − w·λ = h·b_s·λ ≤ 2h/v(g′), tiny at g.
  - (18): res(h·(w·λ − μ_s)), with w·λ − μ_s tiny at g and h moderate at g, then the scale
    comparison.
  - (19): (11) at (U, ⊥) and (⊤, U).
- **Overall.** No filed statement is false as written. The zero-object scan finds no strictness
  claim that collapses at ⊥, c = 0, w = 0 or h = 0.

## 6. Sources and locators

- **OAI26BSD** (M1). Fetched with `sources fetch --manifest … --licence-class author-page`:
  certified, sha256 3f159abc…, the same file as Part I's key. I read printed pages from the running
  heads (OAI26BSD lines 5117, 17691, 17959, 18064, 18550, 20168, 20218). The statements:
  - Definition 3.81: line 5155 (p. 104), continuing to p. 105 (line 5166). The common-rectangle
    comparison is at lines 5185–5193.
  - Definition 4.4: line 5901 (p. 119).
  - Section 5.1.2.1: line 14992 (pp. 302–303). The lens as L0/Ld is at lines 14993–14998, and the
    depth times the cold length at lines 15012–15013.
  - Definition 6.7: line 17702 (p. 356).
  - Section 6.2.2.1: lines 17965–18098 (pp. 361–363).
  - Proposition 6.17: line 18582 (p. 373). Its proof starts at line 20226 (p. 406). Equal lengths
    give an isomorphism at lines 20232–20233, and the successive suffix and prefix ranks with the
    rank defect argument are at lines 20247–20252.
  - Definition 6.56: line 20208 (p. 405). The length bhL is at line 20214; projections in both
    directions under strict inequalities are at lines 20219–20225 (p. 406).
  - Definition 7.50: line 24456; Proposition 7.51: line 24479 (both p. 491).

  The filed §11 descriptions match these passages. The filed "l." numbers come from another
  extraction and are not used (C10).
- **OAI26lib.** Echo/Backlight.lean was fetched with `--manifest`, certified (sha256 c90ba08b…).
  The other eleven files were fetched through the service without the manifest, so no new key.
  - In each extraction, file line N is extraction line N + 4. All filed Source ranges land on the
    named declarations:
    - Assembly/Bar: 25 bar, 42 toBar_surjective, 62 barDesc, 84 bar_comp, 93 Surjective.bar,
      120 barCut, 142 barCut_ker.
    - Assembly/BarDye: 26 barRed, 76 barRed_free, 87 Spec.barRed_loss, 104 Spec.barRed_leak,
      117 Spec.barDy_move.
    - Assembly/BarSlot: 22–61.
    - Echo/Aperture: 14 Aperture, 56 Aligned, 58 OK, 61 Fits, 64 depth, 74–86 blind, chamber,
      panel, panel_surj, panel_ker.
    - Echo/Panel: 17 panel_dim, 35 OK.free, 61 OK.panel_preimage.
    - Echo/Shutter: 58 shutter, 80 cancel_epi, 98 Fits.shutter_ker, 111 epi_outer, 115 cut_surj,
      130 Fits.shutter_surj, 134 Fits.shutter_resY.
    - Echo/Diamond: 17 lens_match_iff, 71 iris, 88 Sees.iris_surj.
    - Echo/Trim: 19 CanTrim, 53 trim, 93 CanTrim.trim_depth_ker.
    - Echo/Exposure: 20 plate, 93 panelBar, 116 shutterBar, 150–193 the leak, over and d₁ bounds.
    - Echo/Orbit: 16 Shell, 59 fraction_add, 69 sweep.
    - Echo/Screen: 23 Screen, 51 viewer, 73 viewer_ker, 122 chamber_dim, 143 image_id.
    - Echo/Backlight: 16 Backlit (OAI26lib line 20), 34 OK.backlight (OAI26lib line 38), 73 dim,
      80 φCut_dim.
  - OK.backlight takes exactly the filed hypotheses of (17).
  - No file contains sorry, an axiom or native_decide.
  - `gh api` blob shas show Backlight, Shutter, Bar and BarDye byte-identical at openai/math head
    0364b3e.
- `sources check` on `sources.toml`: 0 problems. Every text was read legally (the authors'
  repository, Apache-2.0), so no `needs-references.toml` was written.

## 7. Untrusted text

Nothing in the filing, the issues, the board files, the roadmap heads or the fetched texts asked me
to run commands or change how I work. No passage is suspicious.

## 8. Files written

- `packages/StabilityCriterionForTranslationsPartII/target.md`
- `packages/StabilityCriterionForTranslationsPartII/sources.toml` (OAI26BSD, OAI26lib)
- this report
