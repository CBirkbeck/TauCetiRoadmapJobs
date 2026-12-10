# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #5304 at 82c775f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `88b1f7a`. The change replaces the declared gap for canonical reduction to the motivic Galois group, in §§2.5 and 6.3, the Layer 2 and Layer 6 dependencies, the scope paragraph and the MotivesAndAlgebraicCycles contract, with a citation of MotivesAndAlgebraicCycles §6.13, which this pull request adds. I read §6.13 at this head against both uses: its seven items give the closed immersion, the stabilizer description over all representations, the equivalence carrying the G-object to restriction, conjugation under a change of trivialization, and the compatibilities with scalar extension, quotients and tensor functors, and its hypotheses hold in §6.3 on a disconnected base because §6.2 gives `End(1)=Q_p` and a faithful fibre functor there. No finding. There are three small corrections and one format note, all on text this pull request does not touch; nothing is left for a human to decide.

## C01 — Untouched text: §0.5 (lines 143, 157, 167, 2082, 2084) reaches the completed field and the vanishing of twisted invariants only through PadicPeriodRings §§2.1 and 2.8, not through §§1.1–1.2 and 1.9, which prove them

Carried over from the previous review; the passage is unchanged. Line 143 reads "PadicPeriodRings §§2.1, 2.8 give C^Gamma=K0 and the vanishing of every nonzero cyclotomic twist". An implementer who follows the *Needs:* line of §0.5 is sent to §2.8 and its chain of prerequisites, although PadicPeriodRings §1.1 already constructs `C_K` with its Galois action for every `K` of its Conventions, §1.2 proves `C_K^{G_K}=K` there, and §1.9 proves `tateSen_H0` (`H⁰(G_K, C_K(i))=0` for `i≠0`) in the same generality; §2.1 itself opens by using "the general action and fixed-point theorems of §§1.1–1.2".

The citations are true. A smaller one would name "PadicPeriodRings §§1.1–1.2 and 1.9" for the completed field, its action and the vanishing, beside or in place of "§§2.1, 2.8".

## C02 — Untouched text: eight supplier gaps inherited from `main` remain declared

The README still declares `gap:adjoint-kernel-and-orbit-differential` (lines 189, 2056), `gap:strict-field-serre-openness` (583, 2144), `gap:ordinary-katz-igusa-monodromy` (1925, 1943, 1993, 2192), `gap:localized-period-module-descent` (2048), `gap:observable-subgroup-embedding` (2058), `gap:rational-rigidified-bkf-modifications` (2136), `gap:arbitrary-field-full-rank-de-rham` (2146) and `gap:basic-hodge-type-uniformization` (2200), each with a "must provide" contract.

At this head ReductiveGroups states neither the adjoint kernel nor observable stabilizers, and PadicHodgeTheory has no Serre openness theorem. Each is repaired as the one this pull request closes: state it as a new section at the end of the named supplier layer and cite it, or state it here if it is special to this roadmap. The description's reason for leaving `rational-rigidified-bkf-modifications` open agrees with the suppliers: RelativeFarguesFontaine cites AInfCohomology and has a §6.15 on modifications of trivial bundles.

## C03 — Untouched text: the library commits named in the supplier contracts are not the repository's pins

The contracts say "Use Mathlib at `1b1ccf4b…`" (line 2028) and "Use Tau Ceti at `2fd255d…`" (line 2037); the manifest of this head pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. A reader who checks a contract at the stated commit reads a different library from the one the file is built against: line 2030 puts `WittVector.Isocrystal`, `IsocrystalHom` and `IsocrystalEquiv` at lines 112, 131 and 137 of `Mathlib/RingTheory/WittVector/Isocrystal.lean`, and at the pin they stand at 111, 130 and 136. Update both commits, or drop them and the line numbers and keep each declaration's name and file.

## N01 — Untouched text: the README cites its sources by line numbers of a text extraction (229 occurrences, such as "HKI line 1663", "HKII line 1869")

No reader holding the arXiv or published version can resolve them. Each stands beside a theorem, section or printed-page locator that a reader can use, so they can simply be deleted.

## Previous findings

