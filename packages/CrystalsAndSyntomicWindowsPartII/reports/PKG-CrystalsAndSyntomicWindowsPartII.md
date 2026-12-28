# Report: PKG-CrystalsAndSyntomicWindowsPartII

The accepted design (review REV-DESIGN-CrystalsAndSyntomicWindowsPartII~2, accepted, two small corrections
and one format note) is written out as `packages/CrystalsAndSyntomicWindowsPartII/README.md`,
`Suggested.lean`, `metadata.toml` (`topic = "math.AG"`, `core = true`, as the family) and `sources.toml`, with
the three planned supplier statements written as units under `additions/` and recorded in `additions.json`.
`design/plan.json` is unchanged: no `gaps` entry turned out to be stated already.

This run starts from the earlier attempt's deliverables, which failed the worker's checks after their repairs.
Two things are changed here, nothing else in the mathematics:

- **Suggested.lean.** A docstring line of `cartier_surjective` began with the word `theorem` ("…of Lang's" /
  "theorem over strictly henselian rings"), and the worker's own signature and library tools read it as a
  declaration named `over` (the job's `signatures.md` listed `TauCetiRoadmap.CrystalsAndSyntomicWindowsPartII.over`
  with the error "Unknown identifier", and `library-matches.md` searched for it). The sentence is reworded so that
  no docstring line starts with a declaration keyword; the statements are unchanged.
- **Citation form of the family suppliers.** The *Needs:* lines and Dependencies paragraphs no longer use the
  bare form `CrystalsAndSyntomicWindows 2.3(g)` (no section sign), which breaks the brief's sign rule. The
  *Needs:* lines now name CrystalsAndSyntomicWindows, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII
  without ids ("and the sections of … that the Dependencies of this layer list for this section"), and each
  layer's `### Dependencies` lists, section by section and clause by clause, the signed sections used
  (`AbelianDualityAndLifting §1.1 (its clauses (a) and (g): …)`), the form the sibling package
  CrystalsAndSyntomicWindowsPartVI uses. The Conventions bullet on citations says so. Evidence below, under
  "Citation form of the board-only suppliers".

The section check that the earlier report could not run in the content checkout (a partial clone missing one
blob of another roadmap) now runs there: 0 findings.

## Headline theorems

| headline | where | Lean |
|---|---|---|
| (Cart), clause (5): over a strictly henselian `R` with (PB), for every finite `I` and every `R`-linear `L : R^I → R^I`, `y ↦ π(y) − L(y)` is onto (the coordinate form of "`C` is onto") | 2.4 | stated: `cartier_surjective` |
| (Cart), clauses (6)–(8): for `R` with (PB), `a ↦ a^p` injective on `R^×`, its image the kernel of `a ↦ a⁻¹δa`, and `π(a⁻¹δa) = a⁻¹δa` | 2.4 | stated: `cartier_units_complex` |
| (Cart), clauses (9), (10): over a strictly henselian `R` with (PB), `ker(π − 1) = im(dlog_1)` and `π − 1` onto | 2.4 | stated: `cartier_units_exact` |
| (Cart), clauses (1)–(4): the Cartier sequence `0 → A(s) → A(s′) → R^I → R^I → 0` of a commutative group `A` | 2.4 | not statable: needs commutative groups over a scheme with points over ring points and tangent modules there (AbelianDualityAndLifting §1.1(a), (g)), tangent bases (CrystalsAndSyntomicWindows §2.3(g)), `dlog` and `v^[p]` (1.1(e), 2.3(c)); Tau Ceti's `TauCeti.FunctorOfPoints.tangentSpace` (module structure only for infinitesimally linear functors, which schemes are not proved to be) carries none of this |
| The Cartier sequence on the small étale site | 2.7 | not statable: the above, plus the sheaves formed from it |
| `v^[p] = Frob_*(dV v)` for smooth commutative group schemes, and (RV) | 2.8, 3.5(e) | not statable: needs `v^[p]` (2.3(c)) and the Verschiebung of a smooth commutative group scheme over a base; Tau Ceti has the Verschiebung of elliptic curves only (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/RelativeFrobenius/Verschiebung/`) |
| Existence of a pulse, (Pulse) | 3.5(d) | not statable: biextensions in frames, universal vector extensions in cocycle form, dual pairs and the classes (Dual), (Rig), (FV), (AS) are absent at the pins |

Definitions added to make the stated clauses statable, each with a real body: `HasUnitPBasis` (the hypothesis
(PB) of 1.2(a), a structure of three `Prop` fields), `HasUnitPBasis.coeff` (the inverse of
`(c_i) ↦ Σ c_i^p t^i`, via `Equiv.ofBijective`), `HasUnitPBasis.pi` (`π x = c_0`) and `HasUnitPBasis.euler`
(the formula of `δ`). The module docstring names every headline that is not statable and what it lacks.

## Elaboration

`lake env lean packages/CrystalsAndSyntomicWindowsPartII/Suggested.lean` from the content checkout (main eb05099):
exit 0, exactly 3 warnings `declaration uses 'sorry'` (lines 82, 90 and 100: the three theorems), no other
message. The only import is `TauCeti.RingTheory.Henselian.Strict` (`#min_imports` on a draft with `import Mathlib`
printed only that module; its object file was present, no build was needed). `#check @name` of all seven
declarations, appended to a scratch copy of the file and elaborated once: each elaborated type carries its
binders explicitly (`[Fact (Nat.Prime p)]`, `[CommRing R]`, `[TauCeti.IsStrictlyHenselianLocalRing R]`,
`[Fintype I]` where the README asks them; the file has no section `variable`) and matches the README's
statement; nothing changed after the comparison. No docstring line begins with a declaration keyword
(`grep` for `theorem|lemma|def|structure|class|instance|abbrev` at the start of a line: only the four real
declarations). The worker's one-tactic padding probe on the earlier attempt: 3 theorems probed, 0 closed.

