# PORT-ActivationOfProjectedProductsPartIV

- Branch: `roadmap/activation-of-projected-products-part-iv`, from main at `2115292`.
- Head commit: `3b3c6390a087ea12904082933b6ce8d706da702e`, "ActivationOfProjectedProductsPartIV: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/ActivationOfProjectedProductsPartIV/{README.md,Suggested.lean,metadata.toml}` and nothing else.
- Build: `lake build TauCetiRoadmap.ActivationOfProjectedProductsPartIV.Suggested` ends with `Build completed successfully (2352 jobs).` There is 1 warning, `TauCetiRoadmap/ActivationOfProjectedProductsPartIV/Suggested.lean:69:8: declaration uses 'sorry'`, and no other warning or error.
- Gate: `gate ActivationOfProjectedProductsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs:
- every zero of the completed L-function of an elliptic curve over ℚ lies on the central line (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

Their data over a number field include the activation inequality of ActivationOfProjectedProductsPartII. ActivationOfProjectedProductsPartV proves that inequality from three interfaces built here: banks, beacons and the radar at the prime 2. This roadmap is Part IV of the ActivationOfProjectedProducts family. It proves four headline theorems:
- **The bank inequality at one engine.** For a hydro engine over a normed field, a good stencil fitting a desk, and held symbols of size at most 1: the quote of the full readout plus the stencil's credit is at most the quote of the quadratic readout plus the desk's cap.
- **Banks from scenes.** Every scene with modular prices and every number field K carry costs with a bank arena at every prime p and every ring map K → ℂ_p.
- **The shine theorem.** Light with claim c gives, on every chart and at every beat b > 0, a good beacon with credit at least b·c.
- **The radar.** Under the world rules, a bank arena at an embedding into ℂ_2 and a good beacon with a coast compare two costs: that of reading the input bits at their depths, and that of reading the output bits at the beat. A form at every prime is also proved, and one without the world rules, since they hold at every scene and every prime.

The roadmap also states over every normed field the tests, implementing tapes and quotes that the bank inequality is written with. It defines the local worlds and evaluation algebras behind the arena of a pool of PressureLawsAndTaggedPacketsPartIII.

`Suggested.lean` states one step of the shine theorem: separating a compact set of lexicographically positive vectors from 0 by a linear form, in every dimension. None of the four headline theorems can be stated at the pins: scenes, engines, arenas, activation problems and charts are carriers of other roadmaps, not of Mathlib or Tau Ceti.

## Roadmaps this one depends on that are still pull requests

ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartV, ArithmeticTensorProductFormulaPartII and ArithmeticTensorProductFormulaPartX.

Every one of them comes before this roadmap in the merge order (ORDER.txt lines 62 and 545–585; this roadmap is at line 586). ActivationOfProjectedProductsPartV, the consumer, comes right after it, at line 587. The README names no other roadmap as a supplier.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` holds one theorem with `sorry`: `exists_one_le_linearMap_of_isCompact_lexPos`, README 3.12(c). It defines nothing and holds no sorry'd data, no padding and no example. It is a step of the shine theorem, not a headline theorem, and the module docstring says so.

I kept it, because of the accepted review's decision. That review's padding probe ("It restates no definition, mirrors no Check and is no boundary case; nothing is padding") came from the pass whose verdict `review.json` records, and red-team round 1 left the declaration in place.

The docstring already names the four headline theorems (2.7(f), 2.8(b), 3.13(b)/(d), and 4.17/4.17(f)/4.18) as not statable at the pins, with the carriers each one lacks.

Changes to the file in this port:
- The header is now `public import` with a `public section`, the form most files on main use. This answers the accepted review's question about whether the declaration is visible to an importer. The four Mathlib modules are unchanged.
- In the theorem's docstring, the unexplained library abbreviation `AX/Prism/Height.lean` is replaced by a pointer to README 3.12, Locators.

**Signature check.** I appended `#check @TauCetiRoadmap.ActivationOfProjectedProductsPartIV.exists_one_le_linearMap_of_isCompact_lexPos` and `#min_imports` to the file, elaborated it once with the build command above, and then removed both lines.
- The elaborated type is `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x`. It matches README 3.12(c) and loses no binder. The file has no `variable`.
- `#min_imports` lists the same four modules, with `Mathlib.Algebra.Group.End` as a plain import. I left all four public.

## Supplier replacements and duplication removals

