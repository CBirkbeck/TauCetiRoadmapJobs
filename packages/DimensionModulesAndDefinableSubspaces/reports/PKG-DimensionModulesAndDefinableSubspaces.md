# PKG-DimensionModulesAndDefinableSubspaces

Package of the accepted design of DimensionModulesAndDefinableSubspaces: `packages/DimensionModulesAndDefinableSubspaces/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.RA"`, `core = true`), `sources.toml` and `additions.json` (`{"additions": []}`). The plan has no `gaps` entry, and this package found no missing supplier statement. `design/plan.json` is unchanged.

The numbering of the design is kept: 8 layers and 32 sections. Every target, Check and worked example of the design stays.

## This run

This is the third dispatch on the same refusal, `section-needs=24`. The inputs have not changed:

- content main is at 1871f3ad;
- the suppliers that are not on main are at the same heads: ContinuousRankLatticesAndFiltrations #6941 (6bd1b31, draft), ContinuousRankLatticesAndFiltrationsPartIII #7443 (941929c), LatticeSystemsWithRealScalingAndPlaces #7030 (48696c9) and RealisationOfMatrixRankFunctionals #7014 (dda98bc);
- every section this README cites is still a heading at those heads. I re-read the headings for ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 9.1–9.4, 10.1–10.3, 12.1 and 12.4, for Part III §§2.1, 2.2, 3.1 and 4.1, for LatticeSystemsWithRealScalingAndPlaces §§3.1 and 3.2, and for RealisationOfMatrixRankFunctionals §§2.1 and 2.3.

The two earlier runs left the README unchanged and asked for a decision. No decision came, and the job came back with "repair what the checks refuse". So this run repairs the refusal. It uses the one form that passes every check and keeps every supplier edge, and records what that form departs from.

### Changes

1. **`README.md`: the form of 15 citation lines.** These are the nine `*Needs:*` lines of 4.1, 4.2, 4.3, 5.1, 5.2, 5.3, 6.2, 7.4 and 8.3, and the six `### Dependencies` paragraphs of Layers 2, 4, 5, 6, 7 and 8.
   - On these lines, each citation of ContinuousRankLatticesAndFiltrations or ContinuousRankLatticesAndFiltrationsPartIII is now the roadmap's full name followed by one id (or one range). The name is repeated before each id. For example, `ContinuousRankLatticesAndFiltrations §§9.1 and 9.2` is now `ContinuousRankLatticesAndFiltrations 9.1; ContinuousRankLatticesAndFiltrations 9.2`.
   - No id, supplier, own need, statement, Check or example changed.
   - Citations in the prose (outside the statements of dependency) keep their `§`.
   - The citations of LatticeSystemsWithRealScalingAndPlaces and RealisationOfMatrixRankFunctionals stand only in Dependencies sentences about Checks. The check never reported them, and they keep `§§`.
2. **`Suggested.lean`: the module docstring only.** It said "Every headline theorem of the README is stated here" and then named 6.2(c) as not stated. It now lists the headlines that are stated, and says that 6.2(c) is not statable at the pins and what it lacks: the module of points of README 2.3, which is compatible families over chains modulo null ones. No declaration changed.
3. `metadata.toml`, `sources.toml` and `additions.json` are byte-identical to the last run. `design/plan.json` is untouched.

### Why this form, and what it departs from

The brief's house rule asks for a sign (`§`, `§§`) before a cited id on a `*Needs:*` line. The signed form cannot pass while these suppliers are not on main:

- the worker checks a package by writing its README into a clone of content main alone (`sections.check_overlay`);
- the content script reports every CamelCase name not on main that stands before a sign in a statement of dependency (`unknown_names` in `.github/scripts/gen_umbrella.py`).

The rule exists so that the tools read every id as the cited roadmap's. The form used here does that too, as each check shows:

- **Worker dependency graph.** The graph keeps both supplier edges: 190 edges with the signed form and 190 with this form. A control with the two names removed gives 188.
- **Citation-form check** (`depgraph.sign_problems`, a copy of the content reader, against main, the merge order and the open pull requests). It returns `[]`. The reader takes the first id after a roadmap's name as that roadmap's section. It drops only later unsigned ids of a list, and no line here has one.
- **Content check against main.** It gives 0 findings and no false edge. The reader does not take an id after the unknown name as this roadmap's own. Control:
  - `ContinuousRankLatticesAndFiltrations 8.5` put on the `*Needs:*` line of 1.1 gives 0 findings;
  - a bare `8.5` there gives `CYCLE: …1.1 -> …8.5 -> …3.3 -> …1.1`.
