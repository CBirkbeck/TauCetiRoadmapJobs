# DESIGN-PressureLawsAndTaggedPacketsPartVIII: design report

**Design.** `packages/PressureLawsAndTaggedPacketsPartVIII/design/README.md` and `design/plan.json`. The worker's validator reports: design of PressureLawsAndTaggedPacketsPartVIII: 3 layers, 8 targets, 25 tests, 0 gaps; `validate_plan` returns no problems. The manifest `packages/PressureLawsAndTaggedPacketsPartVIII/sources.toml` keeps its two entries (OAI26RHE, OAI26lib), both certified; `sources check`: 0 problems. No references request was filed.

## What the design covers

The roadmap is Part VIII of the PressureLawsAndTaggedPackets family: the ternary step of the gate calculus. It is restated from seven files of the formal library OAI26lib (`lean/OAI/NumberTheory/RankCircuits/Sharp/Gate`: Triform, Binning, Preparation, Separation, Triangle, Simplex, Patch), with the manuscript OAI26RHE cited for comparison (Lemma 3.122, Definition 3.123, the paragraph "Three slots", Definition 3.124).

There are three layers, named by their mathematics. The section ids keep the filed numbers as minor ids, as the triage (G2) asks.
- **Layer 1, the triform and slope bins.**
  - 1.1 Triforms: (a)–(f) as filed, plus (g), the triform at every knife.
  - 1.2 Slope bins: (a)–(d).
- **Layer 2, preparation, separation and tiles.**
  - 2.3 Resolutions and preparation.
  - 2.4 Separation on one axis.
  - 2.5 Triangles and tiles. Its (b) is stated for every γ > 0.
- **Layer 3, simplices, patches and folios.**
  - 3.6 Simplices.
  - 3.7 Patches.
  - 3.8 Folios: (a)–(c) as filed, plus (d), the reference folio over every field.

**Suppliers.** PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 (its filed §§3 and 4). PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 1.5, 1.6, 2.7, 3.9 and 3.13 (its filed §§3–7, 9 and 13). Mathlib.

**Consumer.** PressureLawsAndTaggedPacketsPartIX: the correction step and the token lemma.

**End goal in the Summary.** As filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. The chain runs through the family's packet estimates and Part IX. I checked that the names exist: TateShafarevichFiniteness is on main; RankAndOrderOfVanishing and ZerosOfEllipticLFunctions are open roadmap pull requests (`roadmaps list`).

### Decisions

1. **Citing Parts V and VI.** Both are triaged targets on the board: briefs merged, no design, not in the merge order. Their triages fix their README ids as the filed numbers: Part V G3 gives 2.3 and 2.4 for §§3–4, and Part VI G6 gives 1.3–1.6, 2.7, 3.9 and 3.13. The Needs lines cite those ids with signed lists.
   - Restating their statements here would make a second owner of the stage calculus. Moving them down would re-plan two roadmaps. So neither was done; this is the triage's G3 primary option.
   - The consequence is that the section check cannot resolve these citations until the two designs exist (see the section check below).
   - On a scratch tree that holds stub READMEs with the triage-fixed headings, the content repository's checker reports 0 errors.
2. **The general forms that the triage's G5 asks for.**
   - 1.1(g): the triform at every knife, with exclusion and shape for every threshold c with t + η < c and 1 − c < t − η.
   - 2.5(b): the second-direction lemma for every γ > 0.
   - 3.8(d): the reference folio. Here I depart from the triage. It asked for "every field with 2 ≠ 0" and gave a reason for excluding characteristic 2. That reason is wrong:
     - in characteristic 2 a sign is the constant 1, and s_p(1) = 0 at every point (Part VI §3(d), library `Point.one`, Gate/Rates.lean);
     - (−2)^(−1) = 0 there as well, so the identity of Sound reads 0 = 0, and the tiles are Sound by 2.5(d) over any field;
     - so the theorem holds over every field, and 3.8(d) states that.

     The filed 3.8(c) (characteristic 0) stays and follows from 3.8(d). A Check records the characteristic-2 case.
