# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 16 lines changed since `0aacbae`. Both earlier findings are repaired: the `*Needs:*` line of §11.6 is now read with all four of its sections, including strong multiplicity one for isobaric sums (§AL.3.7.2), and the Layer 10 Dependencies lists carry their signs. Two small corrections and no format note, none blocking: the Layer 10 Dependencies line still differs from its sections' `*Needs:*` lines in four ids, and two untouched sentences of §10.16 still cite a whole layer under the wrong layer id. Nothing is left for a human to decide.

## C01 — The Layer 10 Dependencies line still differs from the `*Needs:*` lines of its sections in four ids

A layer's Dependencies paragraph says which sections its sections need; for Layer 10 (line 4440) the two lists still disagree, so a reader cannot tell which is meant. Reading both with the repository's section reader: the Dependencies line cites AutomorphicLFunctionsAndLocalFactors §AL.3.6.1, which no `*Needs:*` line of Layer 10 cites, and lacks §AL.3.3.1 (cited by §10.29), §AL.3.3.5 (cited by §10.16) and §AL.3.6.2 (cited by §10.27). Layers 5, 6 and 11 now agree exactly. On the same line, the group "§§AL.2.1.4, AL.2.1.5 and AL.2.2.4 — Godement–Jacquet standard functions" labels §AL.2.2.4, Casselman's newvector theorem for `GL₂`, as a Godement–Jacquet section.

