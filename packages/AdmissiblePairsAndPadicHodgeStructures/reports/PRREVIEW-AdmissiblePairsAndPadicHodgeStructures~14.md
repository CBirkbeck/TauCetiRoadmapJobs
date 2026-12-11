# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #5304 at 04ccaa5)

**Verdict:** accepted

**Summary.** An incremental re-review whose subject is the pull request's title and description: the folder has not changed since `82c775f`, and MotivesAndAlgebraicCycles §6.13, the one section its change against `main` cites, is word for word as the previous review read it. The title and every sentence of the description that concerns this folder agree with this head: the count of 35 closed declarations (32 citations and 3 statements in consumers), the 46 new units in 17 suppliers, the 37 README files, the row giving MotivesAndAlgebraicCycles §6.13 to this roadmap, and the row that leaves `rational-rigidified-bkf-modifications` declared. No finding. Three small corrections and one format note, all on untouched text and carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: §0.5 (lines 143, 157, 167, 2082, 2084) reaches the completed field and the vanishing of twisted invariants only through PadicPeriodRings §§2.1 and 2.8, not through §§1.1–1.2 and 1.9, which prove them

Carried over; the passage is unchanged. Line 143 reads "PadicPeriodRings §§2.1, 2.8 give C^Gamma=K0 and the vanishing of every nonzero cyclotomic twist". An implementer who follows the *Needs:* line of §0.5 is sent to §2.8 and its chain of prerequisites, although PadicPeriodRings §1.1 already constructs `C_K` with its Galois action, §1.2 proves `C_K^{G_K}=K`, and §1.9 proves `H⁰(G_K, C_K(i))=0` for `i≠0` in the same generality.

The citations are true. A smaller one would name "PadicPeriodRings §§1.1–1.2 and 1.9" beside or in place of "§§2.1, 2.8".

## C02 — Untouched text: eight supplier gaps inherited from `main` remain declared

The README still declares `gap:adjoint-kernel-and-orbit-differential` (lines 189, 2056), `gap:strict-field-serre-openness` (583, 2144), `gap:ordinary-katz-igusa-monodromy` (1925, 1943, 1993, 2192), `gap:localized-period-module-descent` (2048), `gap:observable-subgroup-embedding` (2058), `gap:rational-rigidified-bkf-modifications` (2136), `gap:arbitrary-field-full-rank-de-rham` (2146) and `gap:basic-hodge-type-uniformization` (2200), each with a "must provide" contract.

Each is repaired as the one this pull request closes: state it as a new section at the end of the named supplier layer and cite it, or state it here if it is special to this roadmap. The description accounts for the one that falls in this batch (`rational-rigidified-bkf-modifications`, which it places in RelativeFarguesFontaine next to §6.15 to avoid a cycle); the other seven are declared against suppliers outside the batch.

## C03 — Untouched text: the library commits named in the supplier contracts are not the repository's pins

The contracts say "Use Mathlib at `1b1ccf4b…`" (line 2028) and "Use Tau Ceti at `2fd255d…`" (line 2037); the manifest of this head pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. Line 2030 puts `WittVector.IsocrystalHom` and `WittVector.IsocrystalEquiv` at lines 131 and 137 of `Mathlib/RingTheory/WittVector/Isocrystal.lean`; at the pin they stand at 130 and 136. Update both commits, or drop them and the line numbers and keep each declaration's name and file.

## N01 — Untouched text: the README cites its sources by line numbers of a text extraction (more than 200 occurrences, such as "HKI line 1663", "HKII line 1869")

No reader holding the arXiv or published version can resolve them. Each stands beside a theorem, section or printed-page locator, so they can simply be deleted.

## Previous findings

- None: the previous report raised no finding. Its small corrections C01–C03 and format note N01 concern untouched text, are not repaired (the folder is unchanged since `82c775f`) and are listed again above.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §2.5 (line 446) and §6.3 (line 976): reduction to `H` via MotivesAndAlgebraicCycles §6.13 items 1–2 | `G=G_m²`, `A(χ₁)=A(χ₂)=Q_p(1)` | `⟨A⟩`= sums of `Q_p(n)`, `H=G_m`, `ρ_ψ(t)=(t,t)`; stabilizers of all lines of `A(χ₁⊕χ₂)=Q_p(1)²`: `(t₁,t₂)` fixes the diagonal iff `t₁=t₂` | Agrees: image is the diagonal, a closed connected subgroup |
| §2.5: changing the trivialization conjugates; §6.13 item 4 | same `A`, `g∈G(Q_p)` | `G` commutative: `int(g)=id`, `ρ_{gψ}=ρ_ψ`; both sides give the diagonal | Agrees |