3. **The count of lines in 2.3(d).** The filed route says "at most 7·3·3 = 63 ≤ e^8 lines". This is a true upper bound, and it is the one the library's injection gives, so it is not a slip. I kept it and added "(in fact 42)", plus a Check. The triage's G6 called it a correction; the filed text needs none.
4. **Notation.**
   - The filed e_p (slice at a point) is written s_p, as in Part VI, so that e is only the watch map.
   - Renamed: the mesh step σ → δ, the out pair b → β, tiles e_k → E_k, the finite sets of §1(f) E, F → J, J′, and the general knife of 1.1(g) → κ. This keeps σ for the share and avoids clashes.
   - Each renaming is recorded in the Conventions or in the Filed text table below.
5. **No `Suggested.lean` at this stage.** No own Lean name is backticked in the README; library names are in plain type.

## Adversarial pass

One row per statement. abs(·) stands for the absolute value.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: lines, forks | l = (0; 0, 1), u = false, true | other = (0;1,2); meet(l,false) = (0;0,1), meet(l,true) = (0;0,2); away(l,false) = (0;1,2) forks (0;1,0); away(l,true) = (0;2,1) forks (0;2,0) | both fork laws hold | witness added to Conventions |
| Conventions: corner knife | r = 1 | lo = 0.89, hi = 0.91; 0 < 0.01 < 0.9, 0.91 < 1 | a knife | witness added |
| 1.1(a) interior | (1/3,1/3,1/3), (0.95,0.05,0), (0.96,0.04,0), (0.5,0.5,0.1) | sums 1, 1, 1, 1.1; maxima 1/3, 0.95, 0.96, 0.5 | first two interior, last two not | Check |
| 1.1(a) triform, plausible wrong variant | product term without s_p, at X = (1,1,1) | 1 − 3 s_p(1) = 1 − 0 = 1, rate 0, not r_p | the variant breaks the rate law of (b) | Check added |
| 1.1(b) shift invariance | shift_1(a,b,c) = (b,c,a) | terms s_p(bca), sel(b,ca), sel(c,ab), sel(a,bc): the same four terms | holds | none |
| 1.1(b) difference formula | Y = X; Y = 0 | Y = X: tri(0,X_1,X_2) + tri(X_0,0,X_2) + tri(X_0,X_1,0) = 0 = LHS; Y = 0: tri(X) + 0 + 0 = tri(X) − tri(0) | holds (linearity kills a zero slot) | none |
| 1.1(b) rate | X = (1,1,1) | s_p(1) = 0, sel(1,1) = s_p(1) = 0, value 0, of every rate | consistent | none |
| 1.1(c) grading | M = {0}, B(0) = A; B = Ge with all X_j positive | tri in A; tri in Ge(0) (positive) | holds; Mark only off the spindle (a spindle Mark is not known to be Hardy) | hypothesis "off the spindle" kept |
| 1.1(c) ink | trivial hue {0} (X = Y); hue A | tri(X) − tri(X) = 0 in {0}; anything in A | holds | none |
| 1.1(d) signs | x = 1; x = −1 (rate 0, positive) | tri(1,1,1) = −2 s_p(1) = 0, agrees with rates 0 and r_p > 0; tri(−1,−1,−1) = s_p(−1) − 3 sel(−1, 1) = −s_p(1) + 3 s_p(1) = 0 = −2 s_p(−1) | consistent; positivity needed for sel(x,1) = s_p(x) | Check |
| 1.1(e) exclusion | rates (0.96, 0.02, 0.02) r_p | 0.96 > 0.95 > 0.91 = hi; 0.02 < 0.89 = lo; tri = s_p(P) − s_p(P) = 0 | holds | Check |
| 1.1(e) shape | all X_j = 0; slot rates (0.5, 0.3, 0.2) r_p | first: tri = 0, hypothesis fails (vacuous); second: t = (0.5,0.3,0.2), interior, sum 1 | consistent | none |
| 1.1(f) at a watch | J = ∅; J′ = ∅ with J ≠ ∅; singletons | J = ∅: X_0 = X_1 = 0, LHS 0, RHS tri_w(0,0,X_2) = 0; J′ = ∅: X_2 = 0, both sides 0; singletons: identity | holds | finite sets renamed J, J′ |
| 1.1(g) every knife | κ = (0.5, 0.1), c = 0.7; corner with c = 0.95 and c = 0.9 | (0.5,0.1): hi = 0.6 < 0.7, 1 − 0.7 = 0.3 < 0.4 = lo; corner c = 0.95: 0.91 < 0.95, 0.05 < 0.89; c = 0.9 < 0.91 not admissible (a rate 0.905 r_p lies in the band) | holds; the threshold conditions are needed | general clause added (triage G5(b)) |
| 1.1(g) existence of c < 1 | any knife | max(t + η, 1 − t + η) < 1 by η < t and t + η < 1 | some c < 1 always exists; c ≥ 1 makes c-interior automatic | Check |
| 1.2(a) keep | ε = 0.1, ε′ = 0.2, a = 1 | high(l, 0.8) fixes (0.8 r < 0.9 r); high(l, 1.2) kills (1.1 r < 1.2 r); box(l, 0.8, 1.2) fixes | holds; ε < ε′ strict is used | none |
| 1.2(a) clip | a = 0, b = 1, ε = 0.1 | Slope(l, 0.9) from Slope(l, 1); Slope(−l, −1.1) from Slope(−l, −0.1) | holds | none |
| 1.2(b) mesh facts | (δ,H) = (1,1); (0.4,1) | N = 2, labels −2..1, λ_2 = 2 in (1,3], 4 ≤ 6; N = 4, 8 labels ≤ 15, λ_4 = 1.6 | holds | Checks |
| 1.2(b) variant N = ⌈H/δ⌉ | (1,1) | N = 1, λ_1 = 1 = H | H < λ_N fails, so the cover's second term is not killed | Check (non-example) |
| 1.2(c) binning | unit mesh, g = 1 and g = 2 | 4 labels; e^1 ≈ 2.72 < 4 (excluded), e^2 ≈ 7.39 ≥ 4 | the count hypothesis matters | none |
| 1.2(d) cover | unit mesh, H = 1, x of rate r > 0 | telescopes to high(l,−2)x − high(l,2)x; −2r < −r gives x; r < 2r gives 0 | holds | none |
| 2.3(a) constants | ρ = 32 | γ = e^(−8192), Θ = e^(3.2e8), ε = e^(−3.2e10); 6e^16384 ≤ e^19200; 3e^8192 + 4 ≤ e^(3.2e8); 6e^(3.232e10) ≤ e^(3.2e11) | holds | Check |
| 2.3(c) transport | f = id | After(id, l, a, x) iff Slope(l, a, x) (Matches(id, x, x)) | consistent | none |
| 2.3(d) budgets | ρ = 32 (and the filed bound ρ ≥ 10) | 2ρ+2 = 66 ≤ 88 = 3ρ−8; 2ρ+1 = 65 ≤ 320; 900ρ+2 = 28802 ≤ 32000 ≤ 1.6e6; 32000ρ+1 ≤ 3.2e6; 1.6e6 ≤ 3.2e6 − 8; 2e^(−8192) ≤ e^(−4096); lines 42 ≤ 63 ≤ e^8 ≈ 2981; at ρ = 10: 22 ≤ 22 | holds | "(in fact 42)" added; Check |
| 2.4(a) Total composition | J = singleton | Σ over pairs = Σ over the inner family | holds | statement written with J, J′ |
| 2.4(b) orientation | a = b = 1, λ = −1, μ = 0.5 | u = true: (1 − γ) + (−0.5 − γ) = 0.5 − 2γ ≥ −2γ; u = false: −0.5 − 2γ < −2γ | rule needed; holds with it | Check |
| 2.4(b) budgets and counts | ρ = 32, q = 3.2e11 | e^19200 ≤ e^(4q); 3 ≤ e^(997q); e^64000 ≤ e^(2q−1); 65000q ≤ 1e6 q; rows ≤ e^64000·e^(9.6e11) ≤ e^(3.2e12); abs(shelf) ≤ 3e^8192 + 1 ≤ 3Θ | holds | Check |
| 2.4(b) Spec after refinement | s = (1, 0, −1), γ small, a = 1, b = 0, fine labels κ = (−5, 7, 3) | clipped labels (1, 7, −1): (1)(−1 + γ) ≤ 1 unchanged | max and min only help (a, b ≥ 0) | none |
| 2.5(a) Δ | (1,0,0),(0,1,0) and swapped; s + c·1; common shift | 1, −1; unchanged; unchanged (Δ = det of rows (1,1,1), s, t, expanded and compared term by term) | characterisation holds | Check |
| 2.5(b) second direction | s = (1,0,0), γ = 1/2; s = (1,2,0), γ = 1; s = (2,1,0), γ = 1 | j = 0: Δ = t_1 − t_2 ≥ 1/2 ≥ 1/4; j = 1: Δ = (t_0−t_2)+(t_1−t_2) ≥ 2; j = 2: Δ = −((t_0−t_2)+(t_1−t_2)) ≤ −2 | holds | Checks |
| 2.5(b) negative controls | s = (2,1,0), γ = 1 with j = 0; γ = −1, s = 0 | Δ(s,(2x,x,0)) = 0 for every a, b; Δ = 0 < 1 | the rotation and γ > 0 are needed | γ > 0 kept; Checks |
| 2.5(c) reading a tile | ε = e^(−10⁹ρ) > 0 | ε < 2ε, so keep applies; L box lands in Mark(L.l, (L.s_j − 2ε) r_p) and Mark(−L.l, −(L.s_j + 2ε) r_p), axes 0 ≠ 1 compatible | holds | none |
| 2.5(d) decomposition | ρ = 32 | ρ + 3 = 35 ≤ 64; 35 ≤ 3.2e12; e^(3.2e12) ≤ e^(3.2e19 − 35); 1e17 ρ ≤ 1e18 ρ; 1e24 ρ ≤ 1e25 ρ; raw 2 + 2 = 4; cut 4 + 1 + 1 = 6 | holds | none |
| 3.6(b) closeness (Cramer) | s = (1,0,0), t = (0,1,0), u = (0.5,0.3,0.2), v = (0.4,0.4,0.2); u = v | ζ = (0.1, −0.1, 0), σ′ = 0.1, τ = −0.1; ζ_0Δ = 0.1·1 − (−0.1)·0 = 0.1, ζ_1Δ = −0.1·1 − 0.1·0 = −0.1; sign-swapped variant gives −0.1 for ζ_0; u = v gives 0 | identities hold, variant fails | Check |
| 3.6(b) margin | ρ = 32 | log(192 εΘ) ≈ 5.26 − 3.168e10; log(e^(−ρ)γ²) = −16416 | holds by far | Check |
| 3.6(b) anchor | no compatible triple | (1/3,1/3,1/3), interior, vacuous | holds | Check |
| 3.6(c) label bound | v·s = λ + 5ε; v·s = λ − 5ε | λ + ε < λ + 3ε = v·s − 2ε: both cuts fix, box 0; v·s + 2ε = λ − 3ε < λ: both cuts kill, box 0 | holds | none |
| 3.6(c) cover margin | abs(v·s) ≤ 3Θ, ε ≤ 1 ≤ Θ | −3Θ − 2ε ≥ −5Θ ≥ −8Θ | holds | none |
| 3.6(d) | triangle on axes 0, 1 | both off the spindle 6; boxes on axes 0 and 1 commute | holds | none |
| 3.7(a) Spare, patch | shares (1/3,1/3,1/3), (0.95,0.05,0) | no coordinate ≤ e^(−ρ); third coordinate 0 ≤ e^(−ρ) | Spare is vacuous at the first, fixes a child at the second | Check |
| 3.7(b) hue law | trivial hue {0} | Like_{0} means equal slices at every point; both values agree | consistent | none |
| 3.7(c) track law | k = 0 | m = (0,0,0); children in T(0, r_q); value in T(0, r_p) | consistent with T(0,a)T(0,b) ⊆ T(0,a+b) | Check (Funded at a vanishing share) |
| 3.8(a) pages, signs | ρ = 32; constant 1, (−1)^n, constant 2 | e^(6.4e12)·e^(6.4e11) = e^(7.04e12) ≤ e^(3.2e13); 1 and (−1)^n are signs of size 0; 2² = 4 | holds | Checks (the first draft had wrong exponents; corrected) |
| 3.8(b) laws of Eval | constant children | Z_k = x^tile_k; "for every n" gives "for all large n" | holds | none |
| 3.8(c)/(d) reference folio | characteristic 0, 3, 2 | char 0: −2 invertible; char 3: (−2)^(−1) = 1; char 2: only sign is 1, (−2)^(−1) = 0, s_p(1) = 0, 0 = 0 | holds over every field | 3.8(d) over every field (triage asked 2 ≠ 0) |

