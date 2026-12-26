# Review of AffineConformalEmbeddings (pull request #7705 at c768c64)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired: §4.2 now cites FiniteTypeAVOARealization §0.5 for the braided equivalence between extension modules and local modules, and keeps as its own targets only the verification of that section's hypotheses and the identification of its extension modules with the ordinary `U`-modules; the hypotheses match those the cited section states at the head of its pull request. The five new Source lines were read against their texts and each supports what it is cited for. There is one format note, not blocking, and nothing is left for a human to decide.

## N01 — §2.3 is the one section of the earlier list that still names no source

§§2.4, 3.3, 3.4 and 5.3 now carry Source lines; §2.3 (local nilpotence of `j(x)_n`, line 199) has none. Its route is complete, so nothing is unsupported. If no text states it in this form, a clause saying that the statement is derived from AffineLieAlgebraTensorCategories §0.3 by the route given would tell a reader not to look for one.

## Previous findings

- R01 — repaired: "the braided equivalence of FiniteTypeAVOARealization §0.5 applies to it with `C = Ord(V)`"; the `*Needs:*` line, the supplier contracts and the Scope list (owned and outside) follow, and Scope says how §1.1 differs from §0.1 there.
- C01 — repaired: the description now reads "is cited from FiniteTypeAVOARealization §0.5. That roadmap is new in #6778", and no longer names §§10.5–10.6.
- C02 — partly repaired: Source lines added to §§2.4, 3.3, 3.4 and 5.3, each verified below; §2.3 has none (N01).
- N01 — repaired: both references carry "Comm. Math. Phys." with volume, year and pages.
- N02 — repaired: the docstring of `existsUnique_vacuumHom` states "the README's level `k` for the basic form `(-,-)` is the central value `k` for `Φ = -(-,-)`".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 4.2 hypotheses of the cited §0.5 | `A = Res U`; `U = V` | unit = inclusion `V → U`, injective; weights of `U` integral, so `θ_A = 1`; `U = V`: `A = 𝟙`, `C_A^loc = C`, identity | holds | none |
| 4.2 "restrictions lie in `Ord(V)`" = ordinary `U`-modules | same conformal vector | `L_0^V = L_0^U` on every weak `U`-module (§3.2), so grading, finiteness and lower bound are the same condition on both sides | holds | none |
| 3.3 Source (Biswas–Mukhopadhyay §2.2, identity (2.2)) | `sp₆`, `g₂` | `4·21/(4+4) = 21/2 = 210/(1+19)`; `4·14/(4+4) = 7 = 91/(1+12)`; index `h∨ = 4` in both | holds | none |
| 3.4 Source (AKMPP Thm 3.1, tables) | `so₈ ⊕ so₇ ⊂ so₁₅`; `so₇ ⊕ so₇ ⊂ so₁₄` | `D₄ × B₃` in `B₇`: level 1 listed, `4 + 7/2 = 15/2 = 105/14`; ranks `3+3 < 7`, not equal rank, so not in the tables | "one even block" is right | none |
| 2.4 Source (Adamović–Perše §2) | — | source: the subalgebra generated in the simple algebra is a tensor product of unspecified quotients at levels `a_i k`; §2.4 proves they are simple | supports as cited | none |
| 5.3 Source (Lin–Wang–Zheng, proof of Thm 2.1) | `so₇^{⊕3} ⊂ so₂₁` | indices 4 and 1; `3 · 21/(1+5) = 21/2 = 210/20` | holds | none |
| Lean docstring of `existsUnique_vacuumHom` | `a = k`, `Φ = −(−,−)` | pin: `x₍₁₎y₍₋₁₎|0⟩ = −aΦ(x,y)|0⟩ = k(x,y)|0⟩`, README: `k(x,y)𝟙`; `Φ(jx,jy) = dΨ(x,y)` iff `−Φ(jx,jy) = d(−Ψ)(x,y)` | holds | none |