**Supplier replacements.** None were needed. Every supplier section the README cites exists at the head that the section check reads: ActivationOfProjectedProductsPartIII #8480 at 872a870, PressureLawsAndTaggedPackets #7656 at 4300cfd, PressureLawsAndTaggedPacketsPartII #8410 at b8bf580, PressureLawsAndTaggedPacketsPartIII #8415 at 2c122f3, PressureLawsAndTaggedPacketsPartV #8425 at aa68aba, ArithmeticTensorProductFormulaPartII #7877 at 9ef0e35, ArithmeticTensorProductFormulaPartX #8408 at 79e6dc6, ActivationOfProjectedProductsPartII #8982 at 63c359e, and PressureLawsAndTaggedPacketsPartIV #8422 at 9924448. I opened the sections listed in the table below and confirmed what each states.

**Duplication removals.** None were needed. I searched by object, with `roadmaps grep` over every open head and main, for: local worlds, implementing tapes, evaluation algebras, prepared probes, lex-positive or lexicographically positive vectors, `Radar(`, halos, chords, glasses, the bank inequality, beacons and stencils. Results:
- Local worlds, evaluation algebras and implementing tapes appear only in PressureLawsAndTaggedPacketsPartIII. There they are §1.3's route, named by library locator. Its Scope and ownership says "ActivationOfProjectedProductsPartIV is to state the local worlds". Its §§1.2–1.3 state tests and quotes over ℂ_p only; 1.19 here reads them over every normed field and says it belongs beside them.
- Banks, beacons and the radar are assigned to this roadmap by ActivationOfProjectedProductsPartIII's Scope and ownership ("belong to the planned ActivationOfProjectedProductsPartIV"). ActivationOfProjectedProductsPartV consumes them.
- The hits for "evaluation algebra" in NeronModelsAndSemistableAbelianVarietiesPartII, IntegralHeckeAndGaloisDeterminants and ArithmeticDynamics are unrelated objects. So are "lex-positive" in TaubesGromov (which reads "complex-positive"), the `chord_inequality` of NewtonPolygons, and the stencils of the finite-difference roadmaps.
- The stencils of ArithmeticTensorProductFormulaPartVI §3.4, which ArithmeticTensorProductFormulaPartVII uses, are another object. They are now in the list of words with other meanings (below).

**Library.** Neither the pinned Mathlib nor the pinned Tau Ceti has a separation theorem for lexicographically positive vectors. No file of either library uses both `toLex` and `IsCompact`. Loogle found nothing (`library-matches.md`), and LeanSearch returned an HTTP 500 error.

**Ownership against open work** was checked against the 136 open roadmap heads listed for this job, through `roadmaps grep` and `roadmaps overlaps`, and the overlaps file lists none. No declaration of `Suggested.lean` carries the qualified name of another roadmap's declaration.

## Review remarks applied, and fixes from the final reading

The accepted review (REV-PKG, head 1550284) made two small corrections and two format notes. Red-team rounds 1 and 2 came after it.
- **C01** (ActivationOfProjectedProductsPartII §4.14 missing from five *Needs:* lines): already applied in the package, by the repair of red-team round 2.
- **N02** (the reason given in the Check "The cut at 0" of 3.10): already applied, by the repair of red-team round 1.
- **C02, applied here.** The route of 1.3 said "the hyperplanes are Λ-null (Λ has a density, PressureLawsAndTaggedPacketsPartIV §5.10(c))". That is not needed: the pieces are disjoint open subsets of U, and additivity gives Σ mass(U_i) ≤ mass(U). The route now says exactly this. PressureLawsAndTaggedPacketsPartIV §5.10 is removed from the *Needs:* line of 1.3 and from the sentence on 1.3 in the Dependencies of Layer 1.
- **N01, applied here.** "the stencils and moves of ArithmeticTensorProductFormulaPartVI §3.4" is added to the Conventions bullet "Words with other meanings". I confirmed at #8020 that §3.4 is titled "Stencils and moves".