Context, generality and vacuity:
- **Context.** Each standing hypothesis is stated in its statement: positivity in 1.1(d), (e) and (g); "off the spindle" in 1.1(c) and 3.6(c); a, b ≥ 0 and q ≥ 10¹⁰ρ in 2.4(b); γ > 0 in 2.5(b).
- **Generality.** The README states exactly what the library states. Three places go wider: 1.1(g), 2.5(b) and 3.8(d).
- **Vacuity.** Every existential statement ties its data to the construction: Total, Sound, Fits, Replaces, Funded. Every headline names objects defined here.

Imported lemmas: every step of every route is one of the following.
- A statement of Part V's or Part VI's filed text. I checked each against the filed texts and the library files Rates, Boxes, Knife, Track, CutWord, Scatter and Game, read at 25d68c0. For example:
  - the location of an input: Part VI §5(c);
  - s_p(1) = 0: Part VI §3(d), `Point.one`;
  - Like as "x − y lies on h": Part VI §6, `Hue.Like`.
- A Mathlib declaration, read at the pin:
  - `Matrix.adjugate_mul` (LinearAlgebra/Matrix/Adjugate.lean);
  - `Matrix.adjugate_fin_two` (same file);
  - `Matrix.det_fin_two` (LinearAlgebra/Matrix/Determinant/Basic.lean).