The rows for the untouched statements stand as in the previous review, of `09f294e`.

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.3 | AffineLieAlgebras §A2.2 | main | yes | the dual Coxeter number `h∨`, the basic form with `Killing = 2h∨κ0`, and the adjoint Casimir scalar `2h∨`, which the index `h∨` and the Casimir value `4h∨` on `𝔭` use |
| 4.2 | FiniteTypeAVOARealization §0.5 | head of #6778 | yes | commutative `A`, injective unit, `θ_A = id`, `C` any category of ordinary modules with the fusion structure; extension on `A`, braided equivalence with `C_A^loc`, same twist ([CKM1] Thm 3.65) |
| 4.2 | TensorGroupActionsAndEquivariantization §0.3 | main | yes | local modules, relative tensor product |
| 4.2 | TensorGroupActionsAndEquivariantization Layer 4 | main | yes | the correspondence of Huang–Kirillov–Lepowsky Theorems 3.2 and 3.4 |
| 4.2 | VertexOperatorAlgebrasAndTensorCategories Layers 1, 6, 8–10 | main | yes | ordinary modules, fusion products, braiding, twist |

- Source locators checked against the text: 5 new, in 5 sources (AdamovicPerse lines 152–159; BiswasMukhopadhyay lines 88–107; LZ lines 103–108; AKMPP lines 333–336 and 465–489; LWZ lines 109–113).
- Library declarations opened at the pin: `TauCeti.CurrentAlgebra.ncoeff_one_currentField_ncoeff_currentField_vacuum` (`TauCeti/Algebra/Lie/Current/Vacuum/Basic.lean`), whose right-hand side is `-(a * Φ x y) • vacuum`, as the docstring says.
- Cross-roadmap citations resolved: 5 rows above; FiniteTypeAVOARealization does not cite this roadmap, so the new edge creates no cycle.
- Automatic checks: none failed at this head. Rerun: the dependency check, `depcheck: 139 roadmaps, 683 edges, 0 problem(s)`; the section check, `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with AffineLieAlgebraTensorCategories and FiniteTypeAVOARealization read at the heads of the pull requests that add them.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings and nothing else; the diff changes one docstring and no statement.
- The pull request's text against this head: the description names the new supplier, its section, the pull request that adds it and the difference from its §0.1; no sentence contradicts the head. Nothing changed outside the folder; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read FiniteTypeAVOARealization (head of #6778), AffineLieAlgebraTensorCategories (head of #7192) and TensorGroupActionsAndEquivariantization (main). Shared: the braided equivalence between extension modules and local modules, owner FiniteTypeAVOARealization §0.5, cited here; closure under tensor products of regular algebras, stated as a package there (§0.1) and property by property with the construction here (§1.1), the difference said in Scope.

Source independence: changed passages only; 5 passages compared with 5 sources, none shared; the arrangement was not compared again, since the diff adds, removes and reorders no layer.

Research link: §§4.1–4.3 and Layer 5 are the étale algebras and branching rules that Lin–Zheng (2026, Lemma 4.1, Theorem 1.1) use for a fusion category of rank 48 without pivotal structure, and Lin–Wang–Zheng (2026, Theorem 2.1) for Witt classes; §3.1 is the criterion of Adamović–Perše (2013). Rests on the sources read.

Scope: mainstream mathematics — headlines rest on Adamović–Perše, Algebr. Represent. Theory 16 (2013); AKMPP, Comm. Math. Phys. 348 (2016); HKL, Comm. Math. Phys. 337 (2015); Kirillov–Ostrik, Adv. Math. 171 (2002), venues read from Crossref in the previous review. The diff adds one supporting preprint (Biswas–Mukhopadhyay) and no target. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Frenkel–Huang–Lepowsky (Mem. Amer. Math. Soc. 104, 1993), Proposition 4.7.2 and Theorem 4.7.4: not read; the README cites them as quoted by McRae.
- The published numbering of Adamović–Perše: the journal text is paywalled; the README cites arXiv version 2, which was read.
- Whether Biswas–Mukhopadhyay has appeared in a journal: not checked; the README cites the arXiv text, which was read.

## Source issues

- none

## For the human reviewers

- none
