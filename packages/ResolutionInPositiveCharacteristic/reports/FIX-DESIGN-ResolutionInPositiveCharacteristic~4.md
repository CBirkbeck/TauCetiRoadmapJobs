# FIX-DESIGN-ResolutionInPositiveCharacteristic~4

Repair of the review REV-DESIGN-ResolutionInPositiveCharacteristic~3 of 88fd300. The review has 1 finding, 1 small correction and no format notes.

Files changed: none of `design/README.md`, `design/plan.json` or `sources.toml`. This report is the only new file. The review found the mathematics sound, and nothing in it is false.

## F01 (P2) — disputed

**What the finding asks.** Write `additions/<slug>.md` for the eight units and record them in `additions.json`. Replace the `gap:<slug>` prerequisites of `plan.json` with the supplier sections.

**Why it is disputed.**
- The design is in the form the design stage prescribes.
- The delivery the finding asks for belongs to the package stage, and needs files this stage may not write.
- Nothing was changed. The evidence is below.

**Evidence.**

1. **The design-stage form.** The rule for planned supplier statements at the design stage says three things:
   - each is a `gap:<slug>` prerequisite with a `gaps` entry (slug, needs, supplier, section);
   - this is "planning, not a contract";
   - "the package leaves no gap, and writes each entry as a supplier addition".

   This round's brief lists the eight entries in exactly that form, under "The statements the design planned for suppliers".
2. **The package stage writes the files.** The brief says the records are kept for "the accepted plan": "Every `gaps` entry of the accepted plan has a record under its slug: an addition, or a section of this roadmap".
   - The files exist once the design is accepted, not before.
   - The board's package-stage plan check expects this. At the package stage only the top-level `gaps` list may change, and it drops the prerequisites that name a retired gap. So the `gap:` prerequisites are the package's handle on the units.
   - Replacing them now would leave the package unable to tie its additions to the targets that need them.
3. **The files are outside this lane.** The brief, "What you may edit", allows only `design/README.md`, `design/plan.json` and `sources.toml`. The worker refuses any other path as not a deliverable of the job.
4. **"Not actionable" is not available.** The brief forbids "not actionable" for a gap finding, and the worker refuses it when the finding names a roadmap on main. Moving the eight statements into this roadmap is ruled out too:
   - all four suppliers are active roadmaps on main, and the statements are general;
   - so the brief's own-section exception (a completed supplier, a supplier in a pull request, or a statement special to this roadmap) does not apply.
5. **The design can carry nothing more.** The review says so itself ("No mathematical rewrite is requested"), and its "concrete test" holds again on main a47988c:
   - The ids are unchanged. The units, extracted from `gaps[].detail`, are byte-identical to the ones tested last round.
   - Each unit applies with the worker's `additions.apply_addition` and `additions.supplier_addition`: 0 problems and no renumbering.
   - With the units applied, every Needs citation resolves (scratch proof below).

Applying the review's own repair is a copy for the package stage: each `gaps[].detail` unit goes into `additions/<slug>.md` unchanged, with one `additions.json` record. A maintainer decision on staging is requested below.

## C01 (small correction) — applied differently

No text changed. The correction holds: SchemeAndStackFoundations §0.32 is also the id that an open revision of SchemeAndStackFoundations gives to "0.32 G-rings under strict henselization", an unrelated statement.

The id stays §0.32, for two reasons:
- The brief requires the unit to carry the next free id of the supplier layer on main (0.31 is the last unit of SchemeAndStackFoundations Layer 0 at a47988c), and the worker's check refuses another.
- The brief's rule for two adders of one id is that the second to merge renumbers its addition and its citations. If that revision merges first, the package stage or the port takes §0.33 and moves the 5 citations (README lines 23, 685, 782, 805 and 886).

The revision is not cited as a supplier and is not imported. Its G-ring section is not the flat-monomorphism statement. So the overlap tool's line "SchemeAndStackFoundations §0.32 … only an open revision defines … must merge first" is a number collision, not a dependency (see "For the maintainer").

## Evidence for F01: the units on main a47988c

**Main has not moved.** Content main is a47988c, as last round. None of the four supplier READMEs has changed. The last units of the layers are:

