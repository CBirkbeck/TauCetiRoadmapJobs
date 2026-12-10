# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `88b1f7a`. The change replaces the declared gap for canonical reduction to the motivic Galois group in §§2.5 and 6.3, the Layer 2 and Layer 6 dependencies, the scope paragraph and the MotivesAndAlgebraicCycles contract with a citation of MotivesAndAlgebraicCycles §6.13, which this pull request adds. I read §6.13 against both uses. It states the closed immersion, the stabilizer description over all representations, the equivalence that carries the G-object to restriction, conjugation under a change of trivialization, and the compatibilities with scalar extension and quotients. Its hypotheses cover §6.3 on a disconnected base as well, because §6.2 gives `End(1)=Q_p` and a faithful fibre functor there. No finding. There are three small corrections and one format note, all about text this pull request does not touch, and nothing is left for a human to decide.

## C01 — Untouched text: §0.5 (lines 143, 157, 167, 2082, 2084) reaches the completed field and the vanishing of twisted invariants only through PadicPeriodRings §§2.1 and 2.8, not through §§1.1–1.2 and 1.9, which prove them

This correction is carried over from the previous review. It is not repaired: line 143 still reads "PadicPeriodRings §§2.1, 2.8 give C^Gamma=K0 and the vanishing of every nonzero cyclotomic twist". An implementer who follows the *Needs:* line of §0.5 is sent to §2.8, whose own prerequisites are all of §§2.1–2.7. Yet PadicPeriodRings §1.1 constructs `C_K` with its action for every `K` of its Conventions, §1.2 proves `C_K^{G_K}=K`, and §1.9 proves `tateSen_H0` in the same generality. Its §2.8 says that the new assertion there is the character criterion.

The citations remain true. A smaller citation would cite "PadicPeriodRings §§1.1–1.2 and 1.9" for the completed field, its action and `tateSen_H0`, beside or in place of "§§2.1, 2.8".

## C02 — Untouched text: eight supplier gaps inherited from `main` remain declared

The README still declares these gaps: `gap:adjoint-kernel-and-orbit-differential` (line 189), `gap:strict-field-serre-openness` (583), `gap:ordinary-katz-igusa-monodromy` (1925, 1933, 1943, 1993), `gap:localized-period-module-descent` (2048), `gap:observable-subgroup-embedding` (2058), `gap:rational-rigidified-bkf-modifications` (2136), `gap:arbitrary-field-full-rank-de-rham` (2146) and `gap:basic-hodge-type-uniformization` (2200).

I found no statement of the adjoint kernel or of observable stabilizers in ReductiveGroups, and no Serre openness in PadicHodgeTheory, at this head. Each gap is repaired in the same way as the one this pull request closes: state it as a new section at the end of the named supplier layer and cite it, or state it here if it is special to this roadmap. The description's reason for leaving `rational-rigidified-bkf-modifications` open is consistent with the suppliers: RelativeFarguesFontaine already cites AInfCohomology (its §6.4 *Needs:* line) and has a §6.15.

## C03 — Untouched text: the library pins named in the supplier contracts are not the repository's pins

The contracts say "Use Mathlib at `1b1ccf4b…`" (line 2028) and "Use Tau Ceti at `2fd255d…`" (line 2037). The manifest of this head, which is `main`'s, pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. A reader who checks a contract at the stated commit reads a different library from the one the file is built against. At the pin, the Isocrystal declarations that line 2030 cites at lines 112, 131 and 137 stand at lines 111, 130 and 136 of `Mathlib/RingTheory/WittVector/Isocrystal.lean`. The fix is to update both commits, or to drop them and the line numbers and keep each declaration's name and file.

## N01 — Untouched text: the README cites its sources by the line numbers of a text extraction (229 occurrences, such as "HKI line 1663", "HKII line 1869")

No reader holding the published or arXiv version can resolve these numbers. Every one of them sits beside the theorem, section or page locator that a reader can use, so they could be deleted.

## Previous findings