My own fixes from reading the README as an upstream reviewer:
- **Numbering bullet (Conventions).** It said "The other parts of the family cite the sections of this roadmap as §1–§17". That is no longer true of ActivationOfProjectedProductsPartV, which cites 1.1, 2.8, 3.9 and so on. It now reads "The family numbers the sections of this roadmap §1–§17, and some of its parts cite them so". The opening sentence of Downstream consumers now reads 'A citation of this roadmap in the family's numbering, "§n" or "§n(x)", refers to …'.
- **4.16(a).** "so that p ∈ halo(K, d) iff dab_p(f)(p) < log p" used p both for the prime and for a point. It now reads "so that a point y ∈ Mom lies in halo(K, d) iff dab_p(f)(y) < log p".
- **The opening overview** was tightened from 661 to 624 words, adding no claim:
  - dropped "with windows in thin vertical bands", a loose description of the beacon's slabs;
  - dropped the sentence "Every statement holds for every scene, number field and normed field that enters it", which restates the generality the sections give;
  - shortened the bank-inequality and radar bullets and the layer guide.

  The overview is still above the brief's "about 500 words" for a long roadmap, because it states four headline theorems with their hypotheses.

No statement, hypothesis, constant or section id changed. The README was already in the brief's order: Summary, Conventions, Layers 1–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References. `metadata.toml` is the package's: `topic = "math.NT"` and `core = true`. That is right for what the roadmap builds (p-adic arenas, prices and inequalities toward number theory) and matches ArithmeticTensorPrices on main.

## Unresolved

- **Opening overview length.** At 624 words it is above "about 500". Moving the layer guide under `## How to read the build` would bring it to about 545. I did not do it, because the guide is a single short paragraph.
- **Lean file holds a step, not a headline theorem.** It is kept by the accepted review's decision (above). If the board reads the brief's rule strictly, the alternative is a file that states nothing, with the docstring saying why. The README would then have to drop the backticks from the name in 3.12(c) and in the Conventions bullet "Formal statements".
- **Supplier section move.** 1.19 says it belongs to Layer 1 of PressureLawsAndTaggedPacketsPartIII, beside its §§1.2 and 1.3. That roadmap is still a pull request, so the text stays here, as the brief prescribes. A later revision may move it as a supplier addition once that roadmap is on main.

## Dependency and section checks

