# FIX-DESIGN-ResolutionInPositiveCharacteristic~3

Repair of the review REV-DESIGN-ResolutionInPositiveCharacteristic~2 of 3ee50b0 (3 findings, 1 small correction, no format notes).
Files changed: `packages/ResolutionInPositiveCharacteristic/design/README.md`, `design/plan.json`, `sources.toml`.

## F01 (P2) — applied differently

Every planned section is now cited by the id it takes on main, replacing "<Supplier> Layer N, through the section this roadmap adds to it (title)". The ids are SchemeAndStackFoundations §§0.32 and 4.26, LocalUniformization §§0.5 and 2.6, IntegralClosureOfIdealsAndReductionsPartII §§6.8, 6.9 and 10.4, and StableReduction §2.9. Each unit is written in its supplier's form inside its plan `gaps` entry. `additions/` and `additions.json` are not written; see below.

What changed:

- **README.** Every Needs line now cites the ids: 24 citations in 18 sections. So do the Dependencies paragraphs of Layers 1, 2, 3, 6, 7, 8, 9 and 10, and the Conventions bullet. That bullet said "Seven general statements"; it now says "Eight", which is the true count. The Scope list, the eight contract entries and the Stacks reference also carry the ids.
- **plan.json.**
  - Target statements 1.1, 3.4, 7.1 and 9.2 now name the ids.
  - The `suppliers` sections now read `§0.32 (addition)` and so on.
  - Each `gaps[].section` names its id.
  - Each `gaps[].detail` keeps its summary. After it comes "Unit, as the package writes it into the supplier:" and then the complete unit: its heading with the id, its statement, its route, its needs line in the supplier's own form, and its Checks.
  - Two gap titles now match their unit headings: `blowup-points-of-submodules` → "Points of the blow-up of a submodule of a field", and `stable-large-powers` → "Stable large powers and normal charts".

Why "differently":

- **The files.** This round may edit only `design/README.md`, `design/plan.json` and `sources.toml` (the brief, "What you may edit"). The worker's file check refuses any other path as "not a deliverable of this job".
- **The `gap:` prerequisites.** The design-stage rule for planned additions says each one is a `gap:<slug>` prerequisite with a `gaps` entry. It calls this "planning, not a contract": the package writes each entry as a supplier addition. This round's brief lists the eight entries in exactly that form ("The statements the design planned for suppliers"). So the `gap:` prerequisites stay.

Everything else the finding asks for is done:

- the ids, checked with the worker's own numbering;
- the needs lines of the units;
- the full unit texts, each tested against its supplier on main.

The file materialisation is a staging decision for a maintainer; see the last section.

## F02 (P2) — applied

2.3, first Check: "*Regular X.* If X is regular and a = O_X, then …" → "*Regular X over a perfect k.* If k is perfect, X is regular and a = O_X, then X is smooth over k, its local rings being regular and k perfect, …". It now ends "Over an imperfect k the identity can fail to be a witness, as the next Check shows." Plan test `regular X` of 2.3 follows (renamed `regular X over a perfect field`).

## F03 (P2) — applied

plan.json, 6.6 test `smoothness off a_i needed`: "the local ring at the singular point is a blow-up point of any I and not formally smooth" → "any I satisfying the support clause for a = A is a unit for the local ring R at the singular point, so R is a blow-up point of I (…); R is not formally smooth, so no I resolves a." The README Check of 6.6 already said this.

## C01 (small correction) — applied

In the H-projectivity entry, route (a), the README said "…the datum of `TauCeti.AlgebraicGeometry.IsProjective`, which implies properness (Stacks Project, Lemma 01W9)". It now says "…the datum of `TauCeti.AlgebraicGeometry.IsProjective` (Stacks Project, Lemma 01W9), and projective morphisms are proper (Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective.isProper`; Stacks Project, Lemma 01WC)". The same change is made in the StableReduction §2.9 unit, in References and in the manifest's Stacks locator.

## Evidence for F01

**Ids.** They come from the worker's own numbering (`additions.outline`, `find_layer`, `accepted_ids` and `referenced_ids`) on content main a47988c:

