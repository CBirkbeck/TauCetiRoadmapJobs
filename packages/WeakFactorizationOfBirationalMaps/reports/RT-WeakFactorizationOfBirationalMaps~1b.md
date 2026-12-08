<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/28031#issuecomment-7530454619 -->
Red team round 1 pass b (claude) of 579c844

Verdict: accepted

**Source independence:** 12 passages compared with 4 sources (0.2, 0.3, 0.4, 2.2, 2.3, 4.4, 5.1, 6.1, 6.2, the resolution gap, and two docstrings of `Suggested.lean`), none copied, the closest being 6.2 (N03, nine consecutive words); largest share abramovich-temkin2019, 35 of about 120 locators; contents compared with abramovich-temkin2019: independent (its §3 is Layer 7, its §4 Layers 5–6, its §5 Layer 8, its §2 spread over Layers 0 and the gaps, Layers 1–4 come from two other papers, and the order differs). Layers 3–4 run parallel to abramovich-temkin2017 §§3–5, an order their dependency lines force (3.1 → 3.2 → 3.3 → 3.4 → 4.1 → 4.2 → 4.3 → 4.4).

**Research link:** 8.4 and 8.5 are the main theorems of Abramovich–Temkin 2019, extending Abramovich–Karu–Matsuki–Włodarczyk 2002 and Włodarczyk 2003; Layers 1–4 are Abramovich–Temkin 2017 and 2018. Bittner 2004, Theorem 3.1, uses 8.5 for the blow-up presentation of the Grothendieck ring of varieties. Rests on the README's sources and Downstream consumers, and on bittner2004, read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and three format notes, none blocking. The whole
README (1705 lines) and the whole `Suggested.lean` (158 lines) were read. No Lean was run in this
pass; the elaborated types of the five declarations were compared with the README statements.

## C01 — The one-sentence `needs` of the three gaps in `design/plan.json` ask for less than the README's contracts and proof routes use

The supplier is told the `needs` sentence, and a supplier that delivers exactly that sentence would
leave three routes of this roadmap without their input. (a) `functorial-resolution-of-pairs`: the
plan's sentence does not say that the resolution is projective and projectively the identity
outside `Z ∪ Sing(X)`. The README's contract says it (under "From
TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero"), and 6.4 (route, "it is projectively
the identity outside `D_{B_I}` and the singular locus"; Checks, "whose resolution is the identity"),
8.2 (first item and its Check, "its resolution with empty boundary is the identity") and the
"respects U" clauses all rest on it. (b) `functorial-principalization-of-monoidal-triples`: the
plan's sentence omits "with centres over `D ∪ V(I)`" and the equivariance for tori; 8.3 opens with
"blow-ups along regular centres disjoint from U", which is that clause, and 8.2 (third item) uses
the torus. (c) `kato-completed-local-structure`: the plan's sentence names the theorem without its
hypotheses (fine saturated, locally Noetherian, a chart lifting the identity of `M̄_x`) or its two
cases; the README's contract has both. The smallest change is in the plan's `gaps` list only: make
each `needs` the README's contract sentence in short form, with these clauses included. The README
needs no change.

## C02 — The contract line for `modification_domination` does not say for which open U the dominating blow-up is admissible

In the supplier contracts ("From TauCetiRoadmap.SchemeAndStackFoundations", line 1627) and in the
route of 8.5 (line 1402) the lemma is quoted as "every modification of a Noetherian integral scheme
is dominated by a U-admissible blow-up", with U unbound; SchemeAndStackFoundations §4.12 words it
the same way. The route of 8.5 needs it for a prescribed open: the given U (and φ(U)) over which
`Γ → X_i` is an isomorphism, not some dense open the lemma is free to choose. The supplier cites Stacks
tags 081S and 081T for the lemma (not opened in this pass); the form 8.5 needs is the one with U
prescribed. Say so in the contract line: "for every open U over
which the modification is an isomorphism, it is dominated by a U-admissible blow-up".

## N01 — In the route of 6.4 (line 1110) the singular locus of `B_I` "lies over `P((E_I)₁)`"; it lies in `B_I ∩ P((E_I)₁)`