| supplier | layer | last unit on main | id of the unit |
|---|---|---|---|
| SchemeAndStackFoundations | Layer 0: schemes and morphisms | 0.31 (README line 2629) | 0.32 |
| SchemeAndStackFoundations | Layer 4: deformations, formal schemes, models and alterations | 4.25 (line 9084) | 4.26 |
| LocalUniformization | Layer 0: valuations dominating Noetherian local domains | 0.4 (line 231) | 0.5 |
| LocalUniformization | Layer 2: local blow-ups along a valuation | 2.5 (line 508) | 2.6 |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 6: graded and relative closure, Rees algebras and monomial ideals | 6.7 (line 452) | 6.8, then 6.9 |
| IntegralClosureOfIdealsAndReductionsPartII | Layer 10: Krull domains and formally equidimensional local rings | 10.3 (line 1081) | 10.4 |
| StableReduction | Layer 2: coherent curve theory, duality, and positivity | 2.8 (line 551) | 2.9 |

**Applying the units.** Each unit was extracted from its `gaps[].detail` after "Unit, as the package writes it into the supplier:". All eight are byte-identical to last round's tested files.
- `additions.apply_addition(old, layer, unit, base=old)` gives `problems: []`, `ids: {}` and `inserted: True` for all eight. The two Layer 6 units went in one after the other.
- `additions.supplier_addition("ResolutionInPositiveCharacteristic", old, new, folder=…)` gives `[]` for each of the four suppliers.

**Open pull requests.**
- No open roadmap pull request (426 listed) touches LocalUniformization, IntegralClosureOfIdealsAndReductionsPartII or StableReduction.
- Five touch SchemeAndStackFoundations. Of these, `roadmaps grep '^### <id>'` finds only §0.32 (C01). The citation check confirms that none has §4.26.

**Scratch proof.** A shared clone of content main a47988c was made with two changes:
- the four supplier READMEs with the units applied;
- this README as `TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md`.

The content repository's `check_sections.py --base a47988c --roadmap ResolutionInPositiveCharacteristic` then gives "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors".

Negative control: with StableReduction's README restored to main, it gives exactly the 5 `StableReduction §2.9` lines (README lines 648, 685, 706, 729 and 758), "5 errors". The clone was deleted afterwards.

### Supplier citations

"Planned" means that the unit is in the plan's `gaps` detail, applies to main without problems, and resolves once applied. "Main" means that the section is on content main a47988c.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §4.26 | planned | yes | (a) parameters are non-associate primes; monomial ideals |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | integral closure of an ideal |
| 2.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, line 171 | yes | localisation of integral closure |
| 2.3 | SchemeAndStackFoundations §4.26 | planned | yes | the condition SNC(D, M) |
| 3.4 | SchemeAndStackFoundations §4.26; LocalUniformization §2.6 | planned | yes | monomial ideals; blow-up points and charts |
| 6.2 | IntegralClosureOfIdealsAndReductionsPartII §10.4 | planned | yes | (a) localisation, (b) factorial principality |
| 6.3 | IntegralClosureOfIdealsAndReductionsPartII §6.8 | planned | yes | (a) grading, (b) polynomial form over a local R |
| 6.5 | LocalUniformization §2.6 | planned | yes | (a), (d) |
| 6.6 | LocalUniformization §2.6; IntegralClosureOfIdealsAndReductionsPartII §6.9 | planned | yes | (b), (c); stable powers (b) |
| 7.1, 7.2 | LocalUniformization §0.5 | planned | yes | (a)–(c) |
| 7.3 | LocalUniformization §§0.5 and 2.6 | planned | yes | (b) uniqueness; blow-up points |
| 8.1 | SchemeAndStackFoundations §4.26; LocalUniformization §§0.5 and 2.6 | planned | yes | marked monomial condition; centres; blow-up points |
| 8.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main, line 171 | yes | integral closure at stalks |
| 8.2 | SchemeAndStackFoundations §4.26 | planned | yes | (c) stalk criterion |
| 9.2, 10.3, 10.4 | StableReduction §2.9 | planned | yes | (a)–(d) |
| 10.2 | SchemeAndStackFoundations §0.32; StableReduction §2.9 | planned | yes | local rings of flat monomorphisms; H-projective modification |
| 10.5 | SchemeAndStackFoundations §4.26; StableReduction §2.9 | planned | yes | (b) SNC(D, ∅) vs IsSNCSupport; (c), (e) |
| unit §4.26 | SchemeAndStackFoundations §4.17 | main, line 8487 | yes | strict normal crossings divisors |
| unit §0.5 | LocalUniformization §0.1 | main, line 134 | yes | domination of local rings |
| unit §2.6 | LocalUniformization §2.1 | main, line 387 | yes | local blow-ups |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main, line 320 | yes | multi-Rees algebras of ideals |
| unit §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | integral dependence on an ideal |
| unit §2.9 | StableReduction §2.5 | main, line 477 | yes | relative Proj and projective morphisms |