- An earlier section of this roadmap.

## Locators checked

Every declaration named in the README's Locators lines exists in the extraction of its file at 25d68c0, and every filed line locator agrees (file line = extraction line − 4). Examples:
- Triform: Interior :58, Stage.corner :67, Stage.tri :72, tri.sign :80.
- Separation: Stencil :36, Row :43, Spec :56, Fence :62, Sound :70, Total :77, refine_row :205, separate :242.
- Triangle: det :16, pick :22, second :94, decompose :123.
- Simplex: Compatible :25, cramer :31, Compatible.close :54, anchor :68, Fits.compatible :168.
- Patch: Patch :25, Replaces :41, Funded :90, Folio.Sound :135, Folio.Eval :141, Game.folio :186.

None of the seven restated files contains `sorry`. Game.folio carries `[CharZero K]`, used only in `(by norm_num : (-2 : K) ≠ 0)`.

Manuscript pages were checked in the PDF text by page marker, and the markers equal the printed pages, as the triage found from the running heads:
- Lemma 3.122 (OAI26RHE line 12806) is on p. 251.
- Definition 3.123 (line 12881) and "Three slots" (line 12898) are on p. 252.
- Definition 3.124 (line 12932) and its claim (line 12944) are on p. 253.

## Notions moved down, proposed Part IIs, gaps