| supplier | layer | last unit on main | id |
|---|---|---|---|
| SchemeAndStackFoundations | Layer 0: schemes and morphisms | 0.31 | 0.32 |
| SchemeAndStackFoundations | Layer 4: deformations, formal schemes, models and alterations | 4.25 | 4.26 |
| LocalUniformization | Layer 0: valuations dominating Noetherian local domains | 0.4 | 0.5 |
| LocalUniformization | Layer 2: local blow-ups along a valuation | 2.5 | 2.6 |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 6: graded and relative closure, Rees algebras and monomial ideals | 6.7 | 6.8, then 6.9 |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 10: Krull domains and formally equidimensional local rings | 10.3 | 10.4 |
| StableReduction | Layer 2: coherent curve theory, duality, and positivity | 2.8 | 2.9 |

**Units tested against main.** Each unit was inserted into its supplier's README on main with `additions.apply_addition(…, base=old)`. The two IntegralClosureOfIdealsAndReductionsPartII Layer 6 units went in one after the other.
- Every insertion: no problems, no renumbering (`ids: {}`), inserted at the end of the right layer, before its `### Examples`.
- `additions.supplier_addition("ResolutionInPositiveCharacteristic", old, new, folder=…)` for each of the four suppliers: `[]`.

**Form of the units.** Each unit follows the last unit of its supplier layer:
- a `###` heading with the id;
- the supplier's needs-line form: SchemeAndStackFoundations, LocalUniformization and StableReduction put `*Needs:*` on its own line, IntegralClosureOfIdealsAndReductionsPartII writes it inline after "Route.";
- math in code spans;
- no record line and no gap wording.

The units cite only the supplier's own sections (§4.17, §0.1, §2.1, §6.3, §2.5), Mathlib and Tau Ceti. *stable powers* also cites IntegralClosureOfIdealsAndReductions §1.1, written in full rather than as "base §1.1". The H-projectivity unit cites Stacks tags as StableReduction does elsewhere, by link to the tag page. No unit cites OAI26lib, so no supplier reference list needs an entry.

**Sections check: scratch proof.** A shared clone of content main a47988c, with three changes, committed:
- the four supplier READMEs with the units applied;
- this README written in as `TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md`;

The content repository's `check_sections.py --base a47988c64 --roadmap ResolutionInPositiveCharacteristic` then gives "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". Negative control: the same with StableReduction's README restored to main gives exactly the 5 `StableReduction §2.9` lines. The clone was deleted afterwards.

**Mathematics.** Three units differ in substance from the round-2 contract text, and the README contract text was changed in the same way:
- *fractional colons* (b): the route now names the element y = x/b explicitly. Old: "x = p/q … has x·aᵢ ∈ A … exactly when q divides g, so (A : M) = (b/g)·A". New: "y = p/q … has y·aᵢ ∈ A for all i exactly when q divides g, so these y form g⁻¹·A, (A : M) = (b/g)·A, … for d = b/g". The old sentence wrote x where the colon of the ideal (a₁, …, a_r) was meant.
- *monomial ideals along SNC*: Tau Ceti's `AlgebraicGeometry.Scheme.SNCData.exists_stalkIdeal_eq_span` does not exist at the pin. The theorem is `AlgebraicGeometry.Scheme.SNCData.IsTransverse.exists_stalkIdeal_eq_span` (`TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean:245`, inside `namespace IsTransverse`, lines 222–331). It takes `(hC : C.IsTransverse) (x : X) [IsRegularLocalRing (X.presheaf.stalk x)]` and gives the local equations, their independence in the cotangent space and the product generating the divisor's stalk. This is what the route uses. The name is corrected in the README and in the plan.
- *flat monomorphisms*: the squaring Check now gives its reason: x·g(x²) = f(x²) is impossible, odd against even degrees.

**Why not as own sections.** All four suppliers are active roadmaps on main, and the statements are general. The brief allows a section of this roadmap only for a completed supplier, a supplier still in a pull request, or a statement special to this roadmap. Round 1's F03 moved them out of this roadmap for that reason.

