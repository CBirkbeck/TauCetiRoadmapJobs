# Review of AdmissiblePairsAndPadicHodgeStructures (pull request #4629 at 58e8cbd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `b1f845e`: §12.3 now proves, inside this roadmap, the comparison of the ordinary Katz–Igusa tower with the integral crystalline frames that was a gap asked of IgusaVarietiesAndTorsionConcentration, and the argument holds at the suppliers and at Liu–Zhu's theorems as cited. There is no finding. Two small corrections (the description does not mention this folder's change; seven inherited gaps remain) and one format note do not block; one question is put to the author, and nothing is left for a human to decide.

## C01 — The description says nothing of this folder, whose change drops a supplier and writes new mathematics

The description, as far as it is quoted, has no entry for AdmissiblePairsAndPadicHodgeStructures, and its general sentence "Text is moved, not rewritten, except the *Needs:* paragraphs" does not hold here: against `main` the folder removes the contract heading "From TauCetiRoadmap.IgusaVarietiesAndTorsionConcentration" with its gap on the ordinary Katz–Igusa monodromy, and §12.3's route gains a new argument in its place. A reader of the description would not learn that a supplier is dropped.

An entry such as this would be right: "AdmissiblePairsAndPadicHodgeStructures: no layer is divided. Its citations of VectorBundlesAndIsocrystals Layers 1 and 2 name §§1.1, 2.1 and 2.2. The comparison of the ordinary Katz–Igusa tower with the integral crystalline frames, asked of IgusaVarietiesAndTorsionConcentration on main, is proved in §12.3 (Liu–Zhu rigidity, PadicHodgeTheory §§7.1–7.2, VectorBundlesAndIsocrystals §6.1); that supplier contract and its gap are removed, and §§12.2–12.3, Layer 12's Dependencies and the contract for PadicHodgeTheory cite the new inputs."

## C02 — Untouched text: seven supplier gaps inherited from `main` are still declared

The README still carries, each with a "What … must provide" contract: `gap:adjoint-kernel-and-orbit-differential`, `gap:strict-field-serre-openness`, `gap:localized-period-module-descent`, `gap:observable-subgroup-embedding`, `gap:rational-rigidified-bkf-modifications`, `gap:arbitrary-field-full-rank-de-rham`, `gap:basic-hodge-type-uniformization`. The change removes the eighth and touches none of these. The repair for each is the one §12.3 now shows: state it as a new section at the end of the named supplier layer and cite it, or state it in this roadmap if it is special to it. (This pull request adds ReductiveGroups §3.6 on the kernel of the adjoint representation; the first gap could cite it.)

## N01 — Untouched text: sources are cited by line numbers of a text extraction, and library declarations by file line numbers

"HKII line 2882" under §12.3 and "LiuZhu line 89 and LiuZhu line 1154" in the references are examples; a reader holding the arXiv version cannot resolve them, and each stands beside a theorem, section or printed-page locator and can be deleted. The sentence the change adds to §12.3 cites Liu–Zhu by theorem and printed page only, which is the right form.

## Questions for the author