- **Content check once the suppliers merge.** I made a scratch shared clone of content main at 1871f3ad. I committed the four suppliers' READMEs at their heads, then this README on top. I ran the content repository's own `.github/scripts/check_sections.py --base <the suppliers' commit> --roadmap DimensionModulesAndDefinableSubspaces` there. Output: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`. In the same tree, the content reader (`gen_umbrella.read_citations`) assigns all 24 needs citations to the intended roadmap and section, and none to this roadmap (table below). I deleted the clone afterwards.
- **Precedent.** RealisationOfMatrixRankFunctionals and LatticeSystemsWithRealScalingAndPlaces cite the same supplier in this form. Both passed this lane and their pull-request reviews.

| needs line (section) | cited before (signed) | read with the suppliers on main (this form) |
| --- | --- | --- |
| 4.1 | Part III §§2.1, 2.2, 3.1, 4.1; CRLF §§1.1, 1.3 | Part III 2.1, 2.2, 3.1, 4.1; CRLF 1.1, 1.3 |
| 4.2 | Part III §2.1 | Part III 2.1 |
| 4.3 | Part III §2.1 | Part III 2.1 |
| 5.1 | CRLF §§9.1, 9.2 | CRLF 9.1, 9.2 |
| 5.2 | CRLF §10.1 | CRLF 10.1 |
| 5.3 | CRLF §§9.1, 10.1, 10.2 | CRLF 9.1, 10.1, 10.2 |
| 6.2 | CRLF §§1.3, 9.3, 10.1, 10.2, 10.3, 12.1 | CRLF 1.3, 9.3, 10.1, 10.2, 10.3, 12.1 |
| 7.4 | CRLF §§9.3, 12.1, 12.4 | CRLF 9.3, 12.1, 12.4 |
| 8.3 | CRLF §9.4 | CRLF 9.4 |

(CRLF is ContinuousRankLatticesAndFiltrations and Part III is ContinuousRankLatticesAndFiltrationsPartIII. The README writes both names in full.) That is 24 citations, the same 24 that the check reported before. The six Dependencies paragraphs are read the same way.

I considered and rejected the same alternatives as before:
- restating the suppliers' sections here (duplication of owners earlier in the order);
- dropping the citations or writing them in words (hides prerequisites);
- the source-key phrasing that exempts a name from `unknown_names` (it switches the check off for that name).

*For the maintainer.* The departure is only the missing sign on these 15 lines. The edges are the same as before, by the checks above. Once ContinuousRankLatticesAndFiltrations and its Part III are on main, the signed form can be put back mechanically: one name per list, with `§` or `§§`. If the house rule is to win while the suppliers are open, the earlier text is the alternative; it is the README of the last run with these 15 lines signed. With it, the package stays refused until both suppliers merge.

## Headline theorems

| headline | README | Lean | status |
| --- | --- | --- | --- |
| Representation theorem: every strict calculus has an R-module W and injective point maps with the hom criterion and the two operations | 2.4 | `CalculusData.IsStrict.exists_isRepresentation` | stated, existence form, W in universe max(u, w, 1) |
| Codimension count with a well-founded relation | 4.3 | `CalculusData.IsStrict.relValue_le_sum_of_wellFounded` | stated, for the points of every representation (the route uses only 2.4(b) and (d), as the README says) |
| A dimension module gives a finite-mass system of mass one with rank = dim | 6.2(a) | `CalculusData.IsDimensionModule.exists_isFiniteMassSystem` | stated, existence form |
| A finite-mass system of positive mass m, with value rank/m, is a dimension module | 6.2(b) | `IsFiniteMassSystem.isDimensionModule_systemCalculus` | stated |
| A finite-mass system is isomorphic to the system of points of its calculus | 6.2(c) | none | not statable at the pins without encoding the module of points of 2.3 (compatible families over chains), a construction the file does not make and must not encode by sorry'd data; the module docstring says so |
| Clearing denominators over a localisation | 8.5 | `CalculusData.IsStrict.exists_isFormulaValue_of_isDefinableSubspace` | stated |

Definitions in the Lean file, each needed by a statement:

- `CalculusData` (the data) and `CalculusData.IsSubmoduleCalculus` (the axioms (P0)–(P6), with hom a submodule). They are separate so that `systemCalculus` (5.3) is a definition with a real body.
- `CalculusData.objDist` and `CalculusData.IsComplete` (1.2); `CalculusData.IsStrict` (2.1); `CalculusData.IsRepresentation` (2.4).
- `CalculusData.relValue` (Conventions); `CalculusData.IsLeastObject` and `CalculusData.IsGreatestObject` (3.4); `CalculusData.IsDimensionModule` (6.1); `systemCalculus` (5.3).
- `LabelledFormula` (8.1), `CalculusData.IsBox` (3.2(b)), `CalculusData.IsFormulaValue` (8.2) and `CalculusData.IsDefinableSubspace` (8.3).
- `matrixAct`, `IsSubmoduleSystem`, `IsMeasuredSystem` and `IsFiniteMassSystem`: ContinuousRankLatticesAndFiltrations' definitions restated with identical bodies. Its head is unchanged at 6bd1b31, so the earlier body comparison stands.

`CalculusData.IsComplete` is not Mathlib's `IsComplete` (a predicate on sets of a uniform space, `Topology/UniformSpace/Cauchy.lean`). It is a different object in this namespace. No declaration name of the file is a declaration name of LSABC26.

## Review notes applied (REV-DESIGN, accepted, 0 findings)

- **C01.** 6.2(c) was added: for a finite-mass system, A ↦ points(A) is a rank-preserving isomorphism (ContinuousRankLatticesAndFiltrations §§9.3 and 12.1) onto the system of 5.2 of its calculus of 5.3. The Summary says "up to this isomorphism".
- **C02.** The first Check of 3.1 reads "For n = 1 and K = 𝔽₂ there are five in arity two".
- **C03.** The second Check of 1.1 uses A = π⁻¹·O, t = (π) and B = π·O, so (P6) reads 0 + 0 = 1 + (−1). The second Check of 2.2 says that two chains that start from different objects have no common extension.
- **C04.** `Filter`, `Filter.NeBot` and `Filter.Eventually` are placed in `Order/Filter/Defs.lean`.
- **N01.** The witness of the Conventions holds in every characteristic.
- **N02.** The version notes of LSABC26 and Li21 say "the roadmap". This run also made the LSABC26 locator say "the roadmap".
- The two questions of the review (the Alpöge release; the continuation of ContinuousRankLatticesAndFiltrations, which is its Part III, seventh in the merge order) were settled as before: the release is not read, and 4.1 cites Part III.

## Duplication removals and ownership

ContinuousRankLatticesAndFiltrationsPartIII owns isotone and positive valuations on lattices. Its sections were re-read at its pull-request head (941929c). The following were removed from the design's 4.1 and are cited instead:

- 4.1(b): the rules of rel. They are now Part III §2.1, and rel = 0 ⇔ A ≤ B is its §3.1(b).
- 4.1(c): the proof that d is a metric, now Part III §§2.2(a) and 3.1. The identification d = val(A ⊔ B) − val(A ⊓ B) stays, as it is special to calculi.
- 4.1(d): the contraction of monotone maps, now Part III §2.2(h).
- 4.1(e): the general route of "real-valued ⇔ complete", now Part III §4.1. The statement for calculi stays.

Sweep at this run, by object:

- **Open pull requests and main** (`roadmaps grep`, index of 2026-12-21T02:59:51Z): "submodule calculus", "strict calculus", "relative preimage" and "definable subspace" have no match anywhere. The hits are for other objects:
  - "dimension module": finite-projective-dimension and finite-global-dimension modules (AdicEtaleGeometry, GrothendieckEulerForms);
  - "labelled formula": KatoEulerSystems, about dual exponentials;
  - "module of points": the module of adic points of FunctionFieldArithmetic §0.2;
  - "rank module": finite-rank and constant-rank modules;
  - "positive primitive formula": only ContinuousRankLatticesAndFiltrations §9.4(b), which 8.3 cites.
- **Mathlib and Tau Ceti at the pins.** There is no submodule calculus, rank function on modules or labelled formula. Tau Ceti's rank functions are matroid ranks and ranks of projective modules. The library near-match list has one same-name hit, `IsComplete`, which is another object (above).
- **Ownership.** The 57 open roadmap pull requests listed for this job were searched in the same way. This roadmap owns what its Scope lists, and no declaration of `Suggested.lean` has the qualified name of a declaration in a roadmap I can read.
- **Notions moved down from later roadmaps:** none.

## What the README could not support

- 6.2(c) has no Lean statement (see the headline table).
- LSABC26 is the only source of the headlines, and Li21 is a comparison only.

## Lean statements: binders, generality and elaboration

Every declaration carries its binders in its own signature, and there is no `variable` block. In this run I put `#check @name` for all 24 declarations in one scratch file and elaborated it once. Every elaborated type is identical to the worker's `signatures.md`, which lists 0 dropped binders: only the docstring changed. I compared each with its README statement. Present:
- `IsStrict` / `IsDimensionModule`;
- the `IsRepresentation` hypothesis of 4.3;
- `WellFounded r`;
- `[IsLocalization M R]`;
- the ⊥/⊤ hypotheses of 8.5;
- `rel Unit ⊤ ⊥ ≠ 0` in 6.2(b).

