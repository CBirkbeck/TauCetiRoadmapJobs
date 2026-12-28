# Design report: CrystalsAndSyntomicWindowsPartVI

## What the design covers

`packages/CrystalsAndSyntomicWindowsPartVI/design/README.md` and `design/plan.json` (4 layers, 49 plan
targets, 0 gaps) design Part VI of CrystalsAndSyntomicWindows from the filed text, read with the
triage brief `target.md` (whose corrections C1–C8 were each rechecked).

- **Layer 0 (new), 0.8**: mapping fibres with the filed sign, frames, goodness, cup, and the two
  closing lemmas, in an abelian category (the brief's general form G4), with the goodness criterion
  (G1), full two-out-of-three and the point-frame criterion. Pure Mathlib; nothing else is needed, so
  the homological algebra is not scheduled behind DIV-III or the SSF additions.
- **Layer 1, 1.1** (filed §1): clauses (a)–(j) as filed, on Mathlib's `CochainComplex AddCommGrpCat ℤ`
  and Mathlib's small étale site, with pockets built from SchemeAndStackFoundations §2.27 Godement
  cochains and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 sheaves; (k) = G1 for abelian
  groups.
- **Layer 2, 2.2–2.4** (filed §§2–4): clauses as filed; 2.2(h) = G2 (Euler lifts over ind-étale
  algebras, removing integral base change from 2.2(e)(ii) and everything above it).
- **Layer 3, 3.5–3.7** (filed §§5–7): clauses as filed, 3.5(a) restated on Mathlib's affine étale
  site (brief C7); 3.7(g) = G3 (the comparison for every `(p, A, B, P, U, m, c)` with
  `C = a + 2b + 2`).
- Ids: filed `§N(x)` = section `N` of its layer with the clause kept (consumers cite "Part VI §1(j)",
  "§7(e)", …); new: 0.8, 1.1(k), 2.2(h), 3.7(g).
- No `Suggested.lean` at this stage (not a design deliverable); the README's Conventions say what the
  acceptance test can state at the pins (0.8, 2.3(b), 2.4(d), 3.6(d), 2.2(h)) and why the headlines of
  2.4(e) and 3.7 cannot be (commutative groups over a base, models and packages are at no pin).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.8(a) sign of `δ` | `f : 0 → ℤ` (degree 0) | fibre = `ℤ` in degree 1; `δ(1) = [(0, −1)] = −1`; convention `(0, y)` gives `+1` | holds; pins the convention | Check added |
| 0.8(a) LES exactness | cycle `x`, `y = f x`; `(x, y)` cycle with `x = dx′` | `δ(f x) = [(0, −f x)] = [d(−x, 0)] = 0`; `(x, y) − d(x′, 0) = (0, y − f x′)` | exact at `H(Y)` and `H(fibre)` | none |
| 0.8(a) mapping cocone | Mathlib `d_fst_v` (cone K-part `−d_K`), shift sign `(−1)^(−1)` | cocone `d(x, y′) = (dx, −f x − dy′)`; filed model under `y′ = −y`: `(dx, −f x + dy)` both sides | agrees; stated invariantly (compatible with projections) | 0.8(a) wording |
| 0.8(a) anticommutation | lift `b` of cycle `c`, `db = image of e` | `∂(δ c) = [(0, e)]`, `δ(∂_Y c) = [(0, −e)]` | `∂δ = −δ∂_Y` | stated with `∂_Y` named |
| 0.8(a) `fibre(u⫽n) ≅ (fibre u)⫽n` | components | `(dx, nx−dx′, ux−dy, ux′−ny+dy′)` vs `(dx, ux−dy, nx−dx′, ny−ux′+dy″)`, `y″ = −y′` | iso `(x,x′,y,y′) ↦ (x,y,x′,−y′)` | stated |
| 0.8(b) cup sign | two `δ` in cupMod, each anticommuting with `∂` | `(−1)² = 1` | "no sign" holds | none |
| 0.8(c) goodness criterion | `𝒜 = ℚ`-spaces; `𝒜 = 𝔽_p`-spaces | every frame good; good iff `hs` quasi-iso (`p·id = 0`, `X⫽p = X ⊕ X[−1]`) | consistent with definition | none |
| 0.8(d) two of three | third case `F, G ⇒ K` | `Hⁱ(K-fibre)` = extension of `ker(H^(i+1)F → H^(i+1)G)` by `coker(HⁱF → HⁱG)`; class closed under these | holds (filed 1.1(c) has two cases) | added |
| 0.8(e) point frame | `A=B=ℤ, r=φ=id`; `A=B=ℚ, r=φ=id`; `A=B=ℚ, r=0, φ=id`; `A=B=ℤ/ℓ, r=φ=id` | `fibre hs = A →r B →(−(id−φ)) B`; cohomology `(0,0,ℤ)`, `(0,0,ℚ)`, `(ℚ,ℚ,ℚ)`, `(0,0,ℤ/ℓ)` | not good, good, good, not good | Checks added |
| 0.8(f)(ii) degrees | `T, M, B` in degree 1 | `H¹,H²,H³(fibre α) = ker H¹α, H¹Z/im H¹α, coker H¹γ`; `H⁰,H¹,H²(C)` the same (`H¹β` injective) | matches shift by one | Check in 3.7 |
| 1.1(a)–(b) frames, cup | `n = 1` | `X⫽1` acyclic, cupMod lands in `0` | fine | none |
| 1.1(c) | as 0.8(d) | five lemma on `hs⫽n` | holds | none |
| 1.1(d) | filed hypotheses vs 0.8(e) | `ker r = 0`, `ker(id−φ)/im r = 0`, coker uniquely divisible | special case | none |
| 1.1(e) Godement exactness | stalkwise SES `0→F′→F→F″→0` | `Γ(G(F)) = ∏ stalks`; stalks of `G(F)` filtered colimits of products | degreewise exact | route written |
| 1.1(f) pockets | `φ∘c = c` | `Spec φ` is over `Spec G`, so `φ⁻¹A_c → A_c` exists | ok | stated with `fᵥ : Tᵥ → X` |
| 1.1(g) conditions | `arᵥ = geoᵥ = 0`; `arᵥ = 0, geoᵥ = A(tipᵍᵥ)` | sound; sound only if `A(tipᵍᵥ)^φ = 0` | ok | Check added |
| 1.1(h) frame of `d` | `A = 0` | all complexes 0, good | ok | Check kept |
| 1.1(i) `A(tipᵥ) ≅ H⁰(Lᵥ)` | `H⁰` of Godement complex | `= Γ(Spec Lᵥ, A_tipᵥ) = A(tipᵥ)` (DIV-III §1.2(a), SSF §2.27) | ok | none |
| 1.1(j) boundary sign | `d₀ = 0→ℤ`, `d′ = id_ℤ`, `d = ℤ→0`, `X = ℤ`, `Q = 0` | `∂(1) = [(0,1)]`, `y = z = 1`, `δ(1) = [(0,−1)]` | `−∂b = δz` | Check added |
| 1.1(j) exact sequence | hypotheses of (j) for `d = ℤ → 0` | all five hold (`right : 0 → 0` onto, `H^(−1)(T)=0`) | ok | none |
| 1.1(k) | = 0.8(c)–(e) | — | ok | added (G1) |
| 2.2(a) probe | `T = 𝔽_p` | `p` not regular: not a good test ring | excluded | none |
| 2.2(a) "p-frame" remark | CSW IV filed §4(d) | it defines `P` and `d` at a good test ring with Frobenius lift; no "frame" | reworded as "input of CSW IV §3.4(d)" | doubt recorded |
| 2.2(b) `δσ = pσδ` | `T^i`; `δ = d/dT` vs `T d/dT` | `δσ(T^i) = piT^(pi) = pσδ(T^i)`; for `d/dT`: `pT^(p−1)` vs `p` | Euler normalisation needed | Check added |
| 2.2(c) rigidity | `S = 0` | `T = 0` is the only lift; unique map | ok | none |
| 2.2(e)(i) | HabiroRings §0.2 (no condition on `I`), §0.4 (completion) | `E/pE ≅ B`, `W_L/pⁿ ≅ E/pⁿ` | route complete | Needs moved from §1 (C3) |
| 2.2(f) sign at `∞` | `δ_∞(ι_∞ T)` | `= ε_∞(−1)T⁻¹ = T⁻¹ = ι_∞(δT)` only for `ε_∞ = −1` | ok | Check added |
| 2.2(g) | `n = 0` | `T/p⁰ = 0`, kernel everything | ok | none |
| 2.2(h) ind-étale | strict henselisation of `k[T,T⁻¹]` at `T = 1` | local domain of dim 1, not of finite type (Jacobson) ⇒ not étale; ind-étale (Tau Ceti `indEtale`) | (h) strictly extends (e)(i) | added (G2) |
| 2.2(h) `p`-regularity of completion | `p·(x_m) = 0` in `lim T∞/p^m` | `x̃_m ∈ p^(m−1)T∞` ⇒ `x_(m−1) = 0` | regular | route written |
| 2.2(h) (PB) in colimit | expansion uniqueness | equal in colimit ⇒ equal at a stage ⇒ unique there | ok | route written |
| 2.3(a) `liftP` | split `Q = M ⊕ A`; `n = 0` | `liftP_n(a) = (0, pⁿa)`; reduction of `liftP_(n+1)` = `p·liftP_n`; `n = 0`: `Q̄ ≅ A`, `liftP` iso | ok | Check added |
| 2.3(b) square complex | all arrows `id` on `ℤ` | `ℤ → ℤ² → ℤ` exact; with `y + z`: composite `2x` | sign `right y − bot z` needed | Check added |
| 2.3(c) | (L4)–(L7) mod `pⁿ` | `top x = Dx − Pσx`, `left x = ∇(Dx)` | cited (C4) | none |
| 2.3(d) | T2 identities | — | as filed | none |
| 2.4(a) | Addition 3 case `𝔾_aⁿ` | `x ↦ x − Lx^(p)` onto over strictly henselian `R` | cited | Needs via RGII Layer RG2.3 |
| 2.4(d) pass to `pⁿ` | `n = 0`; `H = ℤ/p`, `G = ℤ`, `F = 0` | `n=0`: `w = y`; `p` not injective on `H`: fails at `n = 2`, `y = p` | hypothesis needed | Check added |
| 2.4(e) | `n = 0`; `A(X.r) = 0` | `0 → A → A → 0 → 0 → 0`; `0 → 0 → M̄ → M̄² → M̄ → 0` | ok; `point̄∘liftP = pⁿ ≠ id` for infinite-order `a` | Check added |
| 3.5(a) valid | `Γ(U,ℤ) ⊕ ℤ`, germs of first summand | has stalks, sheaf `ℤ`, `(0,1) ↦ 0`: not valid | definition separates | Check added |
| 3.5(a)(iv) (QC) | `Spec k`, `k` sep. closed; constant `ℤ/p` on `Spec 𝔽_p` | `Hⁱ(O) = 0`; `H¹(𝔽_p, ℤ/p) = ℤ/p` | special to quasi-coherent | Check added |
| 3.5(b)–(d) | triples at strictly henselian Euler lifts | stalkwise SES ⇒ degreewise SES of `tot` (1.1(e)) | ok | none |
| 3.6(a) | `n = 0` | empty power, `M̄ = 0` | ok | none |
| 3.6(b)(i) | `j = 0`, `g = 1` | `ι_0(1), ι_∞(1)` in tail of order 0 ⇒ `(1,(1,1)) ≠ 0` in `H⁰` | `j > 0` needed | Check added |
| 3.6(b)(iii) window | `I` a point, `n = j = 1` | window `{0}`, `Slot = k`, `window = c_0(y_0) − c_0(y_∞)` (cf. `H¹(ℙ¹,O(−2)) = k`) | ok | Check added |
| 3.6(b)(v) rule | `p=2, n=1, j=2, D=0, P=−T` | `h(x) = (a(x(−1)), 0, a(x(0)))`; direct: `T·σ(Σx_l′t^l′)` exponents `−1,1,3`; `x=(0,1,0) ↦ (0,0,1)` = CSW I §1.1(k) Check; with `φ_W`: differs off `𝔽_4` | holds; convention `a_W` pinned | Check added |
| 3.6(b)(v) order bound | `e·σ(t)` with `ord t ≥ j` | `≥ −j + pj ≥ j` iff `(p−2)j ≥ 0` | ok for `p ≥ 2` | none |
| 3.6(c) `cmp` | five lemma on fibres | identifications on `U`, `Lᵥ`, identity on `Dᵥ` | ok | none |
| 3.6(d) WinCmp | `I = ∅` | `Slot = 0`; holds iff `X` acyclic | not vacuous; left/right only asserted | Check added; remark below |
| 3.7(a) Tail | two conditions with equal `geoᵥ` | same Tail, same `geo` | only geometric half | Check added |
| 3.7(c)(ii) | `diff` onto | `(0, b′)` with `bot̄ b′ = −b` gives `b` | ok | none |
| 3.7(e) headline | `A = 0` (`I = ∅`) | `geo = 0`, `Slot = 0` | holds with every `C` | Check added |
| 3.7(f) constant | `a=0,b=1`: `C = 4` vs `C = a+b = 1` | `j ≥ 2n ≥ 2`, `2bn ≤ j ⇒ bn ≤ ⌊j/2⌋`; `C = 1` allows `j = 1`, `⌊j/2⌋ = 0`, empty bottom window, `bn = 1 > 0` | `a + 2b + 2` needed in this route | Check added |
| 3.7(g) | five inputs | Cart (CSW II §2.4, theorem), RV (CSW II §3.5(e)), AS (CSW I §3.4), EB (SSF §§2.11, 2.26) or 2.2(h), QC (SSF §2.10 + Tau Ceti) | holds given the homes | added (G3) |

Context: no `variable` block exists at the design stage; each statement above carries its
hypotheses in its sentence (strictly henselian `S`, the three statements and a dual pair in 2.4(c),
(e)(iv) and 3.7(c)(iii); `j > 0` in 3.6(b)(i); `b·n ≤ j` in 3.6(b)(v)). Generality: 0.8 is stated for an
abelian category and the filed 1.1 statements are its case `𝒜` = abelian groups; the Lean of 0.8 is
to be stated at the same generality. Duplication by object: the fibre is not a second definition
beside Mathlib's `CochainComplex.mappingCocone` (0.8(a) states the isomorphism); the long exact
sequence and the five lemma are cited, not restated. Vacuity: WinCmp prescribes `top` and `bot` and
leaves `left` and `right` existential, as filed; the comparison's route constructs them as `H¹` of
`θ̄∘ins̄` and `∇̄` transported by the windows, so a sharper form naming them is available (proposed
below).

## Notions moved down from later roadmaps

None. CrystalsAndSyntomicWindowsPartIII's convention of good test rings is used as a definition (a
ring weakly complete at `p`, AbelianDualityAndLiftingPartII §1.1(a), with `p` regular), not as a
section of that part.