## Supplier additions

Every `gaps` entry of the plan is a unit, applied with the worker's own functions
(`additions.package_problems`: 0 problems; `additions.apply_package`: no problem):

| slug | supplier, layer | id | title |
|---|---|---|---|
| `unit-p-basis-logarithmic-units` | GaussManinAndKatzPCurvature, Layer 2 (after §2.4) | 2.5 | The logarithmic sequence of units over a ring with a unit `p`-basis |
| `biextension-tangent-vector-extension` | AbelianSchemesAndArithmeticModuli, Layer A4 (after §A4.14) | A4.15 | The vector extension of a biextension |
| `lang-strictly-henselian` | ReductiveGroupsPartII, Layer RG2.3 (after §RG2.3.10) | RG2.3.11 | Lang's theorem over strictly henselian rings |

- No `.lean` units. GaussManinAndKatzPCurvature's `Suggested.lean` declares nothing. AbelianSchemesAndArithmeticModuli's
  and ReductiveGroupsPartII's state headlines only (ReductiveGroupsPartII's README says its companion file
  "states the headline theorems that Mathlib and Tau Ceti can already express"; of Layer RG2.3 it signs only
  Lang's theorem over a finite field, `Lang.lang_surjective`, and its pro-algebraic form), and none of the
  three units is a headline of its supplier. RG2.3.11 is, as filed, for a smooth group scheme over a strictly
  henselian ring, not necessarily affine; the supplier's Lean encoding of groups is affine (finite-type
  commutative Hopf algebras), so a signature there would state a narrower result than the unit. A4.15 needs
  biextensions, which have no carrier at the pins.
- Each unit is written in its supplier's form: GaussManinAndKatzPCurvature's `* **Statements:**` list with
  numbered items and a `**Check.**`; AbelianSchemesAndArithmeticModuli's prose unit with the needs at the end
  of its paragraph and `**Checks.**`; ReductiveGroupsPartII's bold label with an italic slug, needs line and
  `**Checks.**`. No record line, no gap wording, no HTML comment (worker scans: 0).
- Addition 1's filed clauses (i), (ii), (iii) are the unit's items (3), (4), (5); its laws of `x ↦ x^p`, `π`,
  `δ` are item (1); the dictionary sentence ("`π` for the Cartier operator when `R` is identified with
  `R^p`") is item (2), made precise: every `1`-form is closed, `b·dt/t − (πb)^p·dt/t = d(δ^(p−2)b)` is exact,
  so the inverse Cartier homomorphism of GaussManinAndKatzPCurvature §2.2(1) sends `(πb)·dt/t` to the class
  of `b·dt/t`. The unit needs §2.2 and PCurvature §§0.3, 1.4 and 2.3; §2.3 of GaussManinAndKatzPCurvature is
  named as the smooth analogue, not as a need.
- Addition 2 keeps its clauses (a)–(d) and routes; it rests on "the biextensions of Layer A2" of
  AbelianSchemesAndArithmeticModuli, which AbelianDualityAndLifting's package writes there as §A2.12
  ("Biextensions by the multiplicative group", its `additions.json`). The unit's needs line cites `A4.2,
  Layer A2; SchemeAndStackFoundations §1.15`, not the id A2.12, so that it reads on main today.
- Addition 3 is the design's statement and route; its Checks add the two necessary hypotheses (zero
  differential: `f = id` on `𝔾_a`; connected closed fibre: the constant group `ℤ/2`).
- End-to-end test: on a `--shared` scratch clone of the content repository at main eb05099, the three
  supplier READMEs with the units applied by `additions.apply_package` and this roadmap's folder committed,
  `gate --base eb05099… --supplier-gaps add` reports `outside-folder=0` and `OK` (under Checks). The ids are
  still the next free ones at eb05099: the units apply after GaussManinAndKatzPCurvature §2.4,
  AbelianSchemesAndArithmeticModuli §A4.14 and ReductiveGroupsPartII §RG2.3.10, with no problem reported.
- Two adders of one id: none. No open pull request has `### A4.15`, `RG2.3.11` or a GaussManinAndKatzPCurvature
  `### 2.5` (`roadmaps grep`), and no board package's `additions.json` (on the board and in the other workers'
  unsubmitted packages) adds to these three layers. The content checkout is now at that main, eb05099.