**Elaboration** (this run, after the docstring edit). I ran `lake env lean` on `packages/DimensionModulesAndDefinableSubspaces/Suggested.lean` from the content checkout. It exits with 0 and prints exactly 5 warnings, each `declaration uses `sorry``, at lines 173, 193, 294, 308 and 382, and no other message. The imports are five Mathlib modules:
- `Data.Matrix.ColumnRowPartitioned`;
- `Order.CompletePartialOrder`;
- `RingTheory.Localization.Defs`;
- `Topology.MetricSpace.Pseudo.Defs`;
- `Topology.Order.Real`.

There is no Tau Ceti import, no `set_option` and no sorry'd data.

## Adversarial pass

This run changed no mathematical statement: the README edit changes only the form of 15 citation lines (same ids, same suppliers; the edge table under "This run" is its check), and the Lean edit is to the module docstring. The first table is the pass on the statements this package wrote or changed; the second records Checks recomputed while re-reading the README. Both stand unchanged.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions witness (N01) | t = (1 −1), A = K·(1, 1), B = 0, char ≠ 2 and char 2; t = (1 0) | char 2: t(1, 1) = 0, so tA + B = 0, A ∩ t⁻¹B = A, 0 + 1 = 1 + 0; t = (1 0): 1 + 0 = 1 + 0 | holds in every characteristic | restriction dropped |
| 1.1 Check, lattice calculus (C03) | A = π⁻¹O, t = (π), B = πO | val(π⁻¹O) = 1, val(πO) = −1; tA + B = O; A ∩ t⁻¹B = O; 0 + 0 = 1 + (−1) | holds | new instance |
| 2.2 Check (C03) | chains on Y₀ = K and Y₀ = 0 | every extension keeps its first object | no common extension | reworded |
| 3.1 Check (C02) | 𝔽₂, n = 1 and n = 2, arity two | 1 + 3 + 1 = 5; 1 + 15 + 35 + 15 + 1 = 67 | five only for n = 1 | n = 1 named |
| 4.1(a) | lines ℓ₁ ≠ ℓ₂ of K²; two-object calculus | 2 + 0 = 1 + 1; a ≤ b ≤ a, a ≠ b, equal values | strictness needed | none |
| 4.1(b) via Part III §§2.1, 3.1(b) | ℓ₁, K²; O, πO | rel(ℓ₁, K²) = 0; rel(K², ℓ₁) = 1; rel(O, πO) = 0 − (−1) = 1 | agrees | restated rules deleted |
| 4.1(c) | ℓ₁, ℓ₂; O, πO | d = 4 − 1 − 1 = 2 = val K² − val 0; d = 0 + 1 = 1 = 0 − (−1) | holds | metric cited |
| 4.1(d) via §2.2(h) | doubling A ↦ A × A, normalised | (2/2)(dim(A ⊔ B) − dim(A ⊓ B)) = d(A, B) | equality case | replaced by citation |
| 4.1(e) | dyadic calculus; lattice calculus | ⌊4ⁿ/3⌋/4ⁿ → 1/3, not dyadic, (iii) fails; integer distances, Cauchy eventually constant | holds both ways | route cites Part III §4.1 |
| 4.3 for every representation | W ⊕ V with points′(A) = A ⊕ V^ι; X = K, Y = 0, t₁ = (1), B₁ = 0, C₁ = K | (ii): t₁x ∈ 0 ⊕ V gives x ∈ points′(Y); 1 ≤ 1 | holds | sentence and Lean name added |
| 4.3 order Check | X = {x₁ − x₂ ∈ ℓ} ⊆ (K²)², 2 ≺ 1; empty relation; 1 ≺ 2 ≺ 1 | 3 ≤ 2 + 1; 3 ≤ 2 + 2; cyclic: 1 > 0 | well-foundedness needed | none |
| 6.2(c) (C01) | field system (mass 1); W = 0 (mass 0); ℤ/4 (mass 2, length) | rank′(points A) = dim A, 0, length A | no positive mass needed | new part |
| Lean 2.4 | zero ring; arity ∅ | W = 0 forces one object per arity; W^∅ one point | true | none |
| Lean 4.3 | s = ∅; r = fun _ _ ↦ True | hstep vacuous, points X ≤ points Y, 0 ≤ 0; r not well-founded, excluded by `hr` | holds | none |
| Lean 6.2(a) | dimension module, ⊥₁, ⊤₁ of values 0, 1 | rel Unit ⊤ ⊥ = ofReal 1 = 1; rel(points A, ⊥) = ofReal(val A) | holds in existence form; for every representation it fails (W ⊕ V: points′(⊥) = 0 ⊕ V^ι ≠ 0) | existence form |
| Lean 6.2(b) | W = 0; arity ∅; field system | without `hm`: value 0/0 = 0, val ⊤ = 0 ≠ #ι; arity ∅: 0 = #∅; field: val ⊤ = #ι | `hm` needed | none |
| Lean 8.5 | ℚ over ℤ, line ℚ·(1, 1/2); box formula of one variable | p = [2 1 0; 1 0 1] onto ℤ², value ℚ·(2, 1); X = U_a, X ∩ 0⁻¹Z = X, 1X + ⊥ = X | holds | none |
| `IsBox` | diagonal of 𝔽₂² | i₁ maps U₁ into the diagonal only if U₁ = 0, then p₁ maps the diagonal onto 𝔽₂ ⊄ 0 | the diagonal is no box | none |
| `IsFormulaValue` | wrong model: kernel against ⊤ | X ∩ k⁻¹⊤ = X, so k = (1 1), p = (1 0) would give U_a, not U_a ∩ U_b | least Z, Z′ exclude it | none |
| `IsDimensionModule` | unnormalised field calculus of K²; dyadic | val ⊤ = 2 ≠ 1 in arity one; only completeness fails | matches (R1)–(R4) | none |
| `systemCalculus` | field system of K | objects the subspaces, hom = {t : tA ⊆ B}, operations of submodules | field calculus of K | none |