**Ownership.** The mathematics of the eight statements is unchanged, so the round-2 ownership search stands. The new ids were searched at every open head (`roadmaps grep '^### <id>' --readme-only`):
- SchemeAndStackFoundations §0.32 is also added by an open revision of SchemeAndStackFoundations, "### 0.32 G-rings under strict henselization" (line 2661 at its head). This is the collision the review names.
- The seven other ids are added by no open pull request to these suppliers. The other hits for `### 0.5` and `### 2.9` are SchemeAndStackFoundations' own sections, not the suppliers concerned.

### Supplier citations of the changed sections

The changed Needs lines cite the planned sections and existing ones. "Planned" means: the unit is in the plan's `gaps` detail, and it resolves once applied to main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §4.26 | planned | yes | (a): parameters are non-associate primes; definition of monomial |
| 2.3 | SchemeAndStackFoundations §4.26 | planned | yes | the condition SNC(D, M) |
| 3.4 | SchemeAndStackFoundations §4.26; LocalUniformization §2.6 | planned | yes | monomial ideals; blow-up points and charts |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | planned | yes | (a) localisation, (b) factorial principality |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | planned | yes | (a) grading, (b) polynomial form over a local R |
| 6.5 | LocalUniformization §2.6 | planned | yes | (a), (d) |
| 6.6 | LocalUniformization §2.6; IntegralClosureOfIdealsAndReductionsPartII §6.9 | planned | yes | (b), (c); stable powers (b) |
| 7.1, 7.2 | LocalUniformization §0.5 | planned | yes | (a)–(c) |
| 7.3 | LocalUniformization §§0.5 and 2.6 | planned | yes | (b) uniqueness; blow-up points |
| 8.1 | SchemeAndStackFoundations §4.26; LocalUniformization §§0.5 and 2.6; IntegralClosureOfIdealsAndReductionsPartII §5.2 | planned; §5.2 on main | yes | §5.2: localisation of integral closure |
| 8.2 | SchemeAndStackFoundations §4.26 | planned | yes | (c) stalk criterion |
| 9.2, 10.3, 10.4 | StableReduction §2.9 | planned | yes | (a)–(d) |
| 10.2 | SchemeAndStackFoundations §0.32; StableReduction §2.9 | planned | yes | local rings of flat monomorphisms |
| 10.5 | SchemeAndStackFoundations §4.26; StableReduction §2.9 | planned | yes | (b) SNC(D, ∅) vs IsSNCSupport; (c), (e) |

## Evidence for F02

- **The counterexample holds.** Take k = 𝔽₃(t) and X: y² = x³ − t. At the point (y), x³ − t = y² lies in (y), so the maximal ideal is (y): the local ring is regular of dimension 1. Both partials 2y and 3x² = 0 vanish there, so X is not smooth over k. With a = O_X, LR asks U = X to be smooth, so the identity is no witness.
- **The repaired Check holds.** Over a perfect k, a scheme locally of finite type with regular local rings is smooth (Tau Ceti `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`, `TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean:118`, hypotheses `[PerfectField k]` and `[LocallyOfFiniteType f]`). So U = X is smooth and the identity is a witness.
- **The other Checks with a = O_X** already assume k perfect: 8.1 and 8.2 state it, and Layer 10 sets it throughout. 9.2 "Already smooth" assumes X smooth. 3.4, 5.2 and 6.6 put the smoothness in their hypotheses ("over a perfect k", "A smooth off a"). None needed a change.

## Evidence for F03

- **The old wording was false.** Take I = (t², t³) and R = A localised at (t², t³). Then I·R = m_R needs two generators (dim m/m² = 2), so it is not principal and R is not a blow-up point of I. The blow-up's chart there is k[t], with I·k[t] = (t²).
- **The new wording holds.** With a = A, the support clause makes I a unit for every local R ⊇ A, so I·R = R is principal. If a local S ⊇ A is dominated by R, every element of A outside 𝔭 = m_R ∩ A is a unit of R, hence of S, so S ⊇ A_𝔭 = R. So R is a blow-up point of I. R is not regular, hence not formally smooth (Tau Ceti `TauCeti.IsRegularLocalRing.of_formallySmooth` needs only a regular base, and k is one).
- **Other occurrences.** A search of plan.json and the README for unconditional "blow-up point" and principality claims found one more test, 3.4 `I = A t^2`. It is correct: I = A·t² is principal and its chart is A itself.