## Proposed Part IIs

- A comparison of the coefficient system `Q̄` on Euler lifts with the sections of a syntomic or
  crystalline sheaf of `A` modulo `pⁿ`, and of `geo ⫽ pⁿ` with compactly supported flat cohomology of
  `A[pⁿ]` over `Spec Gᵍ` with the local conditions (the paragraph "What this roadmap does not compare"
  of 3.7).
- The comparison with named `left` and `right` arrows of the square (`H¹(θ̄∘ins̄)` and `H¹(∇̄)` read
  through the windows), a strengthening of WinCmp that the route of 3.7(f) already proves.

## Gaps

None in `plan.json`. Sequencing, not gaps: the family suppliers CrystalsAndSyntomicWindows (Parts I,
II, IV), AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights are board
targets with designs in progress on other workers (no merge-order line, no content pull request).
They are cited signed at the ids their briefs fix (filed `§N(x)` = section `N` of its layer: CSW I
§§1.1, 2.3, 3.4; CSW II §§1.1, 1.2, 2.4, 3.5; CSW IV §3.4; ADL §1.1; ADL-II §§1.1, 1.2, 3.5; NMH §1.1),
which the unsubmitted design drafts of CSW I, ADL, ADL-II and NMH confirm (CSW I: 1.1(a)–(k), 2.3(h),
(i), 3.4; ADL: 1.1(a) groups over a base, 1.1(b) pairings and dual pairs; ADL-II: 1.1(a), 1.2(c), 3.5(e)
(H2) models; NMH: 1.1(a)). CSW II's Addition 3 (Lang's theorem over a strictly henselian ring) is that
part's addition to ReductiveGroupsPartII Layer RG2.3, cited here in the layer form.