Write `§§AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.3.5, AL.3.6.2, AL.3.7.1` in the Rankin–Selberg group of that line (or keep §AL.3.6.1 if a section of Layer 10 does use the pole criterion, and add it to that section's `*Needs:*` line), and "Godement–Jacquet standard functions and `GL₂` newvectors" for the last group.

## C02 — Untouched text: §10.16 (lines 4065 and 4071) still cites the whole layer AL.2 for a unit of AL.3, and the supplier contract keeps three whole-layer citations

Two sentences of §10.16 cite "AutomorphicLFunctionsAndLocalFactors AL.2, **Generic finite-place newforms**". That unit is §AL.3.3.5; the `*Needs:*` line of §10.16 has it correctly. The entry under "Automorphic and harmonic analysis" (line 5830) likewise still opens with "AL.1, …", "AL.2, …" and "AL.4, …" as whole layers, and the reader takes an edge to the whole of AL.1 from it. The description says the pull request replaces whole-layer citations "across `AL.0`–`AL.5` with the specific results each roadmap uses"; in this folder these four remain. Either write `§AL.3.3.5` in the two sentences and the section ids in the contract entry (those of the Layer 10 Dependencies line serve), or say in the description that prose outside `*Needs:*` and Dependencies lines was left as it was.

## Previous findings

- R01 — repaired: "AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 for the signed Asai factors, …; AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.7.1 and AL.3.7.2 for …"; all four ids are read. Layer 10 lists now `§§AL.1.2.1, …` and `§§AL.2.1.4, …`.
- R02 — repaired: §11.6 cites "§§AL.3.6.1, AL.3.7.1 and AL.3.7.2 for the Rankin–Selberg pole criterion and cuspidal and isobaric strong multiplicity one"; Layer 11 Dependencies has `AL.3.7.1–AL.3.7.2`.
- C01 — partly repaired: Layers 5 and 11 agree with their sections; Layer 10 keeps §AL.3.6.1 and lacks §§AL.3.3.1, AL.3.3.5, AL.3.6.2. Written again as C01.
- C02 — repaired: "Uniqueness from strong multiplicity one (… §§AL.3.7.1 and AL.3.7.2); cuspidality criterion from the Rankin–Selberg pole count (… §AL.3.6.1)".
- C03 — repaired: "§§AL.3.2.3, AL.3.3.1–AL.3.3.2, AL.3.6.1–AL.3.6.3 and AL.3.7.1–AL.3.7.2, …, gives generic Rankin–Selberg theory and strong multiplicity one for isobaric sums".
- C04 — repaired: the sentence reads "of AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3 and AL.3.5.3", and the `*Needs:*` line of §11.0f lists `AL.3.5.3`.
- C05 — repaired: the description's merge-order paragraph says "Land this PR before #3027 and #4629".
- C06 — not repaired: "AutomorphicLFunctionsAndLocalFactors AL.2, **Generic finite-place newforms**" stands at lines 4065 and 4071. Written again as C02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §11.6 `*Needs:*` line as read mechanically | repository reader on line 4697 | written: AL.4.2.5, AL.3.6.1, AL.3.7.1, AL.3.7.2; read: the same four, all resolved | agree | none |
| §11.6 uniqueness of constituents | `N=2`, `ψ=χ₁⊞χ₂` | `ψ` is not cuspidal on `GL₂`; AL.3.7.2 determines the multiset `{χ₁,χ₂}` from almost all unramified components; now cited | covered | none |
| Layer 5 Dependencies against §5.2 | edge sets read | Dependencies: AL.3.2.3, AL.3.3.2, AL.3.6.2; sections: the same three. AL.3.6.2 Check: `ε(s)=5^(1/2−s)` over `ℚ(√5)`, value 1 at `s=1/2` | agree | none |
| §6.26 route | titles of AL.3.6.1, AL.3.7.1, AL.3.7.2 | uniqueness ↔ AL.3.7.1–2 (strong multiplicity one); pole count ↔ AL.3.6.1 (pole criterion); `*Needs:*` line has the same three | agree | none |
| Layer 10 Dependencies | reader on line 4440 | 15 AL ids read (8 of AL.1, 3 of AL.2, 4 of AL.3), all resolved; Dependencies-only: AL.3.6.1; sections-only: AL.3.3.1, AL.3.3.5, AL.3.6.2 | 4 differ | C01 |
| §11.0f `m=1` input | roots `(a,b)`, `(c,d)`, twist `z`; equal rank `n=m=2` | AL.3.5.3 unfolds the equal-rank integral to `∏_v Ψ_v(s)`; AL.3.2.3 gives `2·2=4` roots `zac,zad,zbc,zbd`; §11.0f Check: four roots | agree | none |
| Layer 11 Dependencies against sections | edge sets read | Dependencies: 13 AL ids; `*Needs:*` lines of Layer 11: the same 13 | agree | none |
| Supplier contract, line 5830 | ids against titles | ids now include AL.3.2.3 and AL.3.7.1–2 (titled Strong multiplicity one); reader takes one edge, to all of AL.1 | ids agree; whole layers remain | C02 |

The rows of untouched statements stand as in the previous review, of `0aacbae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | global functional equation, unitary cuspidal pair over a number field; §5.2 cites it |
| §6.26 (route) | AutomorphicLFunctionsAndLocalFactors §§AL.3.7.1, AL.3.7.2 | yes, each | yes | uniqueness |
| §6.26 (route) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | pole criterion |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3 | yes, each | yes | unramified and ramified local Tate theory (§10.1) |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1–AL.1.3.5 | yes, all five | yes | local `ε`, `γ`, functional equation, Gauss sum, explicit `ε` |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.1.6.1 | yes | yes | epsilon comparison (§10.27) |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.1.5 | yes, each | yes | standard factor and Godement–Jacquet functional equation (§10.29) |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.2.2.4 | yes | yes | Casselman's newvector theorem (§10.16); label on the line is of AL.2.1 (C01) |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2, AL.3.7.1 | yes, each | yes | untouched part of the line |
| Layer 10 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | exists; no section of Layer 10 cites it | C01 |
| §11.0f (statement) | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.5.3 | yes, each | yes | local factor; global unfolding, equal rank included |
| §11.0f | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | added to the `*Needs:*` line |
| §11.0f | AutomorphicSpectralTheory §§1.2–1.15a | yes, both ends of the range (1.2 Eisenstein series in the convergence chamber; 1.15a Fredholm continuation) | yes | range holds 1.4 intertwining integrals and 1.5 constant-term formula; untouched part of the `*Needs:*` line |
| §11.0f | AutomorphicSpectralTheory Layer 4 | yes (Automorphic spectral completeness) | yes | automorphic spectrum; untouched part of the line |
| §11.0f | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes (Jacquet functors and parabolic induction) | yes | modulus character, its square root and normalised induction; untouched part of the line |
| §11.6 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes | signed Asai factors |
| §11.6 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.7.1 | yes, each | yes | pole criterion; cuspidal strong multiplicity one |
| §11.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | isobaric sums: multiset of constituents determined |
| Layer 11 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.3, AL.3.3.2, AL.3.5.3, AL.3.6.1–AL.3.6.3, AL.3.7.1–AL.3.7.2, AL.3.8.1, AL.3.9.5–AL.3.9.6 | yes, each | yes, each | equals the union of the sections' lists |
| Layer 11 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 | yes | yes | untouched |
| Supplier contracts (line 5830) | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1–AL.3.3.2, AL.3.6.1–AL.3.6.3, AL.3.7.1–AL.3.7.2 | yes, each | yes | whole layers AL.1, AL.2, AL.4 remain beside them (C02) |

- Source locators checked against the text: 0. None of the fifteen seeded targets (3.13, 3.14, 3.20, 6.1, 6.8, 6.17, 6.27, 10.2, 10.6, 10.17, 10.19, 10.20, 10.24, 12.5, 12.10) lies in a changed passage; the change adds no locator and no source.
- Cross-roadmap citations resolved: 29 section headings of AutomorphicLFunctionsAndLocalFactors at this head (AL.1.2.1, 1.2.3, 1.3.1–1.3.5, 1.6.1, 2.1.4, 2.1.5, 2.2.4, 3.1.2, 3.2.3, 3.3.1, 3.3.2, 3.3.5, 3.5.3, 3.6.1–3.6.3, 3.7.1, 3.7.2, 3.8.1, 3.9.5, 3.9.6, 4.2.5, and the dropped 1.1.2, 1.5.1, 2.4.1); statements of AL.3.5.3, AL.3.6.2 and AL.3.7.2 read again.
- Library declarations opened: 0; the change names none.
- Record kept: 15 layers at the merge base, 15 at the head; no heading, layer, item or Lean declaration removed, added or retitled.
- Fingerprints: 86 units of this folder change, all recorded and read as editorial; the change to each is a citation of another roadmap's sections narrowed from a layer on `main`, no hypothesis or conclusion touched.
- Dependency check: `depcheck: 55 roadmaps, 213 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean` exits 0 with no output; the file declares nothing, so there is no `#check` comparison and no one-tactic probe to make.
- Changes outside the folder: only the roadmap folders the pull request owns and its fingerprint-change record. `metadata.toml` has `core = true`.
- Overlap check: read IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII, AutomorphicGaloisRepresentationsPartII; nothing shared (as in the previous review; the change adds no object and drops no id).

Source independence: changed passages only; 8 changed lines compared, all of them citations of another roadmap's sections, no source prose added and none shared; the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap states the fundamental lemma by Ngô's method (Ngô 2010; Laumon–Ngô 2008), smooth transfer (Waldspurger 2006), stable trace formulas for unitary groups and Igusa varieties (Shin 2010, 2011) and unitary packets (Kaletha–Mínguez–Shin–White 2014); from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them, not opened again here: Ngô, Publ. Math. IHÉS 111 (2010); Laumon–Ngô, Ann. of Math. 168 (2008); Shin, Ann. of Math. 173 (2011); Arthur–Clozel, Princeton University Press 1989.

## Not verifiable

- Whether this head still conflicts with pull request #3027 in this README was not re-tested by a trial merge; the description now states the order.
- Ownership against open pull requests was checked only for the three roadmaps named in the overlap line; the change states no new object.

## Source issues

- none

## For the human reviewers

- none