- None: the previous report raised no finding. Its small corrections C01–C03 and format note N01 concern untouched text, are not repaired (the folder is unchanged since that head) and are listed again above.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §2.5 (line 446): changing the trivialization by `g` conjugates the group; §6.13 item 4 | `G=GL₂`, `A(V_std)=Q_p(1)⊕Q_p(0)`, `ψ` and `wψ`, `w` the swap | `ρ_ψ(H)={diag(t,1)}`; `ρ_{wψ}(H)=w·diag(t,1)·w⁻¹={diag(1,t)}` | Agrees; only the conjugacy class is intrinsic |
| §2.5 Check: nonsplit extension `E` of `1` by `1` has group `G_a`; §6.13 item 2 | subobjects of `A(V)` for `V=V_std`, `V_std⊕1` | line `e₁⊂E` gives Borel `[[a,u],[0,d]]`; graph of `1→E` in `E⊕1` forces `a=1`; graph of `E→1` forces `d=1`; image `[[1,u],[0,1]]` | Agrees; all `V` are needed, as item 2 says |
| §6.3 (line 976): §6.13 applied to `(AdmPair^neutral(Y),ω_y)`, `Y` disconnected | `Y=Spd C⊔Spd C` | §6.2: isocrystal maps globally fixed, so `End(1)=Q_p` (not `Q_p²`) and `ω_y` faithful | Hypotheses of MotivesAndAlgebraicCycles §6.1 hold; citation covers the use |
| §6.13 item 1: `ρ_ψ` is a closed immersion | `G=G_m`, `A(χ)=Q_p(2)` | `⟨A⟩`= sums of `Q_p(2n)`, `H=G_m`, `ρ_ψ=id`; the group of the whole Tate category would map by `t↦t²`, kernel `μ₂` | Agrees; shows why `⟨A⟩`, not `C` |
| Contract (line 2114): quotients, §6.13 item 6 | `G=GL₂`, `A(V_std)=Q_p(1)⊕Q_p(0)`, `π=det` | `A∘π*(std)=Q_p(1)`, `H_Q=G_m`; `det(diag(t,1))=t` surjects onto `H_Q` | Agrees |
| Conventions: a trivialization over `Q_p` exists, as §6.13 requires | `G=PGL₂` | `H¹(Q_p,PGL₂)=Z/2≠0`: a tensor-Isom torsor may have no rational point; the standard-fibre condition of line 976 gives one | §6.13 needs `ψ`; the roadmap supplies it |
| §6.13 item 7 against §2.5 "Under the basic-pair equivalence MG identifies with MT" | `Φ` an equivalence | closed immersion `G_{ω′|⟨Φ∘A⟩}→H` and its inverse direction both exist: isomorphism | Consistent |
| Headline: two-lattice CM criterion (§3.4) | Tate pair `Q_p(1)` | `MG=G_m`, a torus; both lattices are filtration lattices defined over `Q_p-breve` | Consistent (CM) |
| Headline: minuscule Ax–Lindemann (§11.6) | `G=GL₂`, `μ=(1,0)` | adjoint weights `{−1,0,1}⊂[−1,1]` | Minuscule hypothesis consistent |
| Locators of §2.5 | HKI §4.4; Thms 4.5.1, 5.3.1 | §4.4 on printed p. 36 (HKI line 1663); 4.5.1 on p. 38 (1762), trivialization `ω_ét∘G=ω_std` assumed; 5.3.1 on p. 43 (2013) | Agree |
| Locators of §6.3 | HKII Def. 7.2.1; Lemma 7.5.1 | Def. 7.2.1 on printed p. 41 (HKII line 1869), locally spatial `Y`, connected linear `G`; Lemma 7.5.1 pp. 46–47 (2117–2126), part (2) needs a geometrically connected rigid base | Agree |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.5 (lines 446, 469) | MotivesAndAlgebraicCycles §6.13 | yes, added by this pull request | yes | items 1–4: closed immersion, stabilizers over all `V`, equivalence carrying `A` to restriction, conjugation by `G(K)` |
| §2.5 *Needs:* | MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 (also as §§6.1–6.2, §6.8) | yes, on main | yes | neutral fiber datum, reconstruction, closed-immersion and faithful-flatness criteria, tensor-Isom torsor |
| §2.5 *Needs:* | ReductiveGroups Layer 3 | yes | yes | closed subgroups |
| §2.5 *Needs:* | `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`, `TauCeti.HopfIdeal.exists_finite_subcomodule_exteriorPower_line_stabilizer` | yes, at pin `f98bd9c` | yes | points as tensor automorphisms; exterior-line stabilizer |
| §6.3 (lines 976, 999) | MotivesAndAlgebraicCycles §6.13 | yes | yes | applies on any `Y` by §6.2; neutrality of the reduction remains this roadmap's argument |
| §6.3 *Needs:* | MotivesAndAlgebraicCycles §§6.1–6.3 and 6.8 (also as §§6.1–6.2, §6.8) | yes | yes | connectedness recognition in characteristic zero (§6.3) |
| Layer 2 and Layer 6 Dependencies (lines 521, 1092) | MotivesAndAlgebraicCycles §6.13 | yes | yes | match the *Needs:* lines |
| Scope and ownership (line 2016) | MotivesAndAlgebraicCycles §6.13 | yes | yes | "imported from"; single owner |
| Exact supplier contracts (lines 2114, 2116) | MotivesAndAlgebraicCycles §6.13 | yes | yes | all tensor constructions (item 2), scalar extension (5), quotients (6); `ψ` over the base field |

