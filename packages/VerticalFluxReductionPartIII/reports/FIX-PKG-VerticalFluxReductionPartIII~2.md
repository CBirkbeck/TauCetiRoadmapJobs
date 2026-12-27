# FIX-PKG-VerticalFluxReductionPartIII~2: repair of the package review

One review was answered (`REV-PKG-VerticalFluxReductionPartIII`, codex, of c7492b9). It has one finding, F01 (P1); its text also calls it R01. It has one small correction, C01, and no format notes. F01 is applied. C01 is applied in the Layer 4 Dependencies paragraph. On the *Needs:* line of 4.16 it is applied differently, because the section check refuses the bare form there (below).

## F01 (P1) — applied

What changed: in 3.12, the citations SimultaneousArithmeticRealization §1.1, §1.2(a) and §1.2(e) now read ObstructionToMixing §0.28(a), ObstructionToMixingPartII §0.23(d) (read internally as in its §1.1), §0.24(a) and §0.24(e). The *Needs:* line and the Dependencies paragraph now cite ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23, 0.24, 1.1 and 1.2. The SimultaneousArithmeticRealization supplier subsection is replaced by ObstructionToMixing.

Verification of the finding:
- SimultaneousArithmeticRealization has no line in `merge-order/ORDER.txt`. That file lists only its Parts II–V, at lines 623 and 639–641. It has no README on content main or at an open head: `roadmaps resolve` reports "no roadmap SimultaneousArithmeticRealization on main or in an open pull request". Its board folder holds only the filed text, the triage brief and two design reviews, both `needs_changes`. So it is not a supplier this roadmap may consume.
- ObstructionToMixing (#9253, head b5de37a) is at ORDER line 598, and §0.28(a) there defines an environment: a natural number d with reals s, zmin, M and ε.
- ObstructionToMixingPartII (#9331, head d9348c3) is at ORDER line 599. Its §0.23(d) defines stocks with dimension d. Its §0.24(a) defines signed cell tables (|G| ≤ 1 and the tag rule) and scalars, §0.24(b) defines Missing, and §0.24(e) defines Ready(tol, G), which asks G to be a signed cell table with entries ≥ 0. Its §1.1 reads e and S as elements of ★Env and ★Stock(d), exactly as 3.12 uses them.
- Both suppliers precede this roadmap (ORDER line 646), and both add new roadmap folders. `roadmaps overlaps` for each lists no open pull request that changes it and no dropped id.
- ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23–0.24, with its Scope and ownership, each say that these sections belong with what SimultaneousArithmeticRealization plans for its Layer 1. The new Scope line keeps that statement.
- No hypothesis changes. A table with an entry 2 is still not a scalar. A ready table is still a signed cell table, which is all the route of 3.12(b) uses.

The same pattern was repaired everywhere it occurs:
- Summary, the paragraph on neighbouring roadmaps: ObstructionToMixing and its Parts II and III now give environments, stocks with their tables and readiness, and the actions.
- Conventions, "How the suppliers are cited": SimultaneousArithmeticRealization is removed from the list of family numberings and from the list of bare-form citations, and its §2(e) example is dropped.
- Conventions, the table "One word, one object": the stocks S are now those of ObstructionToMixingPartII §0.23(d).
- Conventions, "Statuses": readiness is ObstructionToMixingPartII §0.24(e).
- Conventions, "Formal statements": the list of roadmaps that plan the carriers.
- Scope and ownership: two lines replace the SimultaneousArithmeticRealization line.
- Exact supplier contracts: a new `From TauCetiRoadmap.ObstructionToMixing` subsection, with §0.28(a), and new ObstructionToMixingPartII items: §0.23(d), §0.24(a), (b) and (e), and §1.1's internal reading.
- `Suggested.lean`, module docstring, the bullet on the compiled action: environments (ObstructionToMixing), and stocks, signed cell tables, readiness and actions (ObstructionToMixingPartII).

No mention of SimultaneousArithmeticRealization remains in the README except the Scope sentence on where ObstructionToMixingPartII places those sections. None remains in `Suggested.lean`.

## C01 (small correction) — applied differently

What changed: the Layer 4 Dependencies paragraph now reads "RegretMinimizationAndEquilibria §1.6", as asked. On 4.16's *Needs:* line, "RegretMinimizationAndEquilibria Layer 1 (its section on approaching …)" becomes "RegretMinimizationAndEquilibria Layer 1 (its section §1.6, approaching the nonpositive orthant with pure responses)". The id is now named, but the layer form is kept.

Why the *Needs:* line keeps the layer form: with the bare form, the section check prescribed by the brief (run against content main, where §1.6 is not yet a heading) fails with

```text
UNRESOLVED: TauCetiRoadmap/VerticalFluxReductionPartIII/README.md:520: RegretMinimizationAndEquilibria §1.6: not in the README
sections: 1 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check does not object to the Dependencies paragraph form or to the form now on the *Needs:* line (0 findings, below).

I tested both forms on a scratch clone with the unit inserted after RegretMinimizationAndEquilibria §1.5, as the worker applies it at the port. There, `check_sections.py` gives 0 findings for both forms. The edge reader (`gen_goals.Closure`) reads the bare form as 4.16 → RegretMinimizationAndEquilibria 1.6, and the form now used as 4.16 → RegretMinimizationAndEquilibria 1.1–1.6. So the bare form is right once the unit is on main, and the *Needs:* line can then be narrowed to it. No statement or signature changed.

## Checks

- **Elaboration.** `lake env lean packages/VerticalFluxReductionPartIII/Suggested.lean`, run from the content checkout, exited 0 with no output. The file declares nothing, so there was no `#check @name` comparison to make. Only its module docstring changed.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 169 roadmaps, 964 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line. The new supplier ObstructionToMixing (line 598) precedes this roadmap (line 646).
- **Section check** (`gate --sections …`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
  sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Clone test.** I made a `--shared` clone of content feeef11 and committed:
  - the six board designs (VerticalFluxReduction, VerticalFluxReductionPartII, HyperfiniteLengthCategories I, II, III, VI);
  - the open heads of the other suppliers, with ObstructionToMixing at b5de37a and ObstructionToMixingPartII at d9348c3;
  - RegretMinimizationAndEquilibria with the current unit inserted;
  - this folder.

  `check_sections.py --roadmap VerticalFluxReductionPartIII` gave 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG and 0 errors. The stated edges of 3.12 are 2.9, 3.11, ObstructionToMixing 0.28, ObstructionToMixingPartII 0.23, 0.24, 1.1 and 1.2, ObstructionToMixingPartIII 6.20 and 6.21, ExtractionOfGaussianFlags 2.5, SamplingFromExpandingNets 1.1 and 1.6, VerticalFluxReductionPartII 1.1, 1.2 and 3.9, and HyperfiniteLengthCategoriesPartII 5.14. There is no SimultaneousArithmeticRealization edge.
- **Full gate.** I committed this folder and the unit to a fresh clone and ran `gate --base feeef11a0d72 --supplier-gaps add`. Every counter was 0 (residue, latex, gaps, outside-folder, section-needs, section-check, imports and the others), and the gate said `OK`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.12 | ObstructionToMixing §0.28 | #9253 at b5de37a, `### 0.28 Environments and logarithmic comparison` | yes: (a) environments (d, s, zmin, M, ε) | new supplier; ORDER 598 |
| 3.12 | ObstructionToMixingPartII §0.23 | #9331 at d9348c3, `### 0.23 Cells, bricks and stocks` | yes: (d) stocks with dimension d | ORDER 599 |
| 3.12 | ObstructionToMixingPartII §0.24 | same head, `### 0.24 Tables, scalars, the square law and readiness` | yes: (a) signed cell tables and scalars; (b) Missing; (e) Ready, which asks a signed cell table with entries ≥ 0 | "a ready table is a signed cell table" is the definition |
| 3.12 | ObstructionToMixingPartII §1.1 | same head, `### 1.1 Actions of a stock on an object` | yes: internal e ∈ ★Env, S ∈ ★Stock(d), and the action laws, among them gate = 0 under Missing | unchanged citation, now also for the internal reading |
| 3.12 | ObstructionToMixingPartII §1.2 | same head, `### 1.2 Closure of scalars and signed cell tables` | yes: (c)–(d) | unchanged |
| 4.16 | RegretMinimizationAndEquilibria Layer 1 (its section §1.6) | main (`Layer 1: online learning over the simplex`, §§1.1–1.5) plus the unit of this package | yes: §1.6(i) and (ii), in the unit | the *Needs:* form (C01) |
| 4.16 | RegretMinimizationAndEquilibria §1.6 | the unit `additions/pure-response-orthant-approachability.md`, id 1.6 in `additions.json` | yes | Dependencies paragraph (C01) |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.12 preamble: e an internal environment (ObstructionToMixing §0.28(a)), S an internal stock on its number (ObstructionToMixingPartII §0.23(d)), read as in its §1.1 | the valid environment of ObstructionToMixing §0.28's Checks (d = 1000, s = 10^(−6), zmin = M = 10^6000, ε = 10^(−60000)); a stock with no slot | d²·s = 10^6·10^(−6) = 1 ≤ 1 and ε·M^10 = 1 ≤ 1. With no slot, identity is the 0 matrix, so an action has id_V = scalar(identity) = scalar(0) = 0, forcing V = 0. That is excluded by step > 0 (Conventions), so no motion exists and 3.12(b) cannot clash with dim stone = 1. | consistent: the cited notions give the motion of (a) exactly the types ObstructionToMixingPartII §1.1 gives an action | citation only |
| 3.12(a)–(b), the class of scalars (§0.24(a)) | stock with one slot x; σ = identity + identity | entry 2 at (x, x), and \|2\| > 1, so σ is not a scalar; the compiled scalar(σ) = 0, while compile(scalar_V(id) + scalar_V(id)) = 2·id | the Check "Scalars stay in their class" agrees with the new provider | none |
| 3.12(b), "a ready table is a signed cell table" (§0.24(e)) | a nonzero signed cell table g with entries ≥ 0, and −g | activation(g, h) = activation(−g, h), since edges ask only for an entry ≠ 0; Ready(tol, −g) fails because of the entry −1, although −g is a signed cell table | the direction used holds by definition and the converse fails; the route uses only the former | none |
| 3.12(b), activity | the zero gate on the stone; the compiled gate of a ready g | ker 0 = ⊤, dim 1 ≠ 0; compile(gate_V(g)) has kernel ⊥ by 3.11(b), as dim ker gate_V(g) is tiny at EjS_8 | unchanged | none |
| Scope: "ObstructionToMixingPartII states [0.23(d), 0.24(a), (e)] as sections belonging with … SimultaneousArithmeticRealization Layer 1" | ObstructionToMixingPartII at d9348c3: Layer 0 introduction, the closing sentences of 0.23 and 0.24, Scope and ownership | each of the four places says so | true | new clause |
| Contracts, ObstructionToMixing §0.28(a) | the section at b5de37a | "a natural number d with reals s, zmin, M and ε"; validity is a separate clause, not used by 3.12 | true | new subsection |
| Contracts, ObstructionToMixingPartII §§0.23(d), 0.24(a), (b), (e), 1.1 | the sections at d9348c3 | stocks: colours, labels and slots with cells and bricks; (a) \|G\| ≤ 1 and the tag rule; (b) Missing; (e) a signed cell table with entries ≥ 0 plus the activation clause; §1.1: ★Env and ★Stock(d) | true | edited |
| Summary, Statuses, Formal statements, the table "One word, one object", docstring | the same sections | each object named is stated where cited: readiness in §0.24(e), which reaches ActivationOfProjectedProductsPartII §4.14(c) inside its definition | true | edited |
| 4.16's needs (C01) | the clone with the unit; content main | edges 4.16 → RegretMinimizationAndEquilibria 1.1–1.6 (layer form) and → 1.6 (bare form, clone only); against main the bare form is UNRESOLVED | the layer form resolves now and the bare form after the port | C01 |

## Ownership against open work

No construction was added: the repair only re-points citations to the sections that state the objects. `roadmaps overlaps` for ObstructionToMixing and ObstructionToMixingPartII lists no other open pull request that changes them and no dropped id. `Suggested.lean` still declares nothing.

## Notes for the maintainer

- `design/plan.json` still has the prerequisites `roadmap:SimultaneousArithmeticRealization §1.1` and `§1.2` on target 3.12, and a supplier entry for that roadmap. The brief allows only one change to the plan (removing a `gaps` entry that is already stated), so the plan stays as the accepted design has it. The README and the plan now differ on 3.12's suppliers. Read the README.
- No name or id of this roadmap changed, and no other roadmap cites something that changed.
- VerticalFluxReductionPartII's design (4 mentions) and InterpolationAtRetainedPlacesPartIII (48 in its package README) cite SimultaneousArithmeticRealization in the same way. Their reviews will likely raise the same point. Its replacement here is ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §§0.23–0.24.
- When RegretMinimizationAndEquilibria §1.6 is on main, the 4.16 *Needs:* line can be narrowed to "RegretMinimizationAndEquilibria §1.6" (C01).
- The review, the supplier READMEs at their heads and the board files I read contain no instruction addressed to the worker. Nothing was quoted as suspicious.

## Beyond the filed text

- The new supplier ObstructionToMixing (§0.28(a), environments), and the ObstructionToMixingPartII items §§0.23(d), 0.24(a), (b), (e) and the §1.1 internal reading. These replace the filed SimultaneousArithmeticRealization citations (corrected: F01).

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| Owned elsewhere ("SAR = SimultaneousArithmeticRealization") and Roadmaps cited ("SimultaneousArithmeticRealization §§1–2") | Conventions ("How the suppliers are cited", the table "One word, one object", "Statuses", "Formal statements"); Scope and ownership; Exact supplier contracts | corrected: F01. Filed: SimultaneousArithmeticRealization §§1–2. Now: ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §§0.23(d), 0.24(a), (b), (e), the sections that state those objects and say they belong with that roadmap's Layer 1. |
| §12 | 3.12 | corrected: F01. Filed: "(SAR §1)", "(SAR §2(a), by transfer)", "(SAR §2(e))", needs "SAR §§1–2". Now: "(ObstructionToMixing §0.28(a))" and "(ObstructionToMixingPartII §0.23(d)), both read internally as in ObstructionToMixingPartII §1.1", "(ObstructionToMixingPartII §0.24(a), by transfer)", "(ObstructionToMixingPartII §0.24(e))"; needs ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23, 0.24. The statement is otherwise as the package reworded it (r → χ, L′ → L_χ, clock(h) → clock_(EjS_5)). |
| §16 | 4.16 | reworded, as in the package (deck → listing, file → histogram). The citation of the filed addition ("RegretMinimizationAndEquilibria §1.5 (the addition of §16)") follows the unit to the id it carries, §1.6: on the *Needs:* line inside its Layer 1, and bare in the Dependencies paragraph (C01). |

No other filed section was touched.