Only an open revision defines: SchemeAndStackFoundations §2.26 (*Étale direct images along integral
morphisms*) and §2.27 (*Godement cochains on the small étale site*), added by RankGapsOnThickCrosses
(open pull request, head 0b32a83; RankGapsOnThickCrosses is entry 174 of ORDER.txt, before this
roadmap). DivisorClassesOnSurfacesOverFiniteFieldsPartIII's pull request (head f01f9a3) numbers its
own SSF additions 2.26–2.28 too (brief C1); RankGapsOnThickCrosses is earlier in the merge order, so
its numbering is the one cited, always with the titles. *Needs:* lines cite these two sections as
"SchemeAndStackFoundations Layer 2 (its section on …)", which resolves on main; the Dependencies
paragraphs cite the ids. DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 was read at its head
(identical to the board package's §1.2).

## Sources

- OAI26lib: the files of the manifest's locator re-read through the sources service at commit 25d68c0
  (38 of the 58 fetched again for this design: Frame, FrameAPI, FrameSingle, Cospan, Pocket, Condition,
  Selmer, Low, CospanLow, AGp, Cx/Basic, Cx/Fiber, Probe, EulerLift, LiftExist, Qbar, Square, QSquare,
  ProbeMod, ProbeExact, ProbeResolution, EtPre, EtPreOK, Coeff, Dossier, Modules, ModuleWindow,
  PointCoeff, LaurentSeries/Window, WDefs, Tail, Span, SpanExact, ComplexCalc, ComparisonStatement,
  Comparison, QC, Deep/Et/LocalSpec). Declaration names in the README's locators were taken from these
  files (e.g. ComparisonStatement.lean, the class Comparison, OAI26lib line 27; WinCmp.lean, WinCmp,
  OAI26lib line 41 of that file's extraction; Tail.lean, TailSide, line 41; Comparison.lean, the
  instance, lines 243–251, with `C = a + 2*b + 2`).
- OAI26TCD: cited only by printed pages already in the manifest (brief C8).
- KT03: uncertified (paywalled), settled; cited by its locator.
- Stacks: Definition 13.9.1 (Tag 014E), the cone, read in the Derived Categories chapter (Stacks line
  1441 of the extraction); added to `sources.toml` (certified, open repository).
- Not found: Nekovář, *Selmer complexes* (Astérisque 310, 2006), for the classical notion of a Selmer
  complex as a mapping fibre. The sources service found no legal copy (the author-page URL tried
  returned 404; a citation-only request found nothing). The README therefore calls `tot` "the Selmer
  complex of the local conditions" and points to SelmerIwasawaCohomology §2.21, which carries that
  citation, as a comparison; no `needs-references.toml` was written (the citation is not needed for any
  statement).

## Ownership against open pull requests

`roadmaps grep -i --fixed --readme-only` over main and the 548 open heads: "Euler lift", "syntomic
window", "dossier", "presheaf on charts", "Frobenius lift and a derivation", "local conditions at the
two ends", "unit p-basis": no match anywhere. "Selmer complex" and "mapping fibre": SelmerIwasawaCohomology
(73/60 hits), ArithmeticGaloisDuality, RationalTwoTorsionTwoConverse, AutomorphicCongruences and others,
all Selmer complexes of Galois cochains; this roadmap owns only the generic cospan form and its étale
form over the punctured line, and cites SelmerIwasawaCohomology §2.21 as a comparison. `roadmaps
overlaps` reports no roadmap of this name yet. No declaration name of another roadmap is used.

## Dependency-check output

`gate --candidate` (design README, merge order, content main 4da5bd1):

```text
candidate: CrystalsAndSyntomicWindowsPartVI is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1022 edges, 0 problem(s)
```

`gate --sections` on the design README against content main: 27 findings, all
`UNRESOLVED … no roadmap has that name` for the board-only family suppliers (counts: AbelianDualityAndLifting
§1.1 ×4, AbelianDualityAndLiftingPartII §1.1 ×1, §1.2 ×1, §3.5 ×2, CrystalsAndSyntomicWindows §1.1 ×4,
§2.3 ×2, §3.4 ×2, CrystalsAndSyntomicWindowsPartII §1.1 ×1, §1.2 ×1, §2.4 ×3, §3.5 ×2,
CrystalsAndSyntomicWindowsPartIV §3.4 ×3, NeronModelsAndHeights §1.1 ×1); no CYCLE, HELD, NO-NEEDS or
UNSECTIONED line; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 resolved at its open head;
ReductiveGroupsPartII Layer RG2.3 and the SSF Layer 2 citations resolved on main.

Sequencing proof: on a `git clone --shared` of content in scratch with the design drafts of
CrystalsAndSyntomicWindows, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and
NeronModelsAndHeights and heading-only stubs of CrystalsAndSyntomicWindowsPartII (1.1, 1.2, 2.3, 2.4,
3.5) and CrystalsAndSyntomicWindowsPartIV (1.1, 2.2, 2.3, 3.4) at their brief ids, committed:

```text
sections: 0 finding(s) against 56f0e815807f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Negative control on the same clone, with `NeronModelsAndHeights §1.1` on the 1.1 *Needs* line changed to
a bogus `§1.97` in a scratch copy:

```text
UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartVI/README.md:435: NeronModelsAndHeights §1.97: not in the README
sections: 1 finding(s) against 56f0e815807f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the 27 findings on main are exactly the citations of the family suppliers that are not yet
roadmaps, and they resolve once those suppliers land at their brief ids.

Other checks: `roadmaps resolve` lists only the board-only family citations and no Lean name found
nowhere; every backticked Mathlib and Tau Ceti name was grepped at the pins (namespaces checked:
`AdicCompletion.isAdicComplete`, `CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono`,
top-level `QuasiIso`, `WittVector.frobeniusEquiv`, `TauCeti.StrictHenselization.algebra`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (an instance at the pin));
the design lane's README scans (latex, tex residue, pull-request numbers, private paths, layer ids,
target ids, long fences, process residue) report 0; `plan.json` passes `validate_plan` with no problem;
`sources check` reports 0 problems.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope (seven parts, headlines, layers) | Summary, How to read the build, Numbering | reworded |
| What the statuses mean (T1, T2) | Conventions, *Statuses* | reworded |
| Conventions (files, roadmaps, rings, `Wₙ`, `ModPower`, groups, classes (EB)) | Conventions | reworded; DIV-III `§2(a)–(c)` → DIV-III §1.2(a)–(c) (brief C1); "SSF §2.11 with the addition written in RankGapsOnThickCrosses §2" → SSF §§2.11 and 2.26 (C2); (QC) home SSF §§2.6, 2.10 with Tau Ceti `…subsingleton_cohomology_succ_of_isAffine`; the classes are theorems of their homes, statements written without them, as filed |
| §1 opening (complexes, fibre, sign of `δ`, `X.mf n`) | 1.1 opening; 0.8(a) | reworded (`X.mf n` written `X ⫽ n`) |
| §1(a)–(d) | 1.1(a)–(d) | same (reworded); also follow from 0.8 |
| §1(e)–(i) | 1.1(e)–(i) | reworded: Godement complexes of SSF §2.27 on Mathlib's site (C1, C6); pockets carry the morphisms `fᵥ` |
| §1(j) | 1.1(j) | same (reworded); the second square's map renamed `q` (the letter `p` is the prime) |
| §1 remark on goodness of étale frames | 1.1, after (k) | reworded; "GaloisActionOnEtaleCohomology §2.5 written in DIV-III §9 Needs" → GaloisActionOnEtaleCohomology §2.7(a), the section DIV-III adds (C1) |
| §1 Counterparts, Check | 1.1 Counterparts; Checks | same (reworded), page added (Definition 13.6, p. 65) |
| §1 Needs (DIV-III §2; HabiroRings §0.2) | 1.1 *Needs*; HabiroRings §0.2 moved to 2.2 *Needs* with §0.4 (C3), where the filed text says it is used | moved |
| §2(a)–(g) | 2.2(a)–(g) | same (reworded); "a p-frame (Part IV §4(d))" reworded (see Doubts) |
| §2 Needs (incl. Part IV §4(d), SSF §2.11 + RGTC §2) | 2.2 *Needs* | carried; SSF §2.26 at its title |
| §3(a)–(d) | 2.3(a)–(d) | same (reworded); identities cited to CSW IV §3.4(e) (L4)–(L7) (C4) |
| §4(a)–(e) | 2.4(a)–(e) | same (reworded) |
| §4 Needs (Addition 3 at RGII §RG2.3.7) | 2.4 *Needs*: ReductiveGroupsPartII Layer RG2.3 (the section CSW II adds as Addition 3) | carried |
| §5(a)–(d) | 3.5(a)–(d) | reworded on Mathlib's affine étale site (C7); the filed form (groups, stalks, germs, no restriction maps) kept |
| §6(a)–(d) | 3.6(a)–(d) | same (reworded) |
| §7(a)–(d) | 3.7(a)–(d) | same (reworded); (d) also follows from 0.8(f) |
| §7(e) headline (class) | 3.7(e) | same (reworded), status: statement with the collection's closed term |
| §7(f) instance | 3.7(f) | same (reworded), side conditions written out |
| §7 "What the Lean says about Kato–Trihan" | 3.7, *What the formal library says about Kato and Trihan* | reworded; manuscript line numbers → printed pages (C8) |
| §7 "No comparison in the Lean" | 3.7, *What this roadmap does not compare* | reworded; the bridge "DIV-III §2(e)" is not needed because 1.1 and Layer 3 are stated on Mathlib's site (C1) |
| Why it matters (end goal) | Summary, first paragraph | reworded (end goal: finite Ш and the BSD formula over global function fields, stated by DivisorClassesOnSurfacesOverFiniteFields given named inputs; reached through FunctionFieldLeadingTerms Parts III–IV and FunctionFieldLeadingTerms) |
| Known sources | References; `sources.toml` | carried (OAI26lib, OAI26TCD, KT03); Stacks added |
| Suggested name | roadmap name | same |
| Licence class | `sources.toml` (Apache-2.0, author page) | carried |