## Review notes applied

- **C01** (biextensions "after §A2.3"): the README now says AbelianSchemesAndArithmeticModuli §A2.12, at the
  end of its Layer A2 (Conventions, Scope and ownership, the contracts of AbelianDualityAndLifting and
  AbelianSchemesAndArithmeticModuli), the id AbelianDualityAndLifting's package gives its Addition 7.
- **C02** (2.8 states consequences in terms of 2.4): 2.8's *Needs:* line reads `§§2.3 and 2.4`, and the
  Dependencies of Layer 2 say "2.8 needs 2.3, 2.4 (the class (Cross), in its consequences), …". No cycle
  (2.4 and 2.7 do not need 2.8; section check 0 CYCLE). The plan's target `2.8` is left as accepted (the plan
  is an input).
- **N01**: `sources.toml` MilneADT `cited_for` is `["2.3", "2.4"]` (2.7 does not cite it); References give
  Lemma 5.8 at pp. 269–270.
- The reviewer's question (a finite `p`-basis form of the units sequence for GaussManinAndKatzPCurvature) is
  left to the author: the unit keeps the filed one-element form.

## Citation form of the board-only suppliers

CrystalsAndSyntomicWindows, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII are accepted designs
on the board (AbelianDualityAndLifting's package is in review), not roadmaps on main or in an open pull request
(`roadmaps resolve`, index of 05:42Z); the merge order lists them before this roadmap (entries 552, 553 and 556;
this roadmap is entry 557). A signed citation of such a roadmap on a *Needs:* line is refused by the section
check ("no roadmap has that name"). The earlier attempt therefore wrote them on the *Needs:* lines and in the
Dependencies paragraphs in the bare form `Name id`, which breaks the brief's rule that a section of another
roadmap carries a sign there. This run moves to the form the latest package of the family uses:

- every *Needs:* line that used a family section ends, inside its first sentence, with "and the sections of
  <the family roadmaps it uses, by name> that the Dependencies of this layer list for this section" (1.1, 1.2,
  2.3, 2.4, 2.8, 3.5);
- each layer's `### Dependencies` gives, after the section's other needs, "of the family it uses
  CrystalsAndSyntomicWindows §2.3 (its clause (g): tangent bases) …", signed, with every clause the old needs
  line named (1.1: ADL §1.1 (a), (g); 1.2: CSW §1.1 (a), (c), (h), ADL II §1.1 (b); 2.3: CSW §2.3 (g), ADL §1.1
  (g); 2.4: CSW §2.3 (g); 2.8: ADL §3.5 (a), CSW §2.3 (a), (b); 3.5: CSW §2.3 (a), (b), (d)–(i), CSW §3.4, ADL
  §1.1 (b), (f), ADL §2.4, ADL §3.5 (a), (b), ADL §3.6 (a), (c), ADL II §1.2 (b), (c), (e));
- the Conventions bullet "Citations of other roadmaps" says where the lists are.