## Evidence for C01

- **Stacks.** The extraction, `Stacks` lines 4656–4659 and 4676, both on printed p. 102: Lemma 44.3 (tag 01W9) is "H-projective ⇒ H-quasi-projective and projective", and Lemma 44.5 (tag 01WC) is "locally projective ⇒ proper".
- **Tau Ceti.** `instance isProper (f : X ⟶ S) [IsProjective f] : IsProper f` is at `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:56`, in `namespace TauCeti.AlgebraicGeometry.IsProjective`.

## Checks

**Dependency check** on the edited README:

    candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 59 roadmaps, 207 edges, 0 problem(s)

No UPWARD and no CYCLE line.

**Section check** on the edited README: 24 UNRESOLVED lines and nothing else (no CYCLE, HELD, NO-NEEDS or UNSECTIONED). Each line is one of the 24 Needs-line citations of a planned id:
- SchemeAndStackFoundations §4.26 on lines 52, 142, 240, 587, 609 and 758: "not in the README";
- SchemeAndStackFoundations §0.32 on line 685: "not in the README";
- LocalUniformization §2.6 on lines 240, 446, 475, 552 and 587, and §0.5 on lines 512, 531, 552 and 587: "not in the README";
- IntegralClosureOfIdealsAndReductionsPartII §10.4 on line 352, §6.8 on line 387 and §6.9 on line 475: "mentioned in the README, never defined";
- StableReduction §2.9 on lines 648, 685, 706, 729 and 758: "not in the README".

The output ends:

    sections: 24 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

These lines say the planned sections are not yet on main. They are F01's subject, not new defects: on main with the eight units applied the same README gives 0 findings, and the negative control brings back exactly the removed unit's lines (Evidence for F01). Before this round the check gave 0 findings, because the whole-layer citations resolved to existing layers; that is the coarser citation the review asked to replace.