- In §12.3, "every classical fibre of V=Λ[1/p] is the rational Tate module of the étale quotient of the p-divisible group of an elliptic curve with good ordinary reduction": does S contain the cusps? HodgeTateAndCanonicalSubgroups §5.1 includes boundary charts, where the fibre comes from a Tate curve and not from an elliptic curve with good reduction. The conclusion is unaffected (Liu–Zhu's Theorem 1.3 needs one de Rham classical point, and at a cusp `H_m^∨=ℤ/p^m` is still unramified), so "every" could read "a". I could not decide it because the README does not say whether S is the open or the compactified ordinary locus.

## Previous findings

The previous review (of `b1f845e`) had no finding (no R-numbered point). Its other remarks:

- C01 (eight inherited gaps) — partly repaired: `gap:ordinary-katz-igusa-monodromy` is gone, its comparison "is proved here" in §12.3; seven remain, carried as C02.
- N01 (extraction and library line numbers) — not repaired, untouched text: carried as N01.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| §12.3: `Isom(ℤ_p,Λ)=I` with `Λ=lim E[p^m]/H_m` | `p=2`, `m=1,2,3`; `p=3`, `m=1,2`; Tate curve | README Check: degrees 1,2,4; supplier §5.1: `p^{m−1}(p−1)` = 1,2,4 and 2,6; Tate curve `H_m=μ_{p^m}`, quotient `ℤ/p^m` on both sides | Agree; `H_m^∨=A^∨[p^m]/H_m^⊥` reduces to `E[p^m]/H_m` at F=ℚ |
| §12.3: V de Rham with trivial filtration | étale quotient versus the wrong model `H_m` itself | quotient: unramified, Hodge–Tate weight 0, `gr⁰` of rank 1; `lim H_m=ℤ_p(1)`: weight ≠ 0, lattice `tB_dR⁺`-type, not `V⊗B_dR⁺` | The text takes the quotient; the wrong model is excluded by weight zero |
| §12.3: Liu–Zhu applied | Theorem 1.3 and Theorem 3.9(iii)–(iv) hypotheses | source: k finite over ℚ_p, X geometrically connected (1.3); smooth connected with one de Rham classical point (3.9). README: S, Λ descend to a finite extension of ℚ_p | Hypotheses met; weights equal at every classical point |
| §12.3: `M0=V⊗B_dR⁺`, `E_dR=V⊗O`, `b=1`, `G_b(ℚ_p)=ℚ_p×` | rank 1, filtration jump only at 0 | PadicHodgeTheory §7.2: de Rham means `L⊗B_dR⁺=M(E)`; trivial filtration gives `M(E)=M0`; modification by the same lattice is the identity; `Aut` of the unit isocrystal is `ℚ_p×` | Agree |
| §12.3: frame torsor `Isom(ℚ_p,V)=I×_(ℤ_p×)ℚ_p×` | fibre over a geometric point | `ℚ_p×=⊔_{n∈ℤ} p^n ℤ_p×`; component `n=0` is `Isom(ℤ_p,Λ)=I`; slope-zero equivalence `L↦L⊗O`, inverse `H⁰` | Agree with §12.2's Check (components indexed by ℤ, fibre ℤ_p×) |

Rows for untouched statements stand as in the previous review, of `b1f845e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §12.2, §12.3 | HodgeTateAndCanonicalSubgroups §5.1 | yes, on main, "Igusa torsors of the dual canonical subgroup and the ordinary inverse tower" | yes | `H_m^∨`, the `(𝒪_F/p^m)^×`-torsors, the pro-étale `𝒪_p^×`-tower over `X(0)`, degree `p^{m−1}(p−1)` at F=ℚ |
| §12.2, §12.3 | AlgebraicModularFormsAndSerreWeights §3.5, The Igusa interpretation | yes, on main, `### 3.5` | yes | unchanged citation; full finite-level unit monodromy |
| §12.3 | PadicHodgeTheory §§7.1–7.2 | yes, on main | yes | §7.1: `M(E)`, the lattice `M0` of the trivial filtration; §7.2: de Rham lisse sheaves, `L⊗B_dR⁺=M(E)`, pullback |
| §12.3, Layer 12 Dependencies | VectorBundlesAndIsocrystals §6.1, Slope-zero bundles and E-local systems | yes, at this head, under `### 6.1` | yes | exact tensor equivalence between E-local systems and bundles with all slopes zero |
| contract "From TauCetiRoadmap.PadicHodgeTheory" | PadicHodgeTheory §7.2 | yes | yes | "de Rham lisse sheaves" is §7.2's second paragraph |

- Source locators checked against the text: 2 (LiuZhu Theorem 1.3 on printed p. 2, LiuZhu line 89; Theorem 3.9 beginning on p. 24 with parts (iii)–(iv) on p. 25, LiuZhu lines 1154–1173); both support the use.
- Cross-roadmap citations resolved: 5 (table above); the removed supplier is named nowhere else in the README, and IgusaVarietiesAndTorsionConcentration does not name this roadmap.
- Against the merge base: 13 layers kept, none retitled; one heading removed, a supplier-contract heading, not a layer or item; no other roadmap cites it.
- Automatic checks at this head: all passed; dependency check `depcheck: 27 roadmaps, 132 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdmissiblePairsAndPadicHodgeStructures/Suggested.lean` exits 0 with no output; the file is unchanged and declares nothing, so there was no one-tactic probe or `#check` comparison to run.
- Seeded sample: none of the 15 targets falls in a changed passage (12.1 is cited by the new text but unchanged).
- Outside the folder: every other changed file lies in a roadmap folder the pull request owns; the other open pull request changing this folder (#5417) merges cleanly.
- Pull request text: title and description read against this head; result in C01.

Overlap check: read BunGAndNewtonStrata, HeckeStacksAndLocalShtukas, PadicHodgeTheoryPartII; nothing shared. The first two supply this roadmap; the "admissible pairs" of PadicHodgeTheoryPartII are `(b,μ)` pairs, a different object.

Source independence: changed passages only; 1 passage (the new argument of §12.3) compared with 2 sources (LiuZhu at Theorems 1.3 and 3.9, HKII §10.1), none shared: the argument is the roadmap's own derivation; largest share of locators HKII; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap plans Howe–Klevdal, Admissible pairs and p-adic Hodge structures I and II (2023): the two-lattice CM criterion and transcendence of the de Rham lattice (I), and the bi-analytic Ax–Lindemann theorem (II). Rests on the README's summary and its HKI and HKII citations.

## Not verifiable

- The description's tree-wide counts (48 unsectioned → 0, the unresolved and cycle counts) were not recomputed; no sentence about this folder depends on them.
- The description as quoted is cut in its entry for VectorBundlesAndIsocrystals; what follows the cut was not read, so an entry for this folder after it would answer C01.

## Source issues

- none

## For the human reviewers

- none
