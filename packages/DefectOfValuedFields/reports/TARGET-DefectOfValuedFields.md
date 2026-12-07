# Report: TARGET-DefectOfValuedFields

**Verdict: design**, name `DefectOfValuedFields`, base none. The target plans a theory that no roadmap
on main, no open roadmap pull request, no board package and no other open target owns. It builds on
LocalFieldsRamificationPartII and AxKochenErshov, but it does not continue either in its own
direction, so it is a new roadmap and not a Part II.

## What I read

- The full filed statement. The brief truncates it, so I read issue #26490 of the board repository,
  which has all nine layers, the consumed-roadmap list, the prerequisites P1–P7, the "Not in scope"
  list and the sources. I also read the full statements of the nine other open targets (#26489,
  #26491–#26497, #26506).
- On main: LocalFieldsRamificationPartII (Conventions, Layers 1, 2, 3.2–3.5, 5.1–5.3, Downstream
  consumers, Scope and ownership), AxKochenErshov (Conventions, Layers 1–3, §5.6, Scope),
  AdicCoefficientsAndComparisonsPartII §5.2a, AbhyankarLemma §0.1, PadicallyClosedFields §§0.2–0.3,
  ClassicalAdicEtaleCohomology §5.3, and the defect passages of EtaleCohomologyFoundations §F.0.A1,
  K2SymbolsBrauer §10.27, EtaleDualityAndPerverseSheavesPartII §1.3, QuadraticFormInvariantsPartII
  and PerfectoidSpaces. I checked that every section the target cites exists: §RD.0.47,
  FunctionFieldArithmetic §3.1, RigidAnalyticGeometry §§0.2 and 8.2, NewtonPolygons Layer 1.
- The libraries at their pins (Mathlib and Tau Ceti, the `RingTheory/Valuation`,
  `Topology/Algebra/Valued`, `Henselization`, `FieldTheory/ArtinSchreier` and `Japanese` files).

## Consolidation with the board (step 0)

- **LocalUniformization** (#26494) is the only target that touches this one, and it is a consumer.
  Its "Consumed" list takes from this target the dictionary, (1.1)–(1.3), (2.7), the opening of
  Layer 6, (6.1), (6.5)(a)–(c) and (7.3)(a). Its "Not in scope" list leaves the defect, the stability
  theorem, inertial generation, henselian rationality and tame hulls here. The two share only the
  prerequisite P1, which neither owns: it is an amendment to LocalFieldsRamificationPartII §5.3.
  There is no merge.
- **ReesValuationsAndNormalizedBlowUps** (#26489) covers integral closure of *ideals* in noetherian
  rings, with valuative criteria, not finite extensions of valuation rings.
  **AdditivePolynomialsAndWoundUnipotentGroups** (#26491) touches Artin–Schreier theory only through
  FunctionFieldArithmetic §3.1, and this target excludes additive polynomials.
  **NormalizedLinksAndModelFunctions** (#26497) covers real semivaluations. The other five targets
  (weighted blow-ups, toric factorization, cone complexes, foliations, weighted resolution) do not
  meet valued-field theory. None of them is an overlap.
- The board-packages index lists no package under review, and the folder list has no package on
  defect, tame fields or deeply ramified fields.

## Ownership search (step 1)

I ran `roadmaps grep` over main and the 374 open heads for: `defectless`, `algebraically maximal`,
`Kuhlmann`, `deeply ramified`, `IsTameField`, `immediate extension`, `henselian rational`,
`Ostrowski`, `valuation transcendence basis`, `Artin.Schreier defect`. I also grepped main directly
for: defect extension, independent/dependent defect, stability theorem, inertial generation,
transcendence defect, valuation basis, initial index, ramification ideal, and the differentials of
valuation rings. Findings:

- **LocalFieldsRamificationPartII** uses the word defect only to explain why `e·f = [L : K]` fails
  (Conventions; §2.4 Checks; Worked examples). It proves the degree formula only for finite tame
  extensions of henselian fields (§2.4). It defines no defect, no defectless field and no algebraic
  maximality. It owns `IsTameField` (Temkin's convention, no henselian hypothesis, §2.7), which this
  roadmap must use rather than redefine.
- **AxKochenErshov** owns maximal and algebraically maximal fields (§2.3). Its Scope excludes
  "positive residue characteristic beyond the unramified and finitely ramified cases (tame and
  separably tame fields …)". It cites K10a only for one example (§3.5 Checks).
- **AdicCoefficientsAndComparisonsPartII §5.2a** defines *stability* for analytic fields (complete,
  height one) as "every finite extension is defectless". It is a neighbour that this roadmap's
  general predicate specializes to. §5.2a also has an analytic "deeply ramified" condition,
  `k° = p k° + (k°)ᵖ`, inside its uniformization hypothesis. That is a different predicate from
  Gabber–Ramero's Definition 6.6.1, which (5.2) uses. The design should either state the comparison
  or name the two differently.
- **EtaleCohomologyFoundations §F.0.A1**, **K2SymbolsBrauer §10.27** and
  **ClassicalAdicEtaleCohomology §9.3** use "defectless" as a hypothesis on discrete valuations.
  They are instances, not owners.
- **EtaleDualityAndPerverseSheavesPartII §1.3** owns Epp's theorem, a neighbour of (6.5)(d) for
  complete traits. **RigidAnalyticGeometry §0.2** owns weak stability, a different notion.
- **Libraries:** no defect, defectless, immediate-extension, distance, pseudo-Cauchy or tame-field
  declaration exists in Mathlib or Tau Ceti. Every library name the target consumes exists at the
  pins: `Valuation.addValValueGroup` (`RingTheory/Valuation/ToAdditive.lean`, values in the
  additive form of Mathlib's `valueGroup v`), `TauCeti.ArtinSchreier`,
  `TauCeti.Ring.IsJapanese`, `TauCeti.Henselization.algebra`, `TauCeti.ConvexSubgroup`,
  `Valuation.coarsenByUnits`, `TauCeti.Place.ramificationIdx`, `TauCeti.ramificationIndex`,
  `Ideal.sum_ramification_inertia`, `Algebra.IsIntegral.finite`, `Valued.extensionValuation`.
- `roadmaps overlaps` for LocalFieldsRamificationPartII and AxKochenErshov: no open pull request
  changes either; the closest open roadmaps in vocabulary (EtaleDualityAndPerverseSheavesPartII
  revisions, PadicExtensionFamilies, AlgebraicCurves) do not treat general valued fields.
  PadicExtensionFamilies (#2944) is about local fields only.
- `roadmaps resolve` on `target.md`: no cross-roadmap citation and no Lean name found nowhere.

So the verdict is not `duplicate`.

## Part II or design (step 2)

LocalFieldsRamificationPartII is the closest base. Its direction is the ramification tower, the
splitting theorem and Temkin's tameness theorem. Its final targets do not lead to the defect, and
its Downstream-consumers list does not mention one. This roadmap starts a different theory: the
defect, algebraic maximality, distances, the classification of Artin–Schreier defect, function
fields and integral closures. It uses LocalFieldsRamificationPartII as a supplier through
§§1.1–1.4, 2.1–2.7, 3.2, 3.5, 4.1 and 5.1–5.3. Verdict: `design`.

## Generality (step 3)

The filed statement is already at the generality of the sources: arbitrary Krull valuations, no
henselian hypothesis in the definitions, and the trivial valuation included. I found no
special-case wording to lift. Two restrictions are correct and needed, and I checked both:

- (2.6)(c) restricts the Rzepka–Szewczyk theorem to nontrivially valued fields. RS Theorem 1.2
  (RS line 58) and Theorem 4.14 (RS line 746) are printed without that hypothesis. Their proof
  reduces to Theorem 1.1, which assumes a nontrivial valuation (RS line 48). The unrestricted
  statement is false: a trivially valued imperfect field of characteristic `p` is henselian and
  has only defectless algebraic extensions. It is not roughly tame, because its core field is
  itself and its residue field is not perfect (RS Proposition 4.5, line 479). `target.md` records
  this as part of final target 4.
- The `p > 1` of Layers 4–5 is not a restriction, since the defect is 1 when `p = 1`.

## Decisions on the prerequisites

- **Owned here, not requested upstream:** P2 (the distance `dist(z, K)`, `v(z − K)`, `∼_K` and
  their rules) and P3 (separable-algebraically maximal fields and their henselianity). No roadmap
  defines them, so owning them here creates no second definition. AxKochenErshov never uses them.
  P3's henselianity is immediate from LocalFieldsRamificationPartII §1.3, since `Kʰ/K` is
  separable algebraic and immediate. Planning them upstream would make AxKochenErshov carry
  material it does not consume.
- **Amendments to their owners, as filed:** P1, P4, P7 (LocalFieldsRamificationPartII §§5.3,
  3.5, 1.1), P5 (§RD.0.47) and P6 (PadicallyClosedFields §0.3). P5 and P6 extend predicates their
  owners already define, so defining them here would duplicate those predicates. P1 is shared with
  LocalUniformization; P4 and P7 are ramification theory.
- **The `addValValueGroup` comparison** goes to NewtonPolygons Layer 1, the roadmap that lists
  `Valuation.addValValueGroup` among its additive-valuation inputs. The target names this owner
  only as "the owner of `Valuation.addValValueGroup`"; I identified it.

## Sources

The operator holds every open source in the local sources folder. Fetching by arXiv id picked up
the local copies. I recorded 21 certified `operator-local` entries in `sources.toml`: K10a,
K19c, K10b, K11, K11b, K16, K19, KR23, CKR, KK05, KK09, KN, BCK, RS, CN, D23, GR03, G68, T13 and
Kbook. I also hand-recorded six uncertified entries cited by locator: Endler 1972, Ostrowski 1935,
Zariski–Samuel II, Bourbaki AC VI, Warner 1989 and Delon 1981. The service gave Endler's book a
DOI that Crossref did not confirm (HTTP 404), so I removed the DOI and URL from that entry.
`sources check` reports 0 problems. No text is missing, so `needs-references.toml` is not written.

The two author's versions of K10a, dated 7.1.2011 and 24.2.2020 (operator-local files
`CIASECDF.pdf` and `CIASECDCOR.pdf`), belong under the same key K10a. Its `version_note` records
the numbering shift in §4.

Spot checks of the headline locators, in the worker's extractions:

- K10a Theorem 1.1 (K10a line 88), Theorem 1.2 (line 147), Theorems 1.4, 1.6, 1.8 (lines 226,
  233, 240), Corollary 2.2 (line 300), Corollary 2.10 (line 493), Theorem 2.19 (line 747),
  Lemma 3.1 (line 997), Theorem 3.5 (line 1075), Proposition 4.2 (line 1157), Theorem 4.6
  (line 1314), Corollary 4.7 (line 1396).
  - **Refinement:** Corollary 4.7 proves only one direction ("no dependent Artin–Schreier defect
    extension ⇒ immediate purely inseparable extensions lie in the completion"). The converse is
    Theorem 4.6 b) and Proposition 4.4 (lines 1318, 1189). `target.md` cites both.
- K10a Lemma 2.27: the arXiv v1 wording at line 895 is "if `va ≥ 0` then `vϑ = va`", which is false
  when `ϑ ≡ 1` modulo the maximal ideal. The author's versions state it for `vϑ > 0`
  (`CIASECDF.txt` line 856, dated at line 26; `CIASECDCOR.txt` line 865, dated at line 22). This
  confirms the filer's note.
- K10b Theorem 1.1 (K10b line 69), Corollary 1.2 (line 91), Theorem 1.3 (line 126), Corollary 1.4
  (line 139), Corollary 2.12 (line 387), Theorem 2.14 (line 399, proved by reference to Endler
  (18.2) and to Kuhlmann's book, line 403), Corollary 2.15 (line 408).
- K11 (1.2) (line 100), (2.1) (line 173), Example 3.1 (line 331), Theorem 3.3 (line 352), Theorem
  3.16 (line 562), Theorem 3.26 (line 807), Lemma 4.17 (line 965), Open problem (HR) (line 1389).
- KN (9) (line 188), (10) (line 212), §2.2 (line 244; Lemma of Ostrowski, line 246), §2.3
  (line 361).
- K16 Lemma 3.1 (line 559), Theorem 3.2 (line 567). RS Theorems 1.1, 1.2, 4.14 (lines 48, 58, 746).
  K19 Theorems 1.2, 1.3, Proposition 1.5, Theorem 1.6 (lines 94, 102, 137, 140). KK05 Corollary 3.3
  (line 291), Theorem 3.4 (line 301). KR23 Proposition 1.14 (line 399), Proposition 3.7
  (line 1005), Proposition 3.9 (line 1093). K11b Theorem 1.1 (line 48; "weakly distinguished"
  defined at line 28).
- CKR condition (8) (line 144), Theorems 1.2, 1.3, 1.4 (lines 97, 137, 170). CN Theorem 2.1
  (line 202), attributed there to Endler Theorem 18.6. D23 Theorem 1.2 (line 80).

I did not re-derive the filer's other corrections: K10a Lemma 2.17(1), KR23 Lemma 2.2(1) and
Theorem 3.4, KN Proposition 1.1, the prolongation count of (4.1) in characteristic 0, and the
passage from `K` to `K(ζ_p)` in CKR Theorem 1.3. They are listed under Risks for the design to
settle.

## Risks carried to the design

1. Final target 2 (the henselization criterion) has a complete written proof only in an
   unpublished draft (Kbook Theorem 11.12).
2. Six amendments to roadmaps on main are needed before Layer 6 (P1) and (2.7) (P4) can close.
3. The henselization of a valued field (LocalFieldsRamificationPartII §1.3) is not yet a valued
   field in the pinned libraries. `Suggested.lean` should therefore state defectlessness by
   `Σ eᵢfᵢ = [L : K]` rather than by `d`.
4. The scope is large (nine layers). If it is split, the parts LocalUniformization needs must not
   be delayed.

## Untrusted text

The issue bodies and roadmap files I read contained no instruction addressed to the reader (no
commands, credentials or requests to change files). Nothing suspicious to quote.