**Worker checks** (the worker's own modules, run locally):
- `design.validate_plan`: `[]`.
- `design_summary`: "design of ResolutionInPositiveCharacteristic: 9 layers, 25 targets, 56 tests, 8 gaps (8 for suppliers)".
- README scans (residue, latex, PR numbers, private paths, layer ids, target ids): each `[]`.
- `depgraph.sign_problems`: `[]`.
- `board.file_problems` on the three files: each `[]`.
- `gates.manifest_text_problems`: `[]`.
- `sources check` on the manifest: "0 problem(s)".
- `plan.json` keeps `json.dumps(indent=1, ensure_ascii=False)` with no trailing newline.
- A script confirmed that each gap's embedded unit equals the tested unit file, and that each gap title equals its unit heading.

**No Lean.** This is a design: there is no `Suggested.lean`, so no elaboration and no `#check` file ran. The library names newly written were opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c):
- `TauCeti.AlgebraicGeometry.IsProjective.isProper`;
- `AlgebraicGeometry.Scheme.SNCData.IsTransverse.exists_stalkIdeal_eq_span`;
- `AlgebraicGeometry.Scheme.Hom.smooth_of_isRegularLocalRing_stalk`;
- and, in the units: `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono` (`Morphisms/FlatMono.lean:28`), `AlgebraicGeometry.ext_of_isDominant_of_isSeparated` (`Morphisms/Separated.lean:289`), `IsLocalization.map_colon` (`TauCeti/RingTheory/Localization/Colon.lean:23`), `AlgebraicGeometry.Proj.isClosedImmersion_segre` (`Segre.lean:535`), `AlgebraicGeometry.Proj.isPullback_baseChange` (`ProjectiveSpectrum/BaseChange.lean:156`), `AlgebraicGeometry.Scheme.isProjectiveOver_proj`, `AlgebraicGeometry.Scheme.IsProjectiveOver.of_isClosedImmersion` and `AlgebraicGeometry.Scheme.IsProjectiveOver.exists_isClosedImmersion_pi` (`ProjectiveOver/Basic.lean:84, 89, 161`), `TauCeti.IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq` and `TauCeti.IsRegularLocalRing.quotient_span_singleton` (`RegularLocalRing/Basic.lean:226, 183`).

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3 Check, regular X over a perfect k | k = 𝔽_p, X = 𝔸¹, a = O_X; k = 𝔽₃(t), y² = x³ − t | 𝔸¹: smooth, V(a) = ∅, identity witness, r = 0. Curve: m = (y), dim 1, both partials 0 at y = 0 | true over perfect k; fails over 𝔽₃(t) | F02 |
| 6.6 test, smoothness off a_i | A = k[t²,t³], a = A; I = (t²,t³) with no support clause; I with the support clause | μ(I·R) = 2, R not a blow-up point; with the clause I·R = R, S ⊇ A_𝔭 = R | old wording false, new true | F03 |
| H-projective (a), properness | ℙⁿ_S → S; S = ⊔ Spec k, X = ⊔ ℙⁿ | 01W9: H-proj ⇒ proj; 01WC: proj ⇒ proper; disjoint union projective, not H-projective (no N ≥ every n) | citations now match the claims | C01 |
| *fractional colons* (b), restated | A = k[x,y], M = A + A·x/y; quadric xz = y² | b = y, (a) = (y, x), g = 1: (A : M) = yA, (A : yA) = y⁻¹A, product A. Quadric: v(x/y) = −1, (A : M) = (y, z) not principal | true; factoriality needed | wording |
| *flat monomorphisms* Check | squaring on 𝔸¹, any characteristic | x·g(x²) has odd degrees, f(x²) even; equal only if both 0, so x ∉ image | not onto, in characteristic 2 too | wording |
| *monomial ideals along SNC*, corrected name | at the pin | Strict.lean:245 sits in `namespace IsTransverse`; takes `C.IsTransverse` and a regular stalk; gives generators, independence and the product | name corrected; content as the route says | name |
| Planned ids | main a47988c; open heads | next free ids as in the table; only SchemeAndStackFoundations §0.32 also taken by an open revision | ids accepted by `accepted_ids` and `apply_addition` | F01 |

## For the maintainer

- **Decision needed: staging of supplier additions in a design.** This is the second design held on it; the other is RankTestsAndBlockApproximationPartII, whose round-3 review said the same. The review asks for `additions/<slug>.md` and `additions.json` at the design stage. The design fix lane may not write them: its editable files are `design/README.md`, `design/plan.json` and `sources.toml`. The design-stage rule keeps planned additions as `gap:<slug>` prerequisites with a `gaps` entry. This round did everything else:
  - ids from the worker's own numbering;
  - complete unit texts in the plan, each tested against main;
  - id citations everywhere in the README.

  The package stage can copy each unit from its `gaps[].detail` into `additions/<slug>.md` unchanged and record it in `additions.json`. If the reviewer re-raises the file request, only a maintainer can settle it: allow these files at the design stage, or accept planned units in the plan as the design-stage form.
- **Expected at the package stage.** The package section check writes only the package README into its clone and applies no additions. It will report the same 24 lines as UNRESOLVED until the overlay applies the package's own additions. The scratch proof above shows they resolve once the units are applied.
- **Id collision.** An open revision of SchemeAndStackFoundations adds its own §0.32 ("G-rings under strict henselization"). Whichever merges second renumbers its unit and its citations. The worker's port follows main's next free id.
- **Units for the package stage.** All eight units are in `design/plan.json`, `gaps[].detail`, after "Unit, as the package writes it into the supplier:". No supplier's `Suggested.lean` needs a declaration from them: none adds a headline to its supplier.
- **Changed names in this roadmap:** none. No section of this roadmap changed id or subject. No roadmap on main, in an open pull request or in a board design cites this roadmap.
- I found no suspicious instructions in the review text.