- None. The previous report raised no finding. Its small correction C01 is not repaired (the passage is unchanged) and is listed again above as C01.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §2.5 (line 446): change of trivialization by `g` conjugates the group; §6.13 item 4 | `G=GL₂`, `A(V_std)=Q_p(1)⊕Q_p(0)`, `ψ` and `wψ` with `w` the permutation matrix | `H=G_m` embedded as `diag(t,1)`; with `wψ`: `w·diag(t,1)·w⁻¹=diag(1,t)` | Agrees; only the conjugacy class is intrinsic |
| §2.5 Check: a nonsplit extension `E` of `1` by `1` has group `G_a`; §6.13 item 2 | stabilizers of subobjects of `A(V)` for `V=V_std`, `V_std⊕1` | the line `e₁⊂E` gives Borel; the graph of `1→E` in `E⊕1` forces `a=1`; the graph of `E→1` forces `d=1`; image `[[1,u],[0,1]]` | Agrees; needs all `V`, as item 2 says |
| §6.3 (line 976): §6.13 applied to `(AdmPair^neutral(Y),ω_y)`, `Y` disconnected | `Y=Spd C⊔Spd C` | §6.2: `End(1)=Q_p` (fixed isocrystal maps), `ω_y` faithful; a naive local-system category would give `Q_p²` and non-faithful `ω_y` | Hypotheses of §6.1 hold; citation covers the use |
| §6.13 item 1: `ρ_ψ` is a closed immersion | `G=G_m`, `A(χ)=Q_p(2)` | `⟨A⟩`= even Tate objects, `H=G_m`, `ρ_ψ=id`; the group of all Tate objects maps by `t↦t²` (not a closed immersion) | Agrees; shows why `⟨A⟩`, not `C`, is used |
| Contract (line 2114): compatibility with quotients, §6.13 item 6 | `G=GL₂`, `A(V_std)=Q_p(1)⊕Q_p(0)`, `π=det` | `A∘π*` sends the standard character to `Q_p(1)`, `H_Q=G_m`; `det(diag(t,1))=t`, surjective onto `H_Q` | Agrees |
| Conventions: a trivialization over the base field exists (needed by §6.13) | `PGL₂`, quaternion torsor `P` | `P(Q_p)=∅`, so no `ψ`; Kottwitz invariant 1 ≠ 0 = invariant of `B(PGL₂,[0])` | §6.13 needs `ψ`; the standard-fibre condition supplies it |
| Headline: two-lattice CM criterion (§3.4) | Tate pair `Q_p(1)` | `MG=G_m` (torus); `L_et=Fil¹`, `L_dR=Fil⁻¹`, both canonical lattices of filtrations over `Q_p-breve⊂C0` | Agrees (CM, both analytic) |
| Headline: minuscule Ax–Lindemann (§11.6) and three special notions (§9.5) | `G=GL₂`, `μ=(1,0)` | adjoint weights `{−1,0,1}`⊂`[−1,1]`: Hodge (≤1) and Hodge–Tate (≥−1) conditions both hold | Hypothesis consistent with Conventions |
| Headline: period-image density (§11.7) | `G` a torus | `Fl_[μ]` is a point; the image is that point, dense in every open set that it meets | Degenerate case holds |
| Locators of §6.3 (seeded sample) | HKII Def. 7.2.1, Lemma 7.5.1 | Def. 7.2.1 on printed p. 41 (HKII line 1869); Lemma 7.5.1 on pp. 46–47 (lines 2117–2126), (2) needs a geometrically connected rigid base | Agree |
| Locators of §2.5 | HKI §4.4, Thms 4.5.1, 5.3.1 | §4.4 p. 36 (HKI line 1663); 4.5.1 p. 38 (1762); 5.3.1 p. 43 (2013); canonical refinement is HKI §2.1.3 (line 558), matching §6.13 item 3 | Agree |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.5 (lines 446, 469) | MotivesAndAlgebraicCycles §6.13 | yes, added by this pull request | yes | items 1–4: closed immersion, stabilizers over all `V`, equivalence carrying `A` to restriction, conjugation by `G(K)` |
| §2.5 *Needs:* | MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 (and §§6.1–6.2, §6.8) | yes, on main | yes | neutral datum, reconstruction, closed-immersion and faithful-flatness criteria, tensor-Isom torsor |
| §2.5 *Needs:* | ReductiveGroups Layer 3 | yes | yes | closed subgroups and Hopf ideals |
| §2.5 *Needs:* | `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`, `TauCeti.HopfIdeal.exists_finite_subcomodule_exteriorPower_line_stabilizer` | yes, at pin `f98bd9c` | yes | tensor automorphisms as points; exterior-line stabilizer |
| §6.3 (lines 976, 999) | MotivesAndAlgebraicCycles §6.13 | yes | yes | applies on any `Y` by §6.2; neutrality of the reduction stays this roadmap's own argument |
| §6.3 *Needs:* | MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 (and §§6.1–6.2, §6.8) | yes | yes | connectedness through the faithfully flat quotient |
| Layer 2 and Layer 6 Dependencies (lines 521, 1092) | MotivesAndAlgebraicCycles §6.13 | yes | yes | match the *Needs:* lines |
| Scope and ownership (line 2016) | MotivesAndAlgebraicCycles §6.13 | yes | yes | "imported from", single owner |
| Exact supplier contracts (lines 2114, 2116) | MotivesAndAlgebraicCycles §6.13 | yes | yes | all `V` (item 2), scalar extension (5), quotients (6), functors out of `C` (7); `ψ` over `K` |