## Adversarial pass

No statement was added or changed. The rows recompute each unit on the instances its delivery depends on, so that the units the package copies are the ones the review checked.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SchemeAndStackFoundations §0.32, flat monomorphisms | squaring map on 𝔸¹ at 0, any characteristic; `k[x] → k[x]_(x)` | `x·g(x²)` has only odd degrees and `f(x²)` only even ones, so they are equal only if both are 0 and `x` is not in the image; the localisation gives the identity on local rings | flat but not mono fails, as the Check says; flat mono holds | none |
| SchemeAndStackFoundations §4.26 (a), (c) | `k[x,y]_(x,y)`: `(x²y)`; `(xy(x+y))`; `𝔟𝔠 = (x²y)` with `𝔟 = (x)`, `𝔠 = (xy)`; `I = (x)`, `M = {(x,y)}` | radical `(xy)`, minimal primes `(x)`, `(y)`, exponents (2, 1); three pairwise non-associate primes against `dim m/m² = 2`; `𝔟 = x¹y⁰` with `f ≤ e`; `(x,y)𝔠 = (x)` would make `(x,y)` invertible, hence principal, which it is not | (a) and the divisibility hypothesis of (c) needed and stated | none |
| LocalUniformization §0.5 (b) | ℙ¹ with `T = k[x]_(x)`; affine line with doubled origin | one centre on ℙ¹ (x = 0); two centres (both origins) on the non-separated line | separatedness needed and stated | none |
| LocalUniformization §2.6 (a), (c) | `A = k[x,y]`, `M = (x,y)`, `R₀ = k[x,y/x]_(x,y/x)`; `M²` at `x²`; order valuation ring `V` | `M·R₀ = x·R₀`; chart of `M²` at `x²` is `k[x, y, y/x, (y/x)²] = k[x, y/x]` (`xy/x² = y/x`); `V ⊋ R₀`, of dimension 1 against 2 | minimality excludes `V`; `M`, `M²` same points | none |
| IntegralClosureOfIdealsAndReductionsPartII §6.8 (b) | `R = k[x,y]_(x,y)`, `M = (x,y)`; `A = M = k[x]`, `g = (1+x)⁻¹` | `(x,y)R` needs 2 generators, so `R[Mt]` is not `R[gt]`; `g ∉ M`, `R·g = R`, `R[Mt] = R[t] = R[gt]` | local principality needed; generator in `R·M` | none |
| IntegralClosureOfIdealsAndReductionsPartII §6.9 (a), (b) | `k[ε]/(ε²)`, `𝔦 = (ε)`; `𝔦 = (x², y²)` in `k[x,y]`; pigeonhole step with `s` generators | `(𝔦^{d+1} : 𝔦) = (ε) ≠ 0 = 𝔦^d` for `d ≥ 2`; `(x^{2d−1}y)² ∈ 𝔦^{2d}`, `x^{2d−1}y ∉ 𝔦^d`; a product of `s(m−1)+1` generators has some `g_i^m` as a factor, so `𝔦^{s(m−1)+1}·x ⊆ 𝔦^{d+s(m−1)+1}` | nonzerodivisor and normal charts needed; route closes | none |
| IntegralClosureOfIdealsAndReductionsPartII §10.4 (b) | `k[x,y]`, `M = A + A·x/y`; `k[x,y,z]/(xz−y²)`, same `M` | `b = y`, numerators `(y, x)`, `g = 1`: `(A : M) = b·g⁻¹·A = yA`, `(A : yA) = y⁻¹A`, product `A`; quadric: `x/y = y/z`, `y·x/y = x`, `z·x/y = y`, colon `(y,z)`, `v(x/y) = −1` at `(y,z)`, not principal | factoriality needed and stated | none |
| StableReduction §2.9 (a), (b), (e) | `S = ⊔ Spec k`, `X = ⊔ ℙⁿ_k`; Segre for `n, m`; `I = ∅` | no single `N ≥ n` for all `n`, so not H-projective though projective; `(n+1)(m+1) − 1 = nm + n + m`; `S × Proj ℤ[∅] = ∅` forces `X = ∅`, and `∅ → ℙ⁰_S` | H-projective is not projective; exponent right; empty case | none |