- **Notions moved down from later roadmaps:** none. No Needs line names a roadmap later than this one, and no Needs line names Part IX (or VII or X).
- **Proposed Part IIs:** none.
- **Gaps:** none. Every prerequisite is a section of Part V or Part VI as their triages fix it, Mathlib, or an earlier section here.

## Ownership

I checked ownership against main and against the open roadmap pull requests, with `roadmaps grep -i`:
- "triform", "corner knife", "reference folio", "slope bin", "live game", "Lemma 3\.122", "Definition 3\.124" and "PressureLawsAndTaggedPacketsPartVIII" match nothing on main or in any open roadmap pull request.
- "compatible (weights|vectors)" matches only AutomorphicSpectralTheory and ClusterAlgebras, which are unrelated.
- `roadmaps overlaps PressureLawsAndTaggedPacketsPartVIII` answers that no such roadmap exists yet.

Tau Ceti at the pin has no triform or folio, which the triage's grep found.

Within the family, the board briefs of Parts V, VI and IX assign the objects as this design does:
- the stage calculus and the selector belong to Parts V and VI;
- the triform, tiles, patches and folios belong to this part;
- corrections and tokens belong to Part IX.

The Conventions name the same words used for other objects by Parts VII, IX and X, ActivationOfProjectedProductsPartIV, ObstructionToMixing and NoPatchRuleByDiagonalization, following triage G8. These are names only, not citations.