- Downstream use: canonical reduction in the routes of §§8.4, 11.4 and 11.5, 4 clauses: neutral fibre datum → §6.2 with MotivesAndAlgebraicCycles §6.1; closed subgroup and reduction → MotivesAndAlgebraicCycles §6.13 items 1, 3; conjugacy under trivialization → §6.13 item 4; neutral form on connected `Y` → §6.3 (own).
- Folder change since `88b1f7a`: 16 lines of `README.md`, all replacing `gap:tannakian-canonical-reduction` with MotivesAndAlgebraicCycles §6.13. No heading, layer, item or Lean declaration was removed, added or renumbered (13 layers kept).
- Source locators read against the text: 6 (HKII Def. 7.2.1 and Lemma 7.5.1; HKI §§2.1.3 and 4.4, Thms 4.5.1 and 5.3.1). Only §6.3 of the seeded sample falls in changed text.
- Library declarations opened at the pins: `bialgHomOfFunctor` and `fiberIsoCorestrict` (`TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Functoriality.lean`), `pointsFunctorIsoTensorAutFunctor` (`…/Tannaka/GroupFunctor.lean`), `exists_finite_subcomodule_exteriorPower_line_stabilizer` (`…/ExteriorStabilizer/Character.lean`), and `WittVector.Isocrystal`, `IsocrystalHom`, `IsocrystalEquiv` (Mathlib `RingTheory/WittVector/Isocrystal.lean`).
- Cross-roadmap citations resolved: MotivesAndAlgebraicCycles §§6.1–6.3, 6.8 and 6.13 at this head; ReductiveGroups Layer 3; PadicPeriodRings §§1.1, 1.2, 1.9, 2.1 and 2.8 (for C01). MotivesAndAlgebraicCycles (order 99) precedes this roadmap (order 265), and both are on main.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 160 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output. The file has no declaration, so there was nothing for the one-tactic probe or a `#check` comparison, and its docstring still names §§2.5 and 6.3 among the statements that cannot be stated.
- Outside the folder: every other changed file is in a roadmap folder that belongs to this pull request. Open pull request #4629 also edits this README, in VectorBundlesAndIsocrystals citations on other lines; the two heads do not conflict in this folder.
- Pull request text read against this head: the title, the new-units row "MotivesAndAlgebraicCycles §6.13 … AdmissiblePairsAndPadicHodgeStructures (§6.13)", and the row leaving `rational-rigidified-bkf-modifications` open are all true. No section, headline, declaration or supplier of this folder is removed.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The change moves no object: canonical reduction to the reconstructed subgroup is owned by MotivesAndAlgebraicCycles §6.13 and only applied here.

Source independence: changed passages only. I compared 4 passages (the sentences of §§2.5 and 6.3, the scope sentence and the contract sentence) with 2 sources (HKI §§2.1.3 and 4.4, HKII §§7.2 and 7.5); none is shared. Largest share HKII, 154 of 229 extraction-line locators. Arrangement not compared: no layer is added, removed or reordered.

Research link: The roadmap formalises Howe–Klevdal's admissible pairs and p-adic Hodge structures (2023, parts I and II). It aims at the two-lattice CM criterion (HKI Theorem B), the bi-analytic Ax–Lindemann theorem and period-image density (HKII Theorems A and B, 9.1.3). This line rests on the README's scope paragraph and on HKI and HKII.

## Not verifiable

- The description is cut off in the copy I read, after the row for GrossZagierAndArithmeticHeightsPartII in the table of gaps left open. Its later rows do not concern this folder.

## Source issues

- **Misprint** in HKII at Definition 7.2.1, p. 41: the source writes the geometric point as a map from `Spd(C,C⁺)` to `S`; it should map to the base `Y`; affects nothing.

## For the human reviewers

- none