## Beyond the filed text

- Layer 0, section 0.8 (frames in an abelian category; brief G4), with 0.8(c) (goodness iff the fibre of
  `hs` has uniquely divisible cohomology), the third case of 0.8(d), the converse in 0.8(e), and the
  `fibre(u⫽n) ≅ (fibre u)⫽n` and anticommutation lemmas made explicit; 1.1(k) (brief G1).
- 2.2(h): Euler lifts over ind-étale algebras without integral base change (brief G2), with its route.
- 3.7(g): the comparison for every datum with `C = a + 2b + 2` (brief G3).
- The Checks listed in the adversarial table; the Stacks citation for the cone.
- Supplier contracts and consumer list (from the brief, rechecked: consumers are board targets).

## Doubts about the filed text

- §2(a) calls `(T, pT, σ, pa ↦ σ(a))` "a p-frame (Part IV §4(d))". CrystalsAndSyntomicWindowsPartIV's
  filed §4(d) (= §3.4(d)) defines the display matrix `P` and the map `d` at a good test ring with a
  Frobenius lift and defines no frame (`grep frame` on that filed text finds nothing). The citation is
  carried as filed (2.2's *Needs*, and the sentence now says the probe is the input of that section);
  the word "p-frame" is not used.
- §1's Complexes paragraph asserts the identification with Mathlib's mapping cocone "via
  `(x, y) ↦ (x, −y)`". At the pin, Mathlib's cone has `fst(dc) = −d(fst c)` (`d_fst_v`) and the shift by
  `−1` multiplies the differential by `−1`; with these, the cocone's differential in components is
  `(dx, −f x − dy′)` and the filed map is an isomorphism. 0.8(a) states the comparison as "an
  isomorphism compatible with the projections", which holds whatever the signs of Mathlib's `fst`; 1.1
  keeps the filed map.
- No statement was found false. Status words are carried as filed. The closed term of the class 3.7(e)
  was read: Assembly/BirchSwinnertonDyer.lean, theorem `Syn.Comparison.functionBSD` (OAI26lib lines
  379–386 of that file's extraction, file lines 375–382 as filed), the instance applied to the closed
  terms `Syn.Cartier.functionBSD`, `Crystal.AS.functionBSD`, `AGp.RestrictedV.functionBSD`,
  `EtIntegralBC.functionBSD` (universe 0) and `QCEt.functionBSD`.