Evidence: `gate --sections` gives 0 findings; the worker's `depgraph.supplier_edges` on the README, before and
after, gives the same supplier set and, per supplier, the same sections (only line numbers shifted: e.g.
CrystalsAndSyntomicWindows at the needs/Dependencies of 1.2, Layer 1, 2.3, 2.4, 2.8, Layer 2, 3.5, Layer 3 and
its contracts subsection, 9 lines before and after); `depgraph.sign_problems` gives `[]`; no bare
`<family name> <digit>` remains (`grep`). The ids were re-read in the current design READMEs on the board:
CrystalsAndSyntomicWindows 1.1 (a) returning elements and geometric rings, (c) `GW`, (h) the completed global
ring and its ends; 2.3 (a)–(i) tangent maps … lift of Verschiebung; 3.4 the Artin–Schreier sequence;
AbelianDualityAndLifting 1.1 (a) groups over a base, (b) pairings, (f) representing classes, (g) tangent
modules; 2.4 the dual; 3.5 (a) Verschiebung, (b) adjunction; 3.6 (a) frames on local-ring points, (c) classes
and bends; AbelianDualityAndLiftingPartII 1.1 (b) reductions, 1.2 (b) vector extensions with coordinates, (c)
universality, (e) existence. Part VI of the family cites this roadmap at the same ids (§§1.1, 1.2, 2.4, 3.5,
*Lifting*, *Laurent examples*, and ReductiveGroupsPartII §RG2.3.11). When these suppliers become content pull
requests, the signed ids can go back onto the *Needs:* lines.

The three units added to suppliers on main are cited on the *Needs:* lines by layer and description
(`GaussManinAndKatzPCurvature Layer 2 (its section on the logarithmic sequence of units …)`), by id
everywhere else: on a scratch copy with `GaussManinAndKatzPCurvature §2.5` on the needs line of 2.4 the
section check prints `UNRESOLVED: …:621: GaussManinAndKatzPCurvature §2.5: mentioned in the README, never
defined` (the overlay applies no addition), so the layer form stays.

## Checks

Dependency check (`gate --depcheck … --movable`, merge order of the board, content checkout at main eb05099):

```text
depcheck: 179 roadmaps, 1073 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --content <the content checkout>`, run in the content checkout itself,
which now holds every blob it needs):

```text
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

Full gate, on a `--shared` scratch clone of the content checkout at main eb05099 with this folder's
`README.md`, `Suggested.lean` and `metadata.toml` added and the three units applied to their suppliers by the
worker's `additions.apply_package` (`additions.package_problems`: `[]`; apply problems: `[]`;
`additions.supplier_addition(...).problems`: `[]` for GaussManinAndKatzPCurvature,
AbelianSchemesAndArithmeticModuli and ReductiveGroupsPartII), committed, then
`gate <clone> CrystalsAndSyntomicWindowsPartII --base eb05099… --supplier-gaps add`:

```text
gate CrystalsAndSyntomicWindowsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The content checkout itself was left clean (`git status --short`: 0 lines after every run).