The rows for the remaining statements stand as in the previous review, of `82c775f`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.5 (lines 446, 469) | MotivesAndAlgebraicCycles §6.13 | yes, at this head, unchanged since `82c775f` | yes | items 1–4 |
| §6.3 (lines 976, 999) | MotivesAndAlgebraicCycles §6.13 | yes | yes | applies on any `Y` through §6.2; neutrality stays this roadmap's |
| Layer 2 and Layer 6 Dependencies (lines 521, 1092), Scope (2016), contracts (2114, 2116) | MotivesAndAlgebraicCycles §6.13 | yes | yes | items 2, 5, 6 for tensor constructions, scalar extension, quotients |

- Folder change since `82c775f`: 0 lines. Change against `main`: 16 lines of `README.md` (9 insertions, 7 deletions), each replacing `gap:tannakian-canonical-reduction` or its contract with MotivesAndAlgebraicCycles §6.13; no heading, layer, item or Lean declaration removed, added or renumbered (13 layers kept).
- Suppliers changed since `82c775f`: MotivesAndAlgebraicCycles (§§7.20, 7.25–7.27 and the Tau Ceti contract paragraph; §6.13 and the consumer line for this roadmap untouched) and AInfCohomology (Layer AI.1 and contract text; §§AI.2.2–AI.2.3, which this roadmap names, untouched). Nothing this roadmap cites moved.
- Pull request text against this head, recomputed: 46 new units (4+9+4+5+6+3+1+2+1+1+1+1+2+3+1+1+1) in 17 suppliers; 20 consumers, two of them also suppliers, and two further roadmaps give 37 README files, which is the diffstat (40 files, three of them `Suggested.lean`); 32+3 = 35 closed, and 32+3+2+17+45 = 99 requests. The row "MotivesAndAlgebraicCycles … AdmissiblePairsAndPadicHodgeStructures (§6.13)" and the not-closed row for `rational-rigidified-bkf-modifications` (still declared at line 2136, untouched by the diff) are true. No section, headline, declaration or supplier of this folder is removed, and none is left unstated.
- Library declarations opened at the pins: `WittVector.IsocrystalHom`, `WittVector.IsocrystalEquiv` (`Mathlib/RingTheory/WittVector/Isocrystal.lean`), `TauCeti.Tannaka.bialgHomOfFunctor` (`TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Functoriality.lean`).
- Source locators: none falls in changed text (no text changed); the five of §§2.5 and 6.3 stand as read at `82c775f`. No target of the seeded sample lies in a changed passage.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 143 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. MotivesAndAlgebraicCycles (position 99) precedes this roadmap (position 265); both are on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output. The file declares nothing, so there was nothing for the one-tactic probe or a `#check` comparison.
- Outside the folder: every other changed file lies in a roadmap folder that belongs to this pull request. The other open pull request that touches these roadmaps conflicts with this one only in six other folders' READMEs, none in this folder.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. Reduction to the reconstructed subgroup is owned by MotivesAndAlgebraicCycles §6.13 and applied here.

Source independence: changed passages only; no passage changed since `82c775f`, so none was compared anew (the 4 passages of the change against `main` were compared with 2 sources, HKI and HKII, at `82c775f`, none shared); largest share HKII; arrangement not compared, since no layer is added, removed or reordered.

Research link: The roadmap plans Howe–Klevdal's admissible pairs and p-adic Hodge structures (2023, parts I and II): the two-lattice CM criterion and transcendence of the de Rham lattice (part I), and the bi-analytic Ax–Lindemann theorem with period-image density (part II). Rests on the README's summary and on HKI and HKII as read.

## Not verifiable

- The description's table of declarations that are not closed is cut off in the copy available to this review, inside the row for AlgebraicTopologyPartII `semialgebraic-ext-stalk`; the one row about this folder precedes the cut and was read. What follows the cut was not checked.
- Deligne–Milne, Proposition 2.21, cited by MotivesAndAlgebraicCycles §6.13: not among this roadmap's recorded sources; its page was not checked here.

## Source issues

- **Misprint** in HKII at Definition 7.2.1, p. 41: the source writes the geometric point as a map from `Spd(C,C⁺)` to `S`; it should be to the base `Y` of the definition; affects nothing.

## For the human reviewers

- none