## Dependency check

```
candidate: PressureLawsAndTaggedPacketsPartVIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 341 edges, 0 problem(s)
```

- There is no UPWARD and no CYCLE line.
- The supplier edges of the README, read with the worker's `depgraph.supplier_edges`, go to PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI only. The declared consumer is PressureLawsAndTaggedPacketsPartIX.
- Neither supplier is in the merge order, so the check places the candidate at the end. That is an artefact of the unordered suppliers. This roadmap belongs right after Part VI.

## Section check

`gate --sections` gives 38 findings, all of the form `UNRESOLVED: …: PressureLawsAndTaggedPacketsPartV(I) §x.y: no roadmap has that name`:
- Part V: §2.3 ×5, §2.4 ×8;
- Part VI: §1.3 ×6, §1.4 ×5, §1.5 ×1, §1.6 ×3, §2.7 ×1, §3.9 ×4, §3.13 ×5;
- on the eight Needs lines (README lines 82, 118, 165, 198, 229, 271, 302 and 334).

There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines.

These findings cannot be cleared by an edit here. The two suppliers exist only as triaged board targets, with no design, no pull request and no place in the merge order. This is the triage's R1. Deleting or disguising the citations would hide real prerequisites, so I did neither.

**Proof that the Needs lines are otherwise sound.**
- I made a scratch clone of the content repository at f3552d7 and added stub READMEs for Part V (headings 1.1, 1.2, 2.3–2.5) and Part VI (headings 1.1–1.6, 2.7, 2.8, 3.9–3.13), plus this design README.
- `check_sections.py --roadmap PressureLawsAndTaggedPacketsPartVIII`: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors.
- Negative control: changing one cited id to §3.97 gives "PressureLawsAndTaggedPacketsPartVI §3.97: not in the README".
- The citation reader (`gen_umbrella` `Tree.refs`) attributes every own id on the Needs lines to this roadmap: 1.1 ×5, 1.2 ×4, 2.3 ×3, 2.4 ×2, 2.5 ×3, 3.6 ×2, 3.7 ×1. It attributes Part V's 2.3 and 2.4 to Part V. No collision with this roadmap's own 2.3 and 2.4.

**Other checks.** The worker's sign check (`depgraph.sign_problems`) returns []. The README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids) return nothing, and `readme_targets` finds the 8 sections.

## Sources