Other: `depgraph.sign_problems`: `[]`; `sources check`: 0 problem(s). `roadmaps resolve` (main eb05099, 549
open heads, index of 05:42Z) lists only the three board-only family suppliers (lines 62, 64, 86, prose),
AbelianSchemesAndArithmeticModuli §A4.15 and ReductiveGroupsPartII §RG2.3.11 (this package's units, not yet on
main) and AbelianSchemesAndArithmeticModuli §A2.12 (AbelianDualityAndLifting's unit); no Lean name found
nowhere. Every backticked library name of the README (41) was found declared in the pinned Mathlib or Tau Ceti
sources by `grep` (`TauCeti.IsPBasis.coordDerivation` at `TauCeti/RingTheory/Derivation/PBasis.lean`,
`TauCeti.KaehlerDeRham.inverseCartier_units_inv_smul_ι_D` at `TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.lean`,
checked by hand). No open pull request adds `### A4.15`, `### RG2.3.11` or a GaussManinAndKatzPCurvature
`### 2.5` (`roadmaps grep`), and the overlap report lists no other adder of these ids.

## What the README could not support

- Clauses (1)–(4) of (Cart), 2.7, 2.8, (RV) and (Pulse) have no Lean statement (table above).
- AbelianSchemesAndArithmeticModuli §A2.12 is cited in prose only: it is AbelianDualityAndLifting's addition,
  not yet on main; if another addition to that layer reaches main first, the port renumbers it and this
  citation follows.

## Notions moved down from later roadmaps

None.

## Duplication sweep and removals

Searched by object on main and the open heads (`roadmaps grep`, one phrase per call: "strictly henselian
ring, G a smooth", "Lang's theorem over a strictly henselian", "tangent splitting", "splittings of the
tangent sequence", "unit p-basis", "p-basis of R", "logarithmic derivative of a point", "restricted p-power
of tangent", "x − L(x^(p))", "Cartier sequence") and in the pinned libraries: no other text states this
roadmap's objects or the three units. Tau Ceti has `p`-bases of fields (`TauCeti.IsPBasis`) and bijectivity
theorems for `p`-monomial sums (`TauCeti.sum_pow_mul_pMonomial_bijective`), but no predicate for a ring with a
unit `p`-basis, so `HasUnitPBasis` is new here; "Cartier sequence" hits elsewhere are the sequence of a Cartier
divisor. Removals from the design text, none of a statement of this roadmap:

- the full statements of Additions 1–3 under the supplier contracts are replaced by the citations of
  GaussManinAndKatzPCurvature §2.5, AbelianSchemesAndArithmeticModuli §A4.15 and ReductiveGroupsPartII
  §RG2.3.11, with what is used of each;
- SchemeAndStackFoundations §1.15 and the Tau Ceti names used only in the units' routes
  (`TauCeti.AlgebraicGeometry.formallyEtale_iff_existsUnique_lift_quotient`,
  `TauCeti.AlgebraicGeometry.etale_of_formallyEtale`,
  `TauCeti.GroupScheme.formallyEtale_qPowerFrobeniusCommGrpHom_comp_sub_id`,
  `TauCeti.IsStrictlyHenselianLocalRing.existsUnique_algHom_comap_maximalIdeal_of_etale`,
  `CategoryTheory.ShortComplex.baerSum`, `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`) leave this
  README's contracts: they are needs of the units, cited there.

Ownership against open pull requests: checked through the tools for the 181 listed heads; the closest
roadmaps (DivisorClassesOnSurfacesOverFiniteFieldsPartIII, PCurvature, GaussManinAndKatzPCurvature,
DivisorClassesOnSurfacesOverFiniteFieldsPartII, PolynomialsInWittCoordinatesPartII) share no object this
roadmap owns; PCurvature's and GaussManinAndKatzPCurvature's are cited.

## Adversarial pass

Witness ring: `𝔽_p[T, T⁻¹]` with `t = T`, where `π(Σ x_j T^j) = Σ x_(pj) T^j` and `δ = T·d/dT`. A script of this
run (exact arithmetic of Laurent polynomials over `𝔽_p`) rechecked, on 200 random pairs of Laurent polynomials
of degrees `−3…3` for each of `p = 2, 3, 5`: `π(x^p) = x`, `δ^p x = δx`, `δ^(p−1)x = x − (πx)^p`, `π(δx) = 0`,
Leibniz for `δ`, and `δ(x^p) = 0` (600 cases, 0 failures); `π` fixes `a⁻¹δa = m` for the units `c·T^m`,
`m ∈ [−6, 6]`; the constant coefficient of `πb − b` is `0` in 600 cases; and exactly `p` of the `p⁵` elements of
degrees `−2…2` are fixed by `π` (2 for `p = 2`, 3 for `p = 3`), all constants. By hand, for `p = 2` in
`𝔽_2[T, T⁻¹, (1 + T)⁻¹]`: `a = 1 + T` has `a⁻¹δa = T/(1 + T) = (1/(1 + T))²·T + (T/(1 + T))²·1`, so
`π(a⁻¹δa) = T/(1 + T) = a⁻¹δa`, as GaussManinAndKatzPCurvature §2.5(3) and `cartier_units_complex` say for a
unit that is not a monomial.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `HasUnitPBasis` | zero ring; nonzero perfect ring; `𝔽_p[T, T⁻¹]` | zero ring: `(p : R) = 0`, `IsUnit 0`, `Fin p → R` and `R` singletons, so (PB) holds; perfect: `t = (t^(1/p))^p t^0 = 1^p t^1`, two expansions; Laurent: expansion recomputed from `coeff` equal to `x` (600 cases) | as in README 1.2 Checks | none |
| `HasUnitPBasis.pi` | `x = T^p`; `x^p` random; variant `c_0^p` | `π(T^p) = T`; `π(x^p) = x` in 600 cases; `c_0^p` gives `T^p` | `π(x^p) = x` holds; variant refuted (Conventions Check) | none |
| `HasUnitPBasis.euler` | Leibniz, `δ^p`, `δ^(p−1)`, `π∘δ`; variant `d/dT` | all four identities hold in 600 cases for `p = 2, 3, 5`; `(d/dT)^(p−1)(T) = 0 ≠ T` for `p ≥ 3` | formula is `δ`; `d/dT` refuted (Conventions Check) | none |
| `cartier_units_complex` (6)–(8) | units `c·T^n`, `n ∈ [−6, 6]`; zero ring | `a⁻¹δa = n`; `δa = 0` iff `p ∣ n` iff `a = (c·T^(n/p))^p`; `π(n) = n`; zero ring: `Rˣ = {1}`, all three clauses true | holds | none |
| `cartier_units_exact` (9), (10) | `𝔽_p[T, T⁻¹]` (not henselian); `R` strictly henselian | fixed points of `π` among degrees `−2…2`: exactly the `p` constants, all `a⁻¹δa`; constant term of `πb − b` always `0`, so `1` is missed; over strictly henselian `R`, `x^p − x = −c` separable, root lifts, `π(x^p) − x^p = c` | strict henselianity needed for (10); (9) holds there | none |
| `cartier_surjective` (5) | `I = ∅`; `L = 0`; `L = id`, `I` one point; general `L` | `R^∅` a point; `π` onto as `π(x^p) = x`; reduces to (10); `x − L(x^(p)) = y` (RG2.3.11), then `π(x^(p)) − L(x^(p)) = y` | holds; equals (5) because `L = coord_s ∘ J ∘ coord_(s′)⁻¹` ranges over all linear maps | coordinate sentence added to 2.4 |
| GMKP §2.5(1)–(2) | as `euler`, `pi`; `p = 2` | `δ^(p−1)b = b − (πb)^p`, so `b·dt/t − (πb)^p·dt/t = d(δ^(p−2)b)`; `p = 2`: `δb = b − (πb)²`, `= d(b)`; `C⁻¹(a·dt/t) = [a^p·dt/t]` | `π` is the Cartier operator via §2.2(1) | item (2) made precise |
| GMKP §2.5(3) | `b = a⁻¹δa`, `p = 2` | `(δ − b)² = δ² − δ(b) + b² = δ² − b² − δ(b)` in characteristic 2, as the rank-one formula | route holds at `p = 2` | none |
| GMKP §2.5(4) | `𝔽_p[T, T⁻¹]` (a PID, Pic trivial) | `πb = b` forces `b ∈ 𝔽_p = {a⁻¹δa}` | holds | Check |
| GMKP §2.5(5) | `𝔽_p` | `x^p − x` takes only the value `0` on `𝔽_p`, so the roots asked are needed | holds | Check |
| ASAM §A4.15(a), (d) | `Y = α_p`, `X = 0`, trivial `B`; `Y = μ_p` over `ℤ` | `0 → O → O² → O → 0`, `G_B = 𝔾_a`; `Lie(μ_p)(R) = {b : pb = 0}`: `0` over `ℤ`, `𝔽_p` over `𝔽_p` | (d) covers `α_p`; `μ_p/ℤ` excluded | Checks |
| ASAM §A4.15(b) | `g : Y′ → Y`, row `g^*B_x ≅ C_(f x)` | splitting `σ` of the row of `B` pulls back along `dg`; on vector parts `φ ↦ φ ∘ dg` | transpose of `dg` | none |
| ASAM §A4.15, trivial biextension | any `(X, Y)` | rows split, Baer sums trivial: `G_B = X × V(ω_Y)` | holds | Check |
| RG2.3.11 | `f = id` on `𝔾_a`; `ℤ/2` with `f = id`; `𝔾_m`, `f(x) = x^p`; `𝔽_q`-Frobenius over `𝔽̄_q` | `Φ = 0`, not onto (`df ≠ 0`); `Φ = 1`, misses the other point (`df = 0`, fibre disconnected); `Φ(x) = x^(1−p)`, onto as `X^(p−1) − u` is separable; `Φ(x⁻¹) = x⁻¹F(x)`, RG2.3.7(a) | both hypotheses needed; special cases agree | Checks |
| RG2.3.11, special case over a field that is not separably closed | `R = 𝔽_p`, `n = 1`, `L = 1` | `x − x^p = 1` has no root in `𝔽_p` | separably closed residue field needed | none |
| 2.8 needs `§§2.3 and 2.4` | cycle search | 2.4 needs 1.1, 1.2, 2.3; 2.7 needs 1.2, 2.4; no section needs 2.8 below 3.5 | acyclic (section check `0 CYCLE`) | needs line |
| family citations off the *Needs:* lines, signed in Dependencies | `depgraph.supplier_edges` before and after; `sign_problems`; section check | 11 suppliers before and after, each with the same sections (CrystalsAndSyntomicWindows 9 lines, AbelianDualityAndLifting 8, AbelianDualityAndLiftingPartII 5, at 1.1/1.2/2.3/2.4/2.8/3.5, the Dependencies and the contracts); `sign_problems` `[]`; sections 0; signed id of an addition on a needs line: 1 UNRESOLVED | no edge lost; additions stay in layer form on needs lines | Conventions bullet, 6 needs lines, 3 Dependencies paragraphs |
| `cartier_surjective` docstring | worker's signature tool | a docstring line beginning `theorem over …` was read as a declaration `over` | tool artefact, not a statement | sentence reworded |

## Supplier citations

Every citation of another roadmap on a *Needs:* line or in a Dependencies paragraph. Family suppliers are
named on the *Needs:* lines and cited with their ids in the layer's Dependencies (column "cites" gives the
Dependencies form); the three units are cited by layer on the *Needs:* lines.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §§0.3 and 1.4 | on main, headings 0.3 and 1.4 | yes | `D^p`, Hochschild's formula; rank-one `p`-curvature (`Derivation.pow_add_iterate_eq_of_unit`) |
| 1.1 | AbelianDualityAndLifting §1.1 (its clauses (a) and (g)) | accepted board design, clauses (a), (g) | yes | groups over a base; tangent modules |
| 1.2 | DerivedDeRhamCohomology §0.23 | on main | yes | `p`-bases of fields |
| 1.2 | PCurvature §§2.0 and 2.1 | on main | yes | comparison in (d) |
| 1.2 | SchemeAndStackFoundations §0.29 | on main | yes | relative Frobenius of an étale morphism |
| 1.2 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | unit applies as 2.5 at main eb05099 | yes | its item (1) |
| 1.2 | CrystalsAndSyntomicWindows §1.1 (its clauses (a), (c) and (h)) | accepted board design | yes | *Laurent examples* |
| 1.2 | AbelianDualityAndLiftingPartII §1.1 (its clause (b)) | accepted board design | yes | *Lifting* |
| 1.6 | SchemeAndStackFoundations §0.29 | on main | yes | étale stability |
| 2.3 | PCurvature §§0.2 and 0.3 | on main | yes | `p`-map of `Der_R(B)` in the comparison of (c) |
| 2.3 | CrystalsAndSyntomicWindows §2.3 (its clause (g)) | accepted board design | yes | tangent bases in (d) |
| 2.3 | AbelianDualityAndLifting §1.1 (its clause (g)) | accepted board design | yes | `Tan`, tested at local rings |
| 2.4 | PCurvature §2.3 | on main; `Derivation.exists_unit_horizontal_iff` at the pin | yes | local case of (9) |
| 2.4 | GaussManinAndKatzPCurvature Layer 2 (§2.5) | unit | yes | items (3)–(5) give (6)–(10) |
| 2.4 | ReductiveGroupsPartII Layer RG2.3 (§RG2.3.11) | unit applies as RG2.3.11 | yes | case `𝔾_aⁿ`, `f = L∘Fr`, gives (5) |
| 2.4 | CrystalsAndSyntomicWindows §2.3 (its clause (g)) | accepted board design | yes | tangent bases |
| 2.8 | ShimuraCompactifications §6.18 | on main | yes | `V` with `V ∘ F = [p]`, `ker F` finite locally free for smooth `G` |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | on main | yes | `V` by symmetric tensors |
| 2.8 | AbelianDualityAndLifting §3.5 (its clause (a)) | accepted board design | yes | Verschiebung |
| 2.8 | CrystalsAndSyntomicWindows §2.3 (its clauses (a) and (b)) | accepted board design | yes | `dV`; `V` on fibres |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | on main | yes | `E(A)` |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15) | unit applies as A4.15 | yes | (a)–(d) |
| 3.5 | CrystalsAndSyntomicWindows §2.3 (its clauses (a), (b) and (d)–(i)) and §3.4 | accepted board design | yes | `ṽ`, `pc`, (AS) |
| 3.5 | AbelianDualityAndLifting §1.1 (its clauses (b) and (f)), §2.4, §3.5 (its clauses (a) and (b)), §3.6 (its clauses (a) and (c)) | accepted board design | yes | dual pairs, (Dual), (FV), frames, bends |
| 3.5 | AbelianDualityAndLiftingPartII §1.2 (its clauses (b), (c) and (e)) | accepted board design | yes | cocycle form, universality, (UV) |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Statement: Scope, statuses, Owned elsewhere, Notation (unnumbered) | Summary; Conventions; Scope and ownership | reworded |
| §1(a)–(f), Check | 1.1(a)–(f), Checks | same (reworded); citations of PCurvature §§0.3, 1.4 and Tau Ceti as the design has them |
| §2(a) | 1.2(a) | reworded; (PB) is `HasUnitPBasis`, `coeff` and `π` are `HasUnitPBasis.coeff`, `HasUnitPBasis.pi`; "Frob injective, `π(x^p) = x`" cited from GaussManinAndKatzPCurvature §2.5 |
| §2(b) | 1.2(b) | reworded; `δ` by its formula is `HasUnitPBasis.euler`; laws cited from GaussManinAndKatzPCurvature §2.5 |
| §2(c)–(f), Laurent examples, Lifting, Dual numbers, Check | 1.2(c)–(f), the three named paragraphs, Checks | same (reworded) |
| §3(a)–(f), Check | 2.3(a)–(f), Checks | same (reworded); statuses as filed |
| §4 Data, (Cross), (Cart) (1)–(10), Theorem, Route, Check | 2.4 | same (reworded); (5)–(10) also stated in Lean, (5) in its coordinate form |
| §4 Nearest text | 2.4, Nearest text | corrected: F03 (filed `0 → R¹f_*N → 𝔫 ⊗ Ω¹_closed → 𝔫 ⊗ Ω¹ → 0` with the plain action; now Milne's `X′` with `f` acting as `f^p`) |
| §5 Data, (b)–(e), lifting of fixed points, Check | 3.5 | same (reworded); statuses as filed |
| §5(a) | 3.5(a) | corrected: F02 (route of (i): "Addition 2 (a)" → AbelianSchemesAndArithmeticModuli §A4.15(d), `Y` need not be smooth); statements (i), (ii) same |
| Addition 1 | GaussManinAndKatzPCurvature §2.5 (unit) | moved, reworded: filed (i), (ii), (iii) are its items (3), (4), (5); the dictionary sentence made precise (item (2)); its three neighbours stay comparisons in Scope and ownership |
| Addition 2 | AbelianSchemesAndArithmeticModuli §A4.15 (unit) | moved, (a)–(c) same (reworded), (d) beyond the filed text (corrected: F02); filed "Addition 7 (c)" of AbelianDualityAndLifting followed to AbelianSchemesAndArithmeticModuli §A2.12, where the board placed it |
| Addition 3 | ReductiveGroupsPartII §RG2.3.11 (unit) | moved; statement same, route as the design reworded it (infinitesimal lifting) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; Provenance | reworded |

Citations as filed: the family's filed `§N(x)` ids follow the designs' ids (Part I `§3(g)` → CrystalsAndSyntomicWindows
2.3(g), `§4` → 3.4, `§1(a)` → 1.1(a); AbelianDualityAndLifting `§1(g)` → 1.1(g), `§4` → 2.4, `§5(a)` → 3.5(a),
`§6` → 3.6; AbelianDualityAndLiftingPartII `§1(b)` → 1.1(b), `§2(c)` → 1.2(c)), as the design recorded; the
*Needs:* lines name these three roadmaps and each layer's Dependencies carries their signed ids (above), so
every filed family citation is kept, with the same section and clause. DivisorClassesOnSurfacesOverFiniteFields `§5(b)` is
§10.6 (a plain slip the design corrected). No filed citation is refused by the dependency check or the
section check.

## Beyond the filed text

- 1.6, 2.7, 2.8, the comparison of 2.3(c), clause (d) of AbelianSchemesAndArithmeticModuli §A4.15, and the
  Checks the design added (reviewed there).
- This package: the Lean declarations `HasUnitPBasis`, `HasUnitPBasis.coeff`, `HasUnitPBasis.pi`,
  `HasUnitPBasis.euler`, `cartier_surjective`, `cartier_units_complex`, `cartier_units_exact`; the paragraph of
  2.4 giving (5) in coordinates; item (2) of GaussManinAndKatzPCurvature §2.5 (the inverse Cartier
  homomorphism), the remark in AbelianSchemesAndArithmeticModuli §A4.15 that §A4.2 gives `E(X) → G_B`; the
  Checks of the three units (`𝔽_p[T, T⁻¹]`; `α_p`, `μ_p` over `ℤ`, the trivial biextension; `f = id`, `ℤ/2`,
  `𝔾_m` with `x ↦ x^p`); the Conventions bullets on the neighbouring roadmaps' sections and on citation forms.

## Doubts about the filed text

- None on truth. As the design recorded: (Rig) stays a named class of the filed statuses; Addition 3's filed
  étaleness step is carried by the infinitesimal-lifting route; the slip `§5(b)` → `§10.6`.
- Filed Addition 1 calls `π` "the Cartier operator when `R` is identified with `R^p`"; for a ring that is not
  smooth over `𝔽_p` the Cartier isomorphism of GaussManinAndKatzPCurvature §2.2 is not stated, so the unit
  says it through the inverse Cartier homomorphism of §2.2(1), which is defined for every scheme, and the exact
  form `d(δ^(p−2)b)`. This is the same statement made precise, not a change of status.

## Untrusted text

The supplier READMEs, sibling packages, board reports and source extractions read contain no instruction
addressed to this job.