```
depcheck: 134 roadmaps, 652 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartIII (#8480 at 872a870); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); ActivationOfProjectedProductsPartII (#8982 at 29bf8e5); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Between that run and the gate run, the head of #8982 moved from 29bf8e5 to 63c359e. Its §4.14 (a)–(e) and its Conventions' box(c, w), which are what this README uses, were read at the checkout given for this job.

## Supplier citations (read at the heads above)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks (l, m, n), slots x_ij, y_ki, entries (k, j); Wet with its scalar case Σ_j R(x_0j) ≤ 4q·R(y_00); payoff (1 − 20q)·Σ R(x); fleets |
| 1.1 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | cells and cuts; Λ, mass, moment |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core(r) = (r, 0); configurations, holding; costs |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | windows, tests, Valid, arenas |
| 1.2 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15 | yes | yes | emit_e(w) = Σ_i w(x_ij)·w(y_ri) for e = (k, (r, j)) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b): actions over a commutative ring, the laws of §1.3 without norm |
| 1.2 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes | yes | cut, intersection, unit and products laws |
| 1.3 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | a cut of a set avoiding 0 by any (x, c) is a cell; Λ |
| 1.3 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d): Λ({‖x‖ > s}) < ∞, so a window has finite mass |
| 1.19 | PressureLawsAndTaggedPackets §1.1 | yes | yes | the cutting sequence of a cell |
| 1.19 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | holding; tapes, taps, mono_tap |
| 1.19 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3 | yes | yes, at ℂ_p | words over a normed field; tests and implementing tapes over ℂ_p, read over 𝔽 here |
| 1.19, 1.20, 2.4, 2.5, 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | fences (u, γ), side {⟨u, k⟩ < γ}, west(ϱ); cages; ignite, spawn, flash; blank and earn; (a) cages on windows; rows R(S, L) |
| 1.20 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b) actions |
| 2.4, 2.5 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | goodness; Mix_u of three taps; the convex law with real values |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a): E_r of fin(v) is a hydro engine for every field K and v : K → ℂ_p |
| 2.8 | PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10 and 3.11 | yes | yes | means; 1.13(e) modular prices; formulas; 2.9 a formula from modular prices; 3.10(a) E_r, values at the empty tape bounded in r; 3.11(b) C_fin(v) the toll under F's mean |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | pools; quotes real and bounded in i; (a) the arena of a pool |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | recalls PressureLawsAndTaggedPacketsPartII §1.13(e) |
| 3.9, 3.10, 3.11, 3.13, 4.14 | ActivationOfProjectedProductsPartII §4.14 | yes | yes | (a) problems and ranges at (p + q)_∗ = 1; (c) groupings and validity, box(c, w) of its Conventions with full widths; (e) tangent(c, z) = 2cz − c², with 2·abs(z − c) < abs(c − c′) giving tangent(c′, z) < tangent(c, z) |
| 3.9, 3.10, 3.13, 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | Mom, sectors, cones and faces (a); density c/abs(p)^(d+2) and polar form (c); charts (f) |
| 3.11 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c) the image of Λ under x ↦ a·x is a·Λ |
| 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | mass of a slab 1/a − 1/b |
| 4.15 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | ghost_j ∘ e^W = e_(F, p^j U) ∘ ghost_j; forward worlds; rule (vi) on {a < q₁ < pa} |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 2.4 | yes | yes | compactness; clauses model, wall, copy_bit; 2.4(b) heads, (c) Deep through ghost_0 of heads |
| 4.16 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | holding passes to c + x; costs |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | base, mono, model, wall, test, add_test with slack (a, b) charging mass·a + moment·b |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds |
| 4.18 | ArithmeticTensorProductFormulaPartX §§3.3 and 4.2 | yes | yes | the star scene over a nonempty I; 4.2(a′) modular prices |

The consumer sections named in Downstream consumers exist at ActivationOfProjectedProductsPartV #8490: §§1.4, 1.5, 2.9 and 3.14. Its contract "From TauCetiRoadmap.ActivationOfProjectedProductsPartIV" cites 1.1(d), 1.2(a), 2.8(b), 3.9–3.11, 3.13, 4.14, 4.16 and 4.17, all of which exist here with those meanings.

The three end-goal roadmaps of the Summary exist:
- TateShafarevichFiniteness, on main;
- ZerosOfEllipticLFunctions, #7622;
- RankAndOrderOfVanishing, #7620.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, valuations | ℂ_2, the element 2 | ‖2‖ = 1/2 = e^(−0.693147), so val(2) ≥ log 2; e^(−1) = 0.367879 < 1/2, so val(2) ≥ 1 fails | true | none |
| 1.1 Check, scalar chunk | (1, 1, 1), q = 1/100, R(x) = 1, R(y) = 25 and 24, h = 2 | 4q·R(y) = 1.00 ≥ 1 and 0.96 < 1; payoff 0.8; credit 1.6 | true | none |
| 1.1 Check, kept is ordered | chunk (1, 1, 1), j = (0, (0, 0)) | kept(j; x(0,0), y(0,0)) holds (i = 0); kept(j; y, x) would need y = x_k(i, l), which fails | true | none |
| 1.1(d), empty fleet | Ask = ∅, credit 0 | the inequality reads cost(c, ts + Full) ≤ cost(c, ts) + Σ_i d·mass(U(i)); add_test with slack (d, 0) asks N(f_i cut V) ≤ e^0 = 1, true since abs(f_i) ≤ 1 | consistent with the arena clauses | none |
| 1.2(a)(i) | I = {1, 2} → {b}, x = (1, 1) in ℤ | full relation: (1 + 1)² = 4 = y_b²; equality relation: 1 + 1 = 2 ≠ 4 | the hypothesis is needed (Check) | none |
| 1.2(a)(iii) | entry (k, (r, l)) | the pairs (x_k(i, l), y_k(r, i)), i < l_k, are in bijection with i; Σ_i w(x_il)·w(y_ri) = emit, as in ActivationOfProjectedProductsPartIII §3.15 | true | none |
| 1.2(a)(iv) | ℂ_2: x = 1, y = 3; x = 9/4, y = 1/4 | 1 − 9 = −8, norm 1/8 ≤ 1/2; 81/16 − 1/16 = 5, norm 1 > 1/2, while abs(9/4) = 4 | true; the bounds val(x_i), val(y_i) ≥ 0 are needed | none |
| 1.2(b), second claim | split at q₁ = a/2, U, V ⊆ {q₁ > −a/4} | upper + any: sums q₁ > a/2 − a/4 = a/4 > 0; lower + lower: sums < a/2 + a/2 = a, disjoint from W ⊆ {q₁ > a} | route holds | none |
| 1.3(a)–(b), mass inequality | U = (1, 2) on the line (ι empty), cut at 3/2 | masses (1 − 2/3) + (2/3 − 1/2) = 1/3 + 1/6 = 1/2 = mass(U); in general, disjoint open pieces in U give Σ ≤ Λ(U) by additivity, with no use of a density | true | route reworded; PressureLawsAndTaggedPacketsPartIV §5.10 dropped (C02) |
| 1.3(d), focus shifts | d = 1, δ = 0.3, scores 1, 1, 1, B = 1 | a_σ + a_τ − b_ζ = m_σ + m_τ − n_ζ (shifts 2(d − B) cancel); non-kept gap 1 + 1 − 1 = 1 ≥ d − δ = 0.7 | true | none |
| 1.19 Check, empty multiset | ts = ∅ | the empty tape implements it, so quote = E(c, empty tape), and (c) holds with equality | true | none |
| 1.19(d), empty-tape model | d = 0, h > −log m, value norm m = 0.5 | that model would force norm ≤ e^(−h) < 0.5 for h > 0.693147 | the model is excluded by (d) | none |
| 1.20 Check | completion | A_W(x) is the separation quotient. PressureLawsAndTaggedPacketsPartIII §1.3, route step 7, completes it to get a signal model; "laws except completeness" here is consistent with that | consistent | none |
| 2.4(a), empty command | P = true | Reach(b, β, true) ⇔ cost(b) ≤ β; ⇒ from Keeps at w = ∅: cost(b) ≤ cost(t) ≤ β | true | none |
| 2.4(c) | cost(b) = −∞ | the convex law asks real values; with cost(b) > −∞, cost(b + p) ∈ [cost(b), β] is real | hypothesis needed (Check) | none |
| 2.5 Check, unheld leaf | α = {1, 2}, no record at core(x) | the retractions are constant onto 1 or onto 2; f = (1, 0) gives f∘r = 1 or 0 | values differ, so (d) needs held leaves | none |
| 2.6 Check, Sound | glass identity | Σ_σ e_(span σ)(sw_s) = e_(D(s))(sw_s), so the clause says e_(D(s)) fixes sw_s | true | none |
| 2.7(d) | coverFee(d′) | Σ_σ d′·mass(span σ) ≤ Σ_s d′·mass(D(s)) by the glass inequality, so p + payoff(R, q_J, k) ≤ x | true | none |
| 2.7(e) and Check | d(L) = h = 1, δ = 1/8, a = 1, b = 2, q + cap = 10, p = 2 | tickets (6, 1, 2.375) and (2, 1, 1.875); midpoint (4, 1, 2.125) = ((10 + 3·2)/4, 1, 2 + 1/4 − 1/8). In general ((b + h/2 − δ) + (4d′ − b − δ))/2 = 2d′ + h/4 − δ, and the second ticket's kept clause is a_σ + a_τ ≤ b + δ | true | none |
| 2.7(f) | δ → 0⁺ | p + 4·payoff(h/4 − δ) → p + payoff(h) = p + credit(J), payoff being linear in h | true | none |
| 2.8 Check, constant +∞ | blank and earn | ∞ = ∞; ∞ + real ≤ ∞; not real at the empty tape, so in no pool | true | none |
| 2.8(c)/(b) | a scene with two step values | no representatives (PressureLawsAndTaggedPacketsPartII §2.6, Checks), so no formula; (b) does not apply | consistent | none |
| 3.9 Check, tints | (10⁻⁶, 10⁻⁶, 10⁻¹², 0); δ = 2·10⁻¹² at w = 0 and at w = 1 | q·h = 10⁻¹² ≥ 10⁻¹² (good); 2·10⁻¹² > 10⁻¹² at w = 0 (not good); at w = 1 there is no rigidity clause (good) | true | none |
| 3.9 Check, second level | one facet, two lanes, t ≡ 0 | cross triple: 1 + 0 > 0, so nothing is asked; a clause on t alone would read 0 + 0 ≤ 0 and force j = j′ | true | none |
| 3.10(b) Check | ι empty, box [1, 2] | κ = Γ(1)/π⁰ = 1; mass(1, 2) = 1 − 1/2 = 1/2; dens(2) = 1/2² = 1/4; (1 − q)/4 < 1/2 | true | none |
| 3.10 Check, cut at 0 | {p_∗ > 0} | a cell avoiding 0 lies in {⟨x, ·⟩ < c} with c < 0 (PressureLawsAndTaggedPackets §1.1); {p_∗ > 0} meets every neighbourhood of 0 | not a cell | none |
| 3.11(a) | q = h = 10⁻⁶ | n = ⌊0.9995·0.693147·10⁶⌋ = ⌊692800.6⌋ = 692800; n·h = 0.6928 ≥ (1 − 600q)·log 2 = 0.692731; c₀ = e^(3.2·10⁻⁵) = 1.000032 ≥ 1.000032; c_(n−1) = e^(0.692900) = 1.999506 ≤ 1.999968; c₁ − c₀ = 1.000133·10⁻⁶ > c₀(1 + 20q)h = 1.000052·10⁻⁶ | true | none |
| 3.11(a), intervals | c ∈ [1 + 32q, 2 − 32q] | (1 + 32q)(1 − 2q) = 1 + 30q − 64q² > 1 + 10q; (2 − 32q)(1 + 2q) = 2 − 28q − 64q² < 2 − 10q; δ-scale: (1 + 32q)(1 − q) > 1, (2 − 32q)(1 + q) < 2 | true | none |
| 3.11(b) | i ≠ k | 2abs(c_i − c_k) > (c_i + c_k)(1 + 20q)h and abs(c_i − c_k) < qh + (c_i + c_k)h/2 give c_i + c_k < 1/10, against c ≥ 1 | true | none |
| 3.11(d) | tangent comparison | tangent(c, z) − tangent(c′, z) = (c − c′)(2z − c − c′) > 0 when 2abs(z − c) < abs(c − c′); at w = 0 the X-bracket is 2(c_i − c_k)χ(p) = 0 by (b) | true | none |
| 3.12(c) (Lean) | n = 0; n = 1; n = 3 with (1, −5, 0) | n = 0: the only vector is 0, not lex-positive, so K = ∅ and f = 0; n = 1: K ⊆ (0, ∞) compact with minimum m > 0, f = x/m; `toLex 0 < toLex ![1, -5, 0]` decided at index 0 | true; Mathlib's `Pi.Lex` is the README's order | none |
| 3.12 Checks | K = {(0,0,1), (1,−5,0), (0,1,−3)}; the non-closed set | 21x₁ + 4x₂ + x₃ gives 1, 21 − 20 = 1, 4 − 3 = 1; β ≥ 1 and α/m − β ≥ 1 for all m give −β ≥ 1 | true | none |
| 3.13(d) | beat b, q = h = 10⁻⁶ | thresholds c_i(1 − 2q)b ≤ (2 − 32q)b ≤ 2b; credit b(1 − 2q)(1 − 20q)·n·Σ fuel; (1 − 2q)(1 − 20q)(1 − 600q) = 1 − 622q + O(q²) ≥ 1 − 1000q; ratio 692800·0.999978/692454 = 1.000478 > 1 | true, linear in b | none |
| 3.13 Check, beat | log 2/8 | 0.086643; 2·beat = 0.173287 < log 2 = 0.693147 | true | none |
| 4.14(a) Check | ι empty, d = 0.1, p_∗ = −0.05 | halo = {p_∗ > −0.1}; dab = (0.693147/0.1)·0.05 = 0.346574 < 0.693147 | true | none |
| 4.14(b) | band (1, 2); ι a point, K = [−1, 1] | ∫₁² r·r⁻² dr = log 2; c₁ = Γ(3/2)/π^(1/2) = 1/2; mass(K) = (1/2)[x/√(1 + x²)] from −1 to 1 = 1/√2; moment 0.693147/1.414214 = 0.490129 | true | none |
| 4.14(d) | 0 < d < qδ, s = p_∗ + p′_∗ + 2d | (1 + 10q)(1 − q) = 1 + 9q − 10q² ≥ 1 + q; (2 − 8q)(1 + q) = 2 − 6q − 8q² ≤ 2; so p′_∗ ∈ (δ, 2δ) and p_∗ ∈ (1, 2) | true | none |
| 4.15(a) | V ⊆ slab(b), c ≤ d·q₁ | c ≤ d·b_b ≤ log p; rule (vi) gives N(lit cut slab(j)) ≤ exp(−d·a_j), which is Beam(·, j, 0) | true | none |
| 4.15(c), Long | wall at core(−t), U ⊆ {q₁ ≤ a}, a < 0, t ≥ 0 | site_F(−t·H) = (−t, 0) = core(−t); β = −t·a ≤ −t·q₁ on U; bound e^(t·a) | true | none |
| 4.15 Check | b = (1, 2), p = 2 | d ≤ log 2/2 = 0.346574; depth on an X-wire 2·beat, 4·beat = log 2/2 | true | none |
| 4.16(a) | p = 2, 13, 17 at b = log 2/8; b = log p/(2p²) | 2b·2 = 0.346574 ≤ 0.693147; 13·0.173287 = 2.252728 ≤ log 13 = 2.564949; 17·0.173287 = 2.945876 > log 17 = 2.833213; p·log 2/4 − log p is increasing for p > 4/log 2 = 5.77; manuscript: dep·m = p·b ≥ 2b, dep·p·m = log p/2 ≤ log p | true | none |
| 4.16(a), dab_p | a point y and a face f | {dab_p(f) < log p} = {dab(f) < log 2}, so halo membership is unchanged | true | letter p for the point renamed y |
| 4.16 Check, one entry | joins = {(i, k)}, sea = ∅ | air_j = wire_i·wire_k in ℤ/2; In at core(2·beat) and core(2·beat/δ) | true | none |
| 4.16 Check, modulo p | p = 3, a difference in 2ℤ | abs(2)_3 = 1, so no valuation bound; a multiple of 3 has norm ≤ 1/3 | true | none |
| 4.17, the Theorem | loss(d) | cap + Σ(fee + d) = Σ 2·beat·mass + Σ(−2·beat·mass + depth·moment + d) = Σ(depth·moment + d) → Σ depth·log 2·mass(color) = toll as d → 0 | true | none |
| 4.17(c) | h_k against log 2 | 2·beat = 0.173287 ≤ 0.693147; chord − air − Σ echo ∈ 2ℤ, norm ≤ 1/2 | true | none |
| 4.17(e) | slack (−2·beat, depth(i)) on band (m, 2m) | −2·beat + (2·beat/m)·q₁ > 0 for q₁ > m | true | none |
| 4.17(f), step (e) | band_p = (m, pm) | ratio p; dep·p·m ≤ log p; slack −2b + dep·q₁ ≥ −2b + dep·m ≥ 0; area(d, i) ⊆ area_p(d, i) | true | none |
| 4.17 Checks | X-wire toll; p = 3 | (log 2)²/4 = 0.480453/4 = 0.120113; b = 1.098612/18 = 0.061034, 9b = 0.549306 ≤ 1.098612, 2b = 0.122068 | true | none |
| 4.18(c) | star scene | WAPI from PressureLawsAndTaggedPacketsPartIII §4.9(d); modular prices from ArithmeticTensorProductFormulaPartX §4.2(a′) for a nonempty I | true | none |

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Statement or topic: Scope, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | Reworded. The family-numbered citations follow their texts to the ids those texts now carry: PL §1 → PressureLawsAndTaggedPackets §§1.1–1.5; PL §4 → its §2.1; PL II §§1–5, 9, 10, 11 → PressureLawsAndTaggedPacketsPartII §§1.1–1.5, 2.9, 3.10, 3.11; PL III §§1, 2, 3, 4, 9 → PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2, 1.3, 2.4, 4.9; PL IV §10 → PressureLawsAndTaggedPacketsPartIV §5.10; ArithmeticTensorProductFormulaPartX §§5, 12 → its §§2.5, 4.2; Part II §§14, 15 → ActivationOfProjectedProductsPartII §§4.14, 4.15; Part II §14(d) → ActivationOfProjectedProductsPartIII §2.18, which ActivationOfProjectedProductsPartII §4.14(d) cites for it; Part III §§15, 16 → ActivationOfProjectedProductsPartIII §§3.15, 3.16; Part V §§4, 5(e), 9(d), 14(c), (d) → ActivationOfProjectedProductsPartV §§1.4, 1.5(e), 2.9(d), 3.14(c), (d). The Numbering table maps §1–§17 to 1.1–4.17. This port adds the stencils of ArithmeticTensorProductFormulaPartVI §3.4 to the homonyms (accepted review N01) and rewords the Numbering bullet. |
| §1 Stencils, desks, Full and Ask, the bank class | 1.1 | corrected: RT-ActivationOfProjectedProductsPartIV~1b/F01. Filed (c): "For f_i : α → ℂ_p: Full(L, f) is the multiset of the tests …". Now: for a normed field 𝔽 and f_i : α → 𝔽, tests over 𝔽 (1.19(a)). The filed form is the case 𝔽 = ℂ_p, and (d) is as filed. |
| §2 Chords and products that miss a window | 1.2 | Reworded. Statements same. The filed description of an action is cited as PressureLawsAndTaggedPacketsPartV §2.3(b), which states the same laws over a commutative ring. |
| §3 Glass and lenses | 1.3 | Reworded. Statements same. This port derives the mass inequality of the route from disjointness and drops PressureLawsAndTaggedPacketsPartIV §5.10 from the needs line (accepted review C02). The filed Needs "§§1, 2; PL §1" is a subset of the needs line. |
| §4 Stages, reaches and the midpoint step | 2.4 | Same. Physical tapes, ≤ and pull-backs stand in the Conventions. |
| §5 Dials and amplification | 2.5 and 1.20 | Moved. The filed definitions of local worlds through blocks are 1.20 (RT~2a/F01, RT~2b/F01). Voices through Amplifies and (a)–(c) are 2.5. corrected: RT-ActivationOfProjectedProductsPartIV~1b/F01: the citations of tests and quotes ("PL III §2(a)", "PL III §3, Route (2)") go to 1.19, which reads them over 𝔽. Statement unchanged. |
| §6 Reels, tunes and rigs | 2.6 | Reworded (needs line). |
| §7 Tickets and the bank inequality at one engine | 2.7 | Same. The needs line adds 1.19. |
| §8 Banks from scenes | 2.8 | Reworded. "(ArithmeticTensorProductFormulaPartX §5)" is followed to that text's current id, §2.5, which recalls PressureLawsAndTaggedPacketsPartII §1.13(e); "§12(a) there" is followed to §4.2. (c) is added as the general form. |
| §9 Tints, spots, facets, prisms and light | 3.9 | Same. The filed "Part II §14(a), (c), (d)" is ActivationOfProjectedProductsPartII §4.14 and ActivationOfProjectedProductsPartIII §2.18. |
| §10 Momentum cells and boxes | 3.10 | Reworded (the reason given in a Check). |
| §11 Bins and zones | 3.11 | Same. |
| §12 Lexicographic scores | 3.12 | Same. (c) and (d) are added as the forms in every dimension. |
| §13 Beacons and the shine theorem | 3.13 | Same. (c) and (d) are added for every beat. |
| §14 Halos, first moments, coasts and the desk of a beacon | 4.14 | Reworded and extended (RT~1b/C01). Band, area and Ready are defined for B good at some beat; the filed form (good B, desk(d)) is stated as the case b = log 2/8. The interior slopes are data of the coast. |
| §15 Reading a literal bit | 4.15 | Same. |
| §16 Cabins, shields and the radar statement | 4.16 | corrected: RT-ActivationOfProjectedProductsPartIV~2a/C01. Filed: "Let B be a beacon for (A, a), C a coast". Now: "Let B be a beacon for (A, a) that is good at some beat (3.13(c)), so that its depths depth(i) are defined (4.14(c)), C a coast". (a) is added. This port renames the point in one sentence of (a). |
| §17 The radar theorem | 4.17 | Same. (f) is added for every prime, and 4.18 gives the forms without the deep terms. |
| Why it matters for the library (end goal) | Summary, first two sentences; Downstream consumers | Reworded. The three end goals, with the roadmaps the filed text names, and the chain through ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartV. |
| Known sources | References, Conventions (Sources and status), Locators lines | Reworded. Manuscript by printed number and page; library by path and declaration name. |

## Beyond the filed text

- Sections 1.19 (tests, implementing tapes and quotes over a normed field, with (a)–(e)) and 1.20 (local worlds through blocks as their own section).
- The added clauses: 2.5(d), 2.8(c), 3.12(c) and (d), 3.13(c) and (d), 4.14(c)–(d) at every beat, 4.16(a), 4.17(f), and section 4.18. Each filed statement stays a target beside its general form.
- The Checks and the Conventions bullets on numbering, choices, homonyms, reused letters, junk values and universes.
- The Lean statement of 3.12(c).
- From this port only: the homonym ArithmeticTensorProductFormulaPartVI §3.4, the reworded Numbering bullet and consumer note, the route of 1.3 without a density, and the tightened opening.

## Doubts about the filed text

None new. The filed §16 uses depths that the filed §14(c) defines only for good beacons, and correction RT~2a/C01 settles that, as the row above records. The filed §1(c) defines the readouts over ℂ_p while §§4–7 work over a normed field, and correction RT~1b/F01 settles that. Neither is a plain slip, so I made no correction of my own.

## Untrusted text

Nothing I read asked me to run commands, change files outside this job, contact services or change how I work. I read the package files and its reports, the filed text, and the supplier READMEs at their open heads.


Pull request: #9036 (roadmap/activation-of-projected-products-part-iv at 3b3c639)