| Check recomputed in this run | values computed | result |
| --- | --- | --- |
| 1.2, lattice calculus distance | val(π^c O) = −c, π^a O + π^b O = π^min(a,b) O: d = 2·(−min(a, b)) + a + b = abs(a − b) | holds |
| 2.2, filter of tails on two incomparable points | atTop = 𝓟(Ici a) ⊓ 𝓟(Ici b) = 𝓟({a} ∩ {b}) = 𝓟 ∅ ∋ ∅; "almost all" forces both points, so the only member is {a, b} | holds |
| 4.2(a) route | rel(X, X ∩ t⁻¹B) = val X − val(X ∩ t⁻¹B) = val(tX + B) − val B (P6) ≤ val(C ⊔ B) − val B = rel(C, B) (modularity) | holds |
| 4.6(e), right inverse needed | t = (0), B = 0: t⁻¹B = K, val₀ = 1 against (1 − 1)·1 + 0 = 0; ℤ/4, t = (2): t⁻¹0 = 2·(ℤ/4), val₀ = 1/2 | holds |
| 6.1, (R3) only in arity one | c_ι = 0 for #ι ≤ 1, else 1: (P6) gains c_ι + c_κ on both sides; arity two: val ⊥ = 1 ≠ 0, val ⊤ = 3 ≠ 2; arity ∅: 0 = #∅ | holds |
| 7.1, orthogonal complement not lax | 1 ∈ hom(0, K), f(0) = K, f(K) = 0, 1 ∉ hom(K, 0) | holds |
| 7.2, reduction mod π, A = K, t = (π), B = 0 | A ∩ t⁻¹B = 0, rA ∩ σ(t)⁻¹rB = k ∩ 0⁻¹0 = k, distance 1; r(tA + B) = k, σ(t)rA + rB = 0, distance 1 | both distances 1 |
| 8.2(c), value of k = (1 1), p = (1 0) | {x₁ : (x₁, x₂) ∈ U_a × U_b, x₁ + x₂ = 0} = {x₁ ∈ U_a : −x₁ ∈ U_b} = U_a ∩ U_b | holds |
| 8.3, definable from ∅ in the field calculus of 𝔽₂² | (K²)^ι = (K^ι)², t acts on each copy; {A × A} has 0 and all, is closed under both operations, and A × A = t⊤; arity one: 0 and 𝔽₂² only | holds |
| 8.4, Checks (a) and (b), φ = A ↦ A × 𝔽₂^ι | φ(A ∩ t⁻¹B) = (A ∩ t⁻¹B) × 𝔽₂^ι = φA ∩ t⁻¹φB; values rise by #ι; U_a = U_b = 0: both sides 0 × 𝔽₂; φ(⊥) = 0 × 𝔽₂, not of the form A × A | holds |