`P((E_I)₁)` is a closed subscheme of `P(E_I)`, not a base. The intended statement is true: by 6.3
the loci `(B_I)^{ss}_0` and `(B_I)^{ss}_2` are regular, and the complement of their union is
`B_I ∩ P(E_1 ⊕ E_2) ∩ P(E_0 ⊕ E_1) = B_I ∩ P((E_I)₁)`.

## N02 — The first item of 6.1 states an equivalence; the locator proves one direction

Abramovich–Karu–Matsuki–Włodarczyk, Lemma 2.4.1 (akmw2002 line 905) says that a strictly
increasing χ makes ≺ a strict pre-order. The converse stated in 6.1 is true (a finite relation
without cycles has a rank function, and a Noetherian B has finitely many fixed components), but it
is not in the source: "the converse is elementary" after the locator would say so.

## N03 — The definition of a birational cobordism of blowings up in 6.2 follows its source clause by clause

The mathematics forces most of it (a definition with a fixed list of conditions), conditions (1)
and (2) are rewritten and strengthened, and the longest shared run is nine words ("B is regular and
the preimage `D_B` of `D₂` is", abramovich-temkin2019 line 989), so this is no finding. It is the
passage of the README closest to a source's wording; reordering the "respects U" and "regular"
clauses, or stating them as items, would remove the resemblance.

## Questions for the author

- 8.2 replaces the chamber charts of Abramovich–Temkin 2019, §§5.3.4–5.3.6, by charts at the walls,
  and I confirm the counterexample (below, Source issues). Does the published text (Algebra Number
  Theory 13) already make this change? Only arXiv v1 was available to me; if the published version
  agrees with 8.2, the phrase "as corrected here" should cite it instead.

## The adversarial pass: record

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| `IsProperBirational` (0.1) | identity; `𝔸¹ ⊂ ℙ¹`; `Spec R ⊃ Spec K` for a DVR R; Cremona | identity: Γ = diagonal, proper both ways. `𝔸¹ ⊂ ℙ¹`: Γ = graph, `Γ → ℙ¹` an open immersion, not proper. DVR: Γ = `Spec K`, `Γ → Spec R` not closed. Cremona: Γ = blow-up of three points | defining property separates; no change |
| `IsBlowupAlongRegularCentre` (0.2, 0.4) | unit ideal; zero ideal on a component; Cartier centre | unit ideal: empty centre, isomorphism. Zero ideal on `C` in `X ⊔ C`: blow-up `X`, centre `C` disjoint from the range of `X`. Regular divisor: isomorphism | admits empty and Cartier centres as the README says; the degenerate zero-ideal case is the one excluded by density in `WeakFactorization` |
| `WeakFactorization` (0.4) | `l = 0`; chain `X → X ⊔ C ← X`; empty schemes | `l = 0`: `first`, `last` and `ι` force `φ` to extend to an isomorphism. `X ⊔ C`: every field holds except `isDominant`. Empty: holds with `l = 0` | the density field is needed and present; no change |
| `WeakFactorization.IsProjectivityIndex` (0.4) | `l = 0`; Cremona `l = 2`, `i₀ = 1`; chain from 8.4, `i₀ = 0` | `l = 0`: `J = ⊤` on both sides. Cremona: `V₁` = blow-up of the three points of either plane, ideals with support off the torus | agrees with the README; ideals are quasi-coherent in Lean and coherent on the Noetherian `X_i` |
| `exists_weakFactorization` (8.5) | hypotheses in scope; route with `U = φ.source`; dimension ≤ 1; non-connected `X_i`; empty `X_i` | regular, Noetherian, separated, G-ring and J-2 on every affine open, residue characteristic zero: all in the signature. Route: `Γ → X₁` is an isomorphism over the source (graph closed since `X₂` separated); R is a blow-up of `X₁` with `V(I₁)` off the source and of `X₂` with `V(I₂)` off the target; 8.4 with `D₂ = ∅` gives terms that are blow-ups of `X₁`, then of `X₂`; index at R. Dimension ≤ 1: `l = 0` | true as typed at the README's generality |
| 0.1 representatives and opens | separated `X₁`; line with doubled origin | separated: the two inverses agree on the dense `φ(U ∩ U₁)` of `φ(U) ∩ U₂`, so φ is injective on `U ∪ U₁`. Doubled origin: both origins map to 0 | holds; negative control correct |
| 0.2 ideal without invertible factors | `(x², xy)` on `𝔸²` | `(x)·(x, y)`, attached ideal `(x, y)` | Check correct |
| 0.3 normal crossings of centres | origin, `V(x)`, `V(y − x²)` in `(𝔸², V(xy))`; node of `y² = x²(x+1)` | parabola needs three pairwise distinct parameters in dimension 2: fails. Node: on `s² = 1 + x`, `u = y − xs`, `v = y + xs`, `du ∧ dv = 2s dx ∧ dy ≠ 0`, `D = V(uv)` | Checks correct; the étale-local reading is the one that keeps `(𝔸²_ℚ, m_z, D)` factorizable |
| 0.4 `Bl_rs` without separatedness | doubled-origin line, `I = O`, `D₂ = ∅` | closure of the diagonal has 4 points over the origins; first projection has 2-point fibres over each origin with one generization: not separated | Check correct |
| 1.4 loci `X_±`, sign rule | `𝔸¹` weight 1; `𝔸³` weights `(1, 1, −1)` | `𝔸¹`: `A_{<0} = 0`, `X₋ = ∅`, `X₊ = 𝔸¹ ∖ 0`. `𝔸³`: limit at 0 exists iff `z₃ = 0`, `X₋ = {z₃ ≠ 0}`, invariants `z₁z₃, z₂z₃`; `X₊ = {(z₁,z₂) ≠ 0}`, quotient `Bl₀𝔸²` | consistent with Conventions, 5.2, 6.1 and with Abramovich–Temkin 2018 after exchanging ± |
| 2.2 inert morphisms, Noetherian hypothesis | `B = A ⊕ K/A` over `A = k[t]_{(t)}` | `B ⊗ K = K`, `B ⊗ k = k`; coinvariant ideal `K/A`; `X′^{𝔾_m} = Spec A ≠ X′` | Check correct |
| 2.3 (i) derived module | `A = k[x]/(x²)`, `μ₃`, x of weight 1 | `H₁(L) = xA·e`, `H₁(L) ⊗ k = k·xe` (weight 3); `H₁(L ⊗^L k) = k·e` (weight 2); natural map zero | Check correct |
| 3.1, 3.3, 3.4 Checks | swap on `(𝔸², V(xy))`; weights `(1,1,−1,−1)`; `μ₂` in characteristic 2; translation on `𝔾_m` | swap: `yσ(u) = ±xu` forces `x ∣ σ(u)`. Cone `uv = st` singular. `ℕ → ℕ`, `1 ↦ 2`, cokernel `ℤ/2` not invertible. `K_O = ℤ` | Checks correct |
| 4.1, 4.3, 4.4 torific ideals | weights `(1, −1)`; `(1, 1, −1)`; `(1, 1)` on `(𝔸², ∅)`; `B_Z` | `I_1 I_{−1} = (xy)`; `σ⁰ = {1,1,−1,−1}`, `I_{σ⁰} = (x,y)²(z)²`; `σ⁰ = {1,1,−2}`, `A_{−2} = 0`, ideal 0; on `B_Z`, `I_1 = (s)`, `A_{−1} = 0` | Checks correct; fullness is where the README puts it |
| 4.4 last item, base of the blow-up | weights `(1,1,−1)` on `(𝔸³, V(xyz))` | `σ⁰ = ∅`, `Ỹ = X̃ = 𝔸²`, `Ỹ₊ = Bl₀𝔸² = Bl_O(X̃₊)`, whereas `Bl_O(Ỹ) = 𝔸²` | README right, source misprinted (Source issues) |
| 5.1 semistable loci | weights 0, 1 on `ℙ¹`; S two points | `ss_0 = {T₀ ≠ 0}`, `ss_1 = {T₁ ≠ 0}`, `ss_2 = ∅`; inclusion criterion: `ss_0 ⊄ ss_1` and `E_0 ≠ 0` | correct; criterion checked in both directions with `b_min ≤ a ≤ b_max` |
| 5.2 walls and chambers | Veronese `ℙ¹` (walls 0, 2); orbit closure plus a fixed point at weight 2; two fixed points | `(B^{ss}_0)₊ = {T₀T₁ ≠ 0} = B^{ss}_1`, `(B^{ss}_0)₋ = ∅`; `B^{ss}_1 = B^{ss}_3` although B meets `P(E_1 ⊕ E_2)`; `B^{ss}_1 = ∅` | correct; the two places where the source's "precisely when" fails are not claimed |
| 5.2 extreme quotients | any B | invariants of `ρ_{a₀}` in degree d are the image of `Sym^d E_{a₀}`; a homogeneous element of `I_B` survives `E_{>a₀} = 0` only if it lies in `Sym E_{a₀}`; the two rings agree | isomorphism holds |
| 6.1 toric model | `Θ = ⟨(e₁,0), (e₂,0), ((1,1),1)⟩` | weights `(−1,−1,1)`; `(X_Θ)₋ = {z₁ ≠ 0 or z₂ ≠ 0}`, quotient `Bl₀𝔸²` = upper boundary | orientation consistent with 1.4, 6.2 and ToricWeakFactorization §2.2 |
| 6.2 comparison `B°₋ = B^{ss}_{a₀+}` | general B under 4.2.2 | `B°₋ = {b_min = a₀} ∩ B°`; `B^{ss}_{a₀+1} = {b_min = a₀, b_max ≥ a₁}`, contained in `B°` | equal |
| 6.3 graded algebra of `B_I` | degree 1; `I = O` | pieces `I·T₀²`, `O·T₀T₁`, `O·T₁²` = weights 0, 1, 2 of `E_I`; `I = O`: Veronese of `ℙ¹` | correct |
| 6.4 `d = n + 1` | `I = O`, `D₂ = ∅` | `n = 0`, `Ẽ = E_I`, weights 0, 1, 1, 2, `d = 1`; `d = 0` would give `P(π_*O) = X₂ ⊉ B` | correct |
| 8.2 charts at the walls | `(𝔸²_ℚ, (x, y), ∅)` | fixed point with weights `(−1,−1,1)`; `σ⁰ = {−1,−1,1,1}`; invariant part `(x, y)²`; `W_{1+} = 𝔸²` with `J_{1+}` a power of `(x, y)`; chamber chart: free orbit, unit ideal | README right; the source's chamber charts fail on this object |
| 8.5 Checks | Cremona; dimension ≤ 1 | `l = 2, i₀ = 1`; with irreducible centres `l = 6, i₀ = 3`; dimension ≤ 1: Γ finite and birational over a normal scheme | correct |

## Dependency check

```
depcheck: 49 roadmaps, 198 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The roadmap is in the merge order after ToricWeakFactorization, its last
supplier. The five open suppliers (ConeComplexesAndSubdivisions, ToroidalEmbeddings,
WeightedBlowUps, ToricWeakFactorization, LocalUniformization) and
IntegralClosureOfIdealsAndReductionsPartII are earlier in the order; the others are on main.

## Verified sound

- **Declarations read: 5** (4 definitions with real bodies, 1 theorem). No `sorry` in data, no
  `set_option`, no `lemma`, no placeholder, no line over 100 characters; imports are individual
  modules. No padding: every definition is used by the one theorem. Elaborated types compared with
  the README statements: none lost a binder, the six instance arguments and four hypotheses of
  `exists_weakFactorization` are all in its own signature.
- **Headline theorems: 4** (8.5, 8.4, 7.2–7.3, 4.4 with 3.3). 8.5 is stated. The module docstring
  names the other three, and Luna's lemma, as not statable, each with its missing carrier. Checked at
  the pins: no normal crossings divisor and no regular morphism of schemes in Mathlib or Tau Ceti
  (Tau Ceti has `TauCeti.Excellence.RegularAlgebraMap` for rings only), no log structures. The case
  `D₂ = ∅` of 8.4 without functoriality is a special case of 8.5 and would be a weakened substitute.
- **Bold targets read: 35** sections 0.1–8.5, with every Check (table above for the computed ones).
- **Pinned declarations opened: 24.** Mathlib: `AlgebraicGeometry.Scheme.PartialIso` (fields
  `source`, `dense_source`, `target`, `dense_target`, `iso`) and `.trans`, `Scheme.Hom.image` and
  `imageι`, `IsFinite.of_isProper_of_locallyQuasiFinite`, `Scheme.Hom.normalization`,
  `Algebra.H1Cotangent`. Tau Ceti: `IdealSheafData.blowup`, `blowupToBase`, `blowupLift`,
  `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, `isProper_blowupToBase` (ideals of
  finite type), `isIso_blowupToBase_restrict_of_disjoint_support`, `blowupMap`,
  `isPullback_blowupMap_of_flat`, `TauCeti.AlgebraicGeometry.IsModification` (proper, dense open
  with dense preimage) and `.isIso_of_isFinite` (reduced source, integral normal target),
  `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.Excellence.IsGRing`,
  `TauCeti.Excellence.regularLocus`, `TauCeti.SchemeAction.orbit`, `TauCeti.stabilizer`,
  `TauCeti.AffineInvariantQuotient.quotient`. All exist with the described content. Tau Ceti's
  factoriality of regular local rings is for dimension at most two only, so the citation of
  PurityForFlatCohomology §7.4 in 0.2 is right.
- **Sibling citations checked: about 60 sections in 20 roadmaps**, each heading found at the cited number
  on main or at the open head; content read for SchemeAndStackFoundations §§0.21, 4.12, 4.17,
  LocalUniformization §3.2, ResolutionOfSingularitiesCharacteristicZero §§1.3, 1.5, 7.0, 7.5–7.7,
  EquivariantIntersectionTheory Conventions item 2, WeightedBlowUps §0.2, ToricWeakFactorization
  §§2.2, 7.3, 7.4 with its Checks, ToroidalEmbeddings §§2.3, 6.2, 7.1 with its Checks,
  ArithmeticGaloisRepresentations §1.11, EllipticKTheory §6.4, CrystallineCohomology
  CR.5:log-algebra.1–4. The sign rule agrees in EquivariantIntersectionTheory, WeightedBlowUps and
  here (`a(t·x) = t^d a(x)`).
- **Gaps: 3**, each with the same slug in the plan and the README, each with a named supplier. None
  asks for what is provided: ResolutionOfSingularitiesCharacteristicZero §7.6 is functoriality of
  the resolution without boundary, and §7.7 says in terms that its pair construction is not claimed
  functorial for regular morphisms; a search of CrystallineCohomology's README finds no structure
  theorem for completed local rings of log regular schemes, and ToroidalEmbeddings requests the same
  one.
- **Ownership.** No roadmap on main or open states weak factorization of birational maps of
  schemes; ToricWeakFactorization names this roadmap as its consumer. The deformation to the normal
  cone (SchemeAndStackFoundations §5.5), quotients by diagonalizable groups on affine schemes
  (WeightedBlowUps §0.3) and U-admissible blow-ups are cited, not restated.
- **Locators read at the source: 79** (abramovich-temkin2019 36, abramovich-temkin2017 13,
  abramovich-temkin2018 11, akmw2002 12, and wlodarczyk2009 Theorem 0.0.1, temkin2018 Theorem
  1.1.11, bittner2004 Theorem 3.1, matsuki2000 item 2, bonavero2002 Théorème 1.1 with its
  refinements, stacks 0C5R and 0C5S). About 50 further numbers were confirmed to exist with the
  cited subject without reading the statement in full.
- **Policy.** The pull request changes only the package folder. No pull-request number, process
  narrative, machine path or source line number in the README or the docstrings. No computational
  algorithm.
- **Checks tested: about 40** by computation or by reading the cited supplier Check; none false, none
  vacuous.

Source independence: 12 passages compared with 4 sources (0.2, 0.3, 0.4, 2.2, 2.3, 4.4, 5.1, 6.1, 6.2, the resolution gap, and two docstrings of `Suggested.lean`), none copied, the closest being 6.2 (N03, nine consecutive words); largest share abramovich-temkin2019, 35 of about 120 locators; contents compared with abramovich-temkin2019: independent (its §3 is Layer 7, its §4 Layers 5–6, its §5 Layer 8, its §2 spread over Layers 0 and the gaps, Layers 1–4 come from two other papers, and the order differs). Layers 3–4 run parallel to abramovich-temkin2017 §§3–5, an order their dependency lines force (3.1 → 3.2 → 3.3 → 3.4 → 4.1 → 4.2 → 4.3 → 4.4).

Research link: 8.4 and 8.5 are the main theorems of Abramovich–Temkin 2019, extending Abramovich–Karu–Matsuki–Włodarczyk 2002 and Włodarczyk 2003; Layers 1–4 are Abramovich–Temkin 2017 and 2018. Bittner 2004, Theorem 3.1, uses 8.5 for the blow-up presentation of the Grothendieck ring of varieties. Rests on the README's sources and Downstream consumers, and on bittner2004, read.

## Not verifiable

- wlodarczyk2000, Definitions 2 and 4; wlodarczyk2003, statement 0.0.1 and §§3–9; luna1973, II §2:
  the numbers were not located in the texts in the time of this pass. They support attributions
  and scope remarks only, no stated result.
- The published versions of the three Abramovich–Temkin papers: only the arXiv texts are held, as
  the manifest says. The README cites arXiv numbering throughout and says so in its References.
- The docstring's remark that Tau Ceti has only ℕ-graded relative spectra: I found the relative
  Proj and relative Spec modules but did not read them to the end.
- The supplier statements of ToroidalEmbeddings §§4.1, 4.4, 4.5, 5.2–5.4, 6.1, 6.3, 6.4 and of
  AdicCoefficientsAndComparisonsPartII §§4.2, 4.3 were confirmed by heading and subject, not read
  against each use in 7.2, 7.3, 8.2 and 8.3.

## Source issues

- **Error** in abramovich-temkin2019 at §§5.3.4–5.3.6 (line 1097–1133): the source localizes at a point of a chamber quotient and asserts that the pulled-back wall ideal equals the torific ideal of the chamber chart; it should take the chart at the wall and restrict, since for the blow-up of the origin of the plane the first is a power of the maximal ideal and the second the unit ideal; affects the proof.
- **Error** in abramovich-temkin2019 at Lemma 4.2.1 (1) (line 925): the source says the semistable locus of B is nonempty precisely between the extreme walls; it should assume that every component meets both extreme summands (two fixed points at weights 0 and 2 have empty locus at 1); affects nothing.
- **Error** in abramovich-temkin2019 at Lemma 4.2.1 (3) (line 929): the source says the inclusion of semistable loci holds precisely when B misses the intermediate summands; it should say "if" (an orbit closure from weight 0 to 4 plus a fixed point at weight 2); affects nothing.
- **Misprint** in abramovich-temkin2019 at §1.6 (line 189): the source says the dominating blow-up is the blow-up of an ideal of X1 mapping to X2 and factoring through X1; it should be the blow-up of an ideal of X2; affects nothing.
- **Gap** in abramovich-temkin2019 at §5.4.1 (line 1157–1160): the source applies its composition of projective morphisms, stated over a regular base, over the singular quotient at the wall; it should apply it over X2 and then use Lemma 2.1.9; affects the proof.
- **Error** in abramovich-temkin2017 at Lemma 4.7.4 (line 1846): the source says the action on the whole blow-up of the deformation space is relatively affine, a product with the line; it should restrict to the complement of the strict transform of Z times the line (for a point on a line the exceptional curve carries a nontrivial action); affects a stated result.
- **Gap** in abramovich-temkin2017 at Lemma 3.2.8 (line 635): the statement does not assume the action simple, while §3.2.7 and the proof do; it should assume it (the swap of the two coordinates of the plane has no grading at the origin); affects a stated result.
- **Misprint** in abramovich-temkin2017 at Lemma 5.5.5 and Proposition 5.5.6 (i) (lines 2174–2185): the source blows up, and takes the fibre product with, the quotient of Y; it should be the quotient of the plus or minus locus of X, as in Proposition 5.5.6 (iii); affects nothing.
- **Misprint** in akmw2002 at Example 2.2.1, printed page 547 (line 821): the source pairs the quotient of the minus locus with the projected upper boundary and the plus locus with the lower; it should be the reverse, by its own definitions two lines above; affects nothing.

## For the human reviewers

- **Licence.** akmw2002 was read from the page of its second author (the published article in the journal's typesetting, which carries the publisher's redistribution notice on each page); the manifest records it as `author-page`.
- **Not tested.** The published text of abramovich-temkin2019 was not compared. The README departs from arXiv v1 in three places it judges wrong (8.2, 5.2, 8.3); I confirmed each by computation, but whether the journal version already agrees is unchecked.
- **Scope.** Layers 3–4 follow the section order of abramovich-temkin2017 §§3–5 (not the source cited most); the order is forced by dependencies, the scope of each section is close to the source's.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "579c844a828611478bd70419d5879aea5c9fc018", "job": "RT-WeakFactorizationOfBirationalMaps~1b", "model": "fable", "worker": "chris-x26"} -->