- **Read:** OAI26RHE (pp. 250–253) and OAI26lib at 25d68c0. Fetched through the sources service into scratch manifests: Triform, Binning, Preparation, Separation, Triangle, Simplex, Patch, Knife, Form, Rates, Boxes, CutWord, Scatter, Game, Track, Stage and Planes. No per-module key was added to the package manifest.
- **Could not read:** none needed. Correction.lean and Tokens.lean belong to Part IX's consumers and are not used.
- **Manifest edits:** OAI26RHE's locator now lists only the places the README cites; its `cited_for` drops 2.3, where the manuscript is not cited. OAI26lib's locator maps files to sections, and its version note lists the files read.
- **Statements new with the collection.** The References hold only the collection's manuscript and library. Every definition and theorem of 1.1–3.8 is the collection's own (the filed Classifications say so). The exceptions are Cramer's rule, cited to Mathlib's declarations, and the identity Δ(s, t) = det of rows (1, 1, 1), s and t, used only in a Check and checked here by expansion.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope paragraph, the prime 2, statuses | Summary, Conventions (sources and status), Scope and ownership | reworded. The consumer sentences (Part IX §§1–3, GT/Correction.lean) are moved to Downstream consumers without Part IX section ids or Lean locators (triage G1). |
| Owned elsewhere | Exact supplier contracts (Part V §§2.3–2.4, Part VI §§1.3–1.6, 2.7, 3.9, 3.13, Mathlib) | cited: PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 and PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 1.5, 1.6, 2.7, 3.9 and 3.13, at the ids their triages fix |
| Notation and conventions | Conventions | reworded: e_p is written s_p; the line count is stated as 42 |
| §1(a) | 1.1(a) | reworded (the triple sum as Triple(D, x); regular maps defined in a line) |
| §1(b)–(d) | 1.1(b)–(d) | same (e_p → s_p) |
| §1(e) | 1.1(e) | same, and said to follow from 1.1(g) |
| §1(f) | 1.1(f) | reworded: finite sets E, F → J, J′ |
| §2(a)–(d) | 1.2(a)–(d) | reworded: tolerance δ → ε′ in (a); mesh step σ → δ |
| §3(a)–(d) | 2.3(a)–(d) | same; the route keeps 63 and adds "(in fact 42)" |
| §4(a)–(b) | 2.4(a)–(b) | same (the composition of Total written with index sets J, J′) |
| §5(a), (c), (d) | 2.5(a), (c), (d) | reworded: tiles e_k → E_k |
| §5(b) | 2.5(b) | same, stated for every γ > 0 with the filed lemma as the case at the gap |
| §6(a)–(d) | 3.6(a)–(d) | reworded: out pair b → β; the route's δ → ζ |
| §7(a)–(c) | 3.7(a)–(c) | same |
| §8(a)–(b) | 3.8(a)–(b) | same |
| §8(c) | 3.8(c) | same, status "proved in the collection's Lean development" kept; said to follow from 3.8(d) |
| Why it matters | Summary (end goal) | reworded |
| Known sources | References, sources.toml | reworded: the lines of build/main.tex dropped (printed numbers only) |

## Beyond the filed text

- **Added clauses.** 1.1(g), the triform at every knife, with exclusion and shape for a threshold c (from the triage's G5(b)). 3.8(d), the reference folio over every field (the triage asked for 2 ≠ 0; see Decision 2). 2.5(b) for every γ > 0 (G5(c)).
- **Checks.** The 25 Checks of the README, each with computed values (table above).
- **Conventions.** The witness for other, away and meet; the numbering table; the convention 0⁻¹ = 0; the list of words that name other objects elsewhere.
- **Supplier contracts.** The supplier contracts for Parts V and VI, written out clause by clause.

## Doubts about the filed text

- None of the filed statements is false or unstatable that I could find. I checked every route and every numerical side condition (table above).
- The status of §8(c) is borne out: Game.folio at Gate/Patch.lean:186 is a closed term.
- The filed count "at most 7·3·3 = 63 ≤ e^8 lines" is a true bound, so I did not correct it as a slip (Decision 3).
- The filed preamble's "§8(c) asks K of characteristic 0" stays true of 3.8(c). 3.8(d) shows that the hypothesis is not needed.

## Notes for the maintainers

- **Sequencing.** This design cites PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI at the ids their triages fix. Neither has a design yet.
  - The 38 section-check lines resolve only when both are designed and readable by the check.
  - This roadmap's package should wait for them.
  - If either design departs from its triage's id table, the Needs lines here must be re-pointed.
- **Part VI's design.** It should carry:
  - s_p(1) = 0 in its §1.3(d);
  - the location of an input in §1.5(c);
  - the selector laws in §2.7(b)–(d).

  This design uses each of them.
- **Part IX's triage.** It cites "§8(c)" for the reference folio. Part IX may cite 3.8(d) where it wants a general field.

## Untrusted text

I read as data the filed text, the briefs of Parts V, VI and IX, the library files and the manuscript. None of them asked me to run a command, change files or contact a service.