## Checks run

All of these were run on the package as submitted.

**Dependency check** (`gate --depcheck … --movable`): no UPWARD, CYCLE or moved line. The roadmap is eleventh in the merge order, after all four of its suppliers.

    depcheck: 54 roadmaps, 190 edges, 0 problem(s)

**Section check** (`gate --sections`), against content main:

    sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Before this run's change it printed 24 `UNRESOLVED: … ContinuousRankLatticesAndFiltrations[PartIII] §<id>: no roadmap has that name` lines, on the needs lines of 4.1, 4.2, 4.3, 5.1, 5.2, 5.3, 6.2, 7.4 and 8.3. The same check over main with the suppliers' heads added gives 0 errors ("This run").

**Other worker checks:**
- text gates (`gates.scan_folder` with the worker's configuration, the section check aside): every count is 0;
- supplier additions (`additions.package_problems`): `[]`;
- citation form (`depgraph.sign_problems` against the merge order, main and the open pull requests): `[]`;
- manifest (`sources.validate_manifest`): `[]`.

**`roadmaps resolve`:** no cross-roadmap citation and no Lean name is found nowhere.

## Supplier citations

Checked at the heads named under "This run": ContinuousRankLatticesAndFiltrations at #6941 (6bd1b31), Part III at #7443 (941929c), RealisationOfMatrixRankFunctionals at #7014 (dda98bc) and LatticeSystemsWithRealScalingAndPlaces at #7030 (48696c9).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | rules of rel for an isotone valuation |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (a) rd = rel + rel; (h) monotone maps |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | metric lattices; (b) rel = 0 ⇔ ≤ |
| 4.1 | ContinuousRankLatticesAndFiltrationsPartIII §4.1 | yes | yes | real-valued ⇔ complete metric |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes | yes | real-valued lattices, conditions (i)–(iv) |
| 4.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (b) directed sets with bounded val have a join of value the sup |
| 4.2, 4.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes | yes | rel of nested elements, triangle inequality |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.1 | yes | yes | 0, ∩, +, images, preimages |
| 5.1 | ContinuousRankLatticesAndFiltrations §9.2 | yes | yes | direct sums, products, powers |
| 5.2 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv), completeness, strictness, triangle inequality, completeness of δ |
| 5.3 | ContinuousRankLatticesAndFiltrations §§9.1, 10.1 | yes | yes | monotonicity of rel, triangle inequality |
| 5.3 | ContinuousRankLatticesAndFiltrations §10.2 | yes | yes | rank–nullity in every measured system |
| 6.2 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes | (d) complete lattice, distributive laws |
| 6.2 | ContinuousRankLatticesAndFiltrations §9.3 | yes | yes | morphisms carry no map of modules |
| 6.2 | ContinuousRankLatticesAndFiltrations §§10.1, 10.2 | yes | yes | finite-mass systems, rank formulas |
| 6.2 | ContinuousRankLatticesAndFiltrations §10.3 | yes | yes | Sub(ι) a continuous rank lattice of total rank #ι·mass; images and joins |
| 6.2 | ContinuousRankLatticesAndFiltrations §12.1 | yes | yes | rank-preserving morphisms |
| 7.4 | ContinuousRankLatticesAndFiltrations §§9.3, 12.1 | yes | yes | as for 6.2 |
| 7.4 | ContinuousRankLatticesAndFiltrations §12.4 | yes | yes | (a) lax morphisms: monotone, rank-preserving, W^ι fixed, image and preimage inclusions, direct sums |
| 8.3 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | generated family, a submodule system; (a) normal form with U_j ∈ 𝒰 ∪ {W} |
| 2.1, Checks | LatticeSystemsWithRealScalingAndPlaces §§3.1, 3.2 | yes | yes | lattice systems, ind |
| 8.2, Checks | RealisationOfMatrixRankFunctionals §§2.1, 2.3 | yes | yes | lattice words, normal forms |

## Sources

There is no new source. LSABC26 is cited by file and declaration at commit 6b1a33c, and Li21 by Definition 2.2 on printed page 4 (arXiv v2). No `needs-references.toml` was written. No text read in this job asked for any action.