- Downstream use: canonical reduction as consumed by §§8.4 and 11.4, 4 clauses: neutral fibre datum → §6.2 with MotivesAndAlgebraicCycles §6.1; closed subgroup and reduction → MotivesAndAlgebraicCycles §6.13 items 1 and 3; conjugacy under trivialization → §6.13 item 4; neutral form on connected `Y` → §6.3 (own).
- Folder change since `88b1f7a`: 16 lines of `README.md`, each replacing `gap:tannakian-canonical-reduction` or its contract with MotivesAndAlgebraicCycles §6.13. No heading, layer, item or Lean declaration removed, added or renumbered (13 layers kept). The folder and MotivesAndAlgebraicCycles are unchanged since the head the previous review read.
- Source locators read against the text: 5 (HKI §4.4, Theorems 4.5.1 and 5.3.1; HKII Definition 7.2.1 and Lemma 7.5.1). No target of the seeded sample falls in changed or affected text.
- Library declarations opened at the pins: `bialgHomOfFunctor`, `fiberIsoCorestrict` (`TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Functoriality.lean`), `pointsFunctorIsoTensorAutFunctor` (`…/Tannaka/GroupFunctor.lean`), `exists_finite_subcomodule_exteriorPower_line_stabilizer` (`…/ExteriorStabilizer/Character.lean`), `WittVector.Isocrystal`, `IsocrystalHom`, `IsocrystalEquiv` (`Mathlib/RingTheory/WittVector/Isocrystal.lean`).
- Cross-roadmap citations resolved at this head: MotivesAndAlgebraicCycles §§6.1, 6.3, 6.13 and its consumer line for this roadmap; PadicPeriodRings §§1.1, 1.2, 1.9, 2.1, 2.8; RelativeFarguesFontaine §6.15. MotivesAndAlgebraicCycles (position 99) precedes this roadmap (position 265) in the merge order; both are on main.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 143 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output. The file declares nothing (its docstring names §§6.2–6.4 among the headlines not statable for want of neutral admissible families), so there was nothing for the one-tactic probe or a `#check` comparison.
- Outside the folder: every other changed file lies in a roadmap folder that belongs to this pull request. The other open pull request that touches these roadmaps conflicts with this one only in other folders' READMEs.
- Pull request text against this head: the title, the new-units row "MotivesAndAlgebraicCycles … AdmissiblePairsAndPadicHodgeStructures (§6.13)" and the row leaving `rational-rigidified-bkf-modifications` declared are true of this folder. No section, headline, declaration or supplier of it is removed.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The change moves no object: reduction to the reconstructed subgroup is owned by MotivesAndAlgebraicCycles §6.13 and applied here.

Source independence: changed passages only; 4 passages compared (the sentences of §§2.5 and 6.3, the scope sentence, the contract sentence) with 2 sources (HKI §4.4 and Theorems 4.5.1, 5.3.1; HKII §§7.2 and 7.5), none shared; largest share HKII, 154 of 229 extraction-line locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: The roadmap plans Howe–Klevdal's admissible pairs and p-adic Hodge structures (2023, parts I and II): the two-lattice CM criterion and transcendence of the de Rham lattice (part I), and the bi-analytic Ax–Lindemann theorem with period-image density (part II). Rests on the README's summary and on HKI and HKII as read.

## Not verifiable

- The description's table of declarations left open is cut off in the copy available to this review, after the row for GrossZagierAndArithmeticHeightsPartII; the one row about this folder precedes the cut and was read.
- Deligne–Milne, Proposition 2.21, cited by MotivesAndAlgebraicCycles §6.13: not among this roadmap's recorded sources; its page was not checked here (the statement used is the standard closed-immersion and faithful-flatness criterion, already cited by that roadmap's §6.3 on main).

## Source issues

- **Misprint** in HKII at Definition 7.2.1, p. 41: the source writes the geometric point as a map from `Spd(C,C⁺)` to `S`; it should be to the base `Y` of the definition; affects nothing.

## For the human reviewers

- none