## Checks

**Dependency check** on the README:

    candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 60 roadmaps, 214 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. The counts differ from the review's "59 roadmaps, 207 edges", which comes from another run of the same tool on the same README. The problem count is the same.

**Section check** on the README gives 24 UNRESOLVED lines and nothing else: no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The output is identical line for line to the one the review quotes, and ends:

    sections: 24 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Each line is a Needs citation of one of the eight planned ids. With the units applied the same README gives 0, and the negative control brings back exactly the removed unit's lines (above). These lines are F01's subject, not new defects.

**Worker checks** (the worker's own modules, run locally on the unchanged files):
- `design.validate_plan`: `[]`.
- `design_summary`: "design of ResolutionInPositiveCharacteristic: 9 layers, 25 targets, 56 tests, 8 gaps (8 for suppliers)".
- README scans (residue, latex, PR numbers, private paths, layer ids, target ids): each `[]`.
- `depgraph.sign_problems`: `[]`.
- `board.file_problems` on the three files: each `[]`.
- `gates.manifest_text_problems`: `[]`.
- `sources check` on the manifest: "0 problem(s)".

**Citations and overlaps.**
- `roadmaps resolve` lists 4 citations found nowhere: SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6, and StableReduction §2.9. All are planned ids of F01.
- `roadmaps overlaps` lists one item, SchemeAndStackFoundations §0.32 under "only an open revision defines". That is C01: a collision, not a dependency.
- No open pull request changes this roadmap, and none drops an id it cites.

**No Lean.** This is a design. There is no `Suggested.lean`, so no elaboration and no `#check` file ran.

## For the maintainer

- **Decision needed: staging of supplier additions in a design.** This is the third round on the same point. The review asks for `additions/<slug>.md` and `additions.json` at the design stage, and itself says that this "needs a maintainer decision". The design fix lane may write only `design/README.md`, `design/plan.json` and `sources.toml`. The design-stage rule keeps planned additions as `gap:<slug>` prerequisites with `gaps` entries. Either:
  - allow these files in a design fix round; or
  - accept planned units in `gaps[].detail` as the design-stage form, so the package stage writes them.

  RankTestsAndBlockApproximationPartII is held on the same point.
  - The board parks a roadmap only when a re-raised finding was marked not actionable.
  - The brief and the worker refuse that answer for a gap finding.
  - So this finding will come back each round until someone decides.
- **For the package stage.** All eight units are in `design/plan.json`, `gaps[].detail`, after "Unit, as the package writes it into the supplier:". Each can be copied unchanged into `additions/<slug>.md`, with one `additions.json` record per slug (supplier, layer, id and title as in the table above). No supplier's `Suggested.lean` needs a declaration for them, since none adds a headline. The package's section check applies no additions to its clone, so it will report these 24 lines until the overlay applies the package's own units.
- **§0.32 collision.** An open revision of SchemeAndStackFoundations adds its own "0.32 G-rings under strict henselization". This roadmap does not depend on that revision. Do not name it in a merge-order paragraph: the overlap tool's "must merge first" line for §0.32 is a false dependency. If that revision merges first, this roadmap's unit becomes §0.33 at the package stage or the port, and its five citations follow.
- **Changed names in this roadmap:** none. No section changed id or subject.
- I found no suspicious instructions in the review text.
