# Review of TannakaDualityForStacks (pull request #7182 at ffcffb8)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repairs hold. §4.2 now states the comparison `O_U ⊗ O_V → O_{U ×_X V}` only for Tor-independent `U` and `V`, with the `𝔽_p` instance as a negative Check, and it constructs `O_U` from an adjoint that the cited sections supply, through a new presentability statement in §4.1 whose argument I checked step by step. There are one small correction and two format notes, none blocking; nothing beyond the usual approval is left for a human to decide.

## C01 — The new Check of §0.4 cites SchemeAndStackFoundations §5.7, which neither the supplier contract nor the description lists

The Check added to §0.4 (lines 219–225) compares the resolution property with the one "of SchemeAndStackFoundations §5.7". The list under "From SchemeAndStackFoundations" (lines 764–771) stops at Layers 0, 1 and 4, and the description says the roadmap "rests on SchemeAndStackFoundations Layers 0, 1 and 4". A reader of the contract does not learn that Layer 5 is read at all. Add to the contract "§5.7 (the resolution property of a scheme, for a Check of §0.4 only)"; the description's sentence then stays true as a statement about what the targets rest on.

## N01 — §4.2 cites EnhancedDerivedSheaves §E5:abstract.3 for a lax structure that section names only as "relative adjunctions"

The section lists relative adjunctions (HA §7.3.2) among what it takes over, and does not spell out that the right adjoint of a symmetric monoidal functor is lax symmetric monoidal. Would read "(the relative adjunctions of EnhancedDerivedSheaves §E5:abstract.3)" in line 584, so that a reader finds the item.

## N02 — The presentability argument of §4.1 asks for more than it needs, and its Needs line omits the algebraic spaces it uses

Line 563 lifts points along the atlas "after an étale cover", which needs étale-local sections of smooth surjections; lifting after a smooth cover is tautological (base change the atlas) and is all that QuasicoherentSheavesOnPrestacks §6.2 asks, a smooth cover being an fpqc cover. The Needs line could also name SchemeAndStackFoundations §§1.3–1.10 and 1.19 for the algebraic spaces and the smooth atlas.

## Previous findings

- R01 — repaired: "the comparison map `O_U ⊗ O_V → O_{U ×_X V}` is an equivalence when `U` and `V` are Tor-independent over `X`", the functor now only "fully faithful"; the `𝔽_p` Check is added.
- R02 — repaired: "`f_*` is the right adjoint of `f^*` … so `f_*` exists by the adjoint functor theorem (EnhancedDerivedSheaves §E3.2)", with presentability from §4.1 and the flat case cited to QuasicoherentSheavesOnPrestacks §5.4(b).
- C01 — repaired: "`Fun^{ex}_⊗(D(X)^c, Perf(S))`"; Convention 5 no longer restricts `Fun^{ex}_⊗` to small categories.
- C02 — repaired: "it has a right adjoint `f_*`, by the special adjoint functor theorem … and `f_*` is SchemeAndStackFoundations §1.22's pushforward when `f` is quasi-compact and quasi-separated".
- C03 — repaired: "flat and of finite presentation" in the Checks of §§0.1, 0.4 and 2.2.
- C04 — repaired: the description's third paragraph names #6898's §1.33 and the citations that follow a renumbering.
- N01 — repaired: "§§E5:abstract.1–E5:abstract.2, E5:presentability.1–E5:presentability.2".
- N02 — repaired: "of dimension `g ≥ 1`".
- N03 — repaired: the Check comparing §0.4 with SchemeAndStackFoundations §5.7 is added (see C01 for its listing).

## Verified sound

| statement | instances tried | values computed (README side / source or computed side) | result | change |
|---|---|---|---|---|
| §4.2 comparison map under Tor-independence | `X = Spec ℤ`, `U = V = Spec 𝔽_p`; `U` flat; `U = V = Spec ℚ` | `Tor_1^ℤ(𝔽_p, 𝔽_p) = 𝔽_p ≠ 0`: excluded, map `𝔽_p ⊗ᴸ 𝔽_p → 𝔽_p` not an equivalence; flat: `Tor_i = 0`; `ℚ ⊗ ℚ = ℚ` both sides | true; Künneth for Tor-independent qcqs morphisms, Stacks Lemma 36.23.1 (0FLQ) | none |
| §4.2 definition of `O_U` | closed immersion `Spec 𝔽_p → Spec ℤ`; `j : 𝔸²∖0 → 𝔸²` | `U` quasi-affine over qcqs `X` is qcqs, so `D(U)` presentable by §4.1; `f_*O = 𝔽_p` in `D(ℤ)`; `j` flat, §5.4(b) applies | true | N01 |
| §4.2 full faithfulness (classical) | BHL Lemma 2.4 (`D(X)` presentable), Theorem 2.3(1) | source: fully faithful and monoidal for derived products; README keeps full faithfulness, restricts monoidality | true | none |
| §4.2 negative Check | `𝔽_p ⊗_ℤ 𝔽_p`, `𝔽_p ⊗ᴸ_ℤ 𝔽_p` | `𝔽_p` in degree 0 / `H⁰ = H^{−1} = 𝔽_p` | true, separates the two statements | none |
| §4.1 presentability of `D(X)`, `X` qcqs stack | `X = BG`, atlas `Spec R`; `X` the doubled-origin plane; nerve term `Spec A ×_X Spec A` | term is a qcqs space (diagonal of `X` qcqs); its diagonal quasi-finite separated, so quasi-affine; étale affine atlas by 03H6; colimit over `Δ^op` is small | true; hypothesis of QuasicoherentSheavesOnPrestacks §3.4(b) met | N02 |
| §0.1 right adjoint of `f^*` | `f : ⊔_ℕ Spec ℤ → Spec ℤ` (not quasi-compact) | `f^*` cocontinuous on a Grothendieck abelian category; `f_* = ∏`, exists, does not preserve sums; §1.22 not needed | true | none |
| §0.4 Check on the two resolution properties | `Spec ℤ`, `⊕_ℕ ℤ`; finitely presented `F ↞ ⊕E_i` on quasi-compact `X` | `⊕_ℕ ℤ` not finitely generated, not a quotient of one finite free module; finite subsum surjects onto finite type `F` | true in both directions | C01 |
| §4.4 BHL Corollary 3.14 | `D(X)^c`, `Perf(S)` | both need only finite colimits; `Fun^{ex}_⊗` is the right symbol; Convention 5 agrees | true | none |
| §1.2 Fourier–Mukai Check | `g = 0`, `g = 1` | `g = 0` identity (monoidal), now excluded; `g = 1`: `O_A ↦ k(0)[−1]`, not the unit | true | none |
| Checks on `BG` (§§0.1, 0.4, 2.2) | `G = 𝔾_m`; `G` flat, not finitely presented | finitely presented: smooth atlas exists; otherwise excluded | true | none |

The rows for the statements this change does not touch stand as in the previous review, of `042160b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | SchemeAndStackFoundations §§1.18–1.22, 1.33 | yes (§1.33 in this pull request) | yes | §1.22 now cited for qcqs `f` only |
| §0.4 | SchemeAndStackFoundations §§0.2a, 1.21 | yes (this pull request, unchanged from main) | yes | §0.2a: quasi-affine morphisms; §1.21: quotient stacks `[X/R]`, used for `[U/GL_n]` and `BGL_n` |
| §0.4 | StackPointsAndResidualGerbes §0.4 | yes, main | yes | closed substacks correspond to quasi-coherent ideals; used for the filtration by closed substacks |
| §0.4 Check | SchemeAndStackFoundations §5.7 | yes, main | yes | `Chow.HasResolutionProperty`: finitely presented quotient of finite locally free; not in the contract list (C01) |
| §0.4 Check | TannakianCategories §1.1 | yes, main | yes | comodules over a flat Hopf algebra |
| §1.2 | SchemeAndStackFoundations §§1.1, 1.18 | yes (this pull request, unchanged from main) | yes | §1.1: `QCoh` is an fpqc stack (`qcoh_fpqc_descent`); §1.18: stacks in groupoids for the fppf topology, `yonedaEquiv` |
| §4.1 | QuasicoherentSheavesOnPrestacks §§2.4–2.5, 3.4, 5.3, 6.2–6.4 | yes, open head | yes | §3.4(b): presentable when the hypersheafification is a small colimit of representables; §6.2(b): classical quasi-affine-diagonal case with a flat fpqc atlas |
| §4.1 | AlgebraicModuliForArithmeticGeometry §7.7 | yes, main | yes | unchanged use |
| §4.1 | EnhancedDerivedSheaves §§E5:abstract.1–E5:abstract.2, E5:presentability.1–E5:presentability.2 | yes, main | yes | form of the range only |
| §4.2 | QuasicoherentSheavesOnPrestacks §2.3 | yes, open head | yes | every pullback preserves small colimits and is symmetric monoidal |
| §4.2 | QuasicoherentSheavesOnPrestacks §5.4 | yes, open head | yes | (b): flat maps representable by qcqs schemes; quasi-affine morphisms are such |
| §4.2 | EnhancedDerivedSheaves §E3.2 | yes, main | yes | adjoint functor theorem for presentable categories |
| §4.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes, main | yes | commutative algebras |
| §4.2 | EnhancedDerivedSheaves §E5:abstract.3 | yes, main | yes, by name | relative adjunctions (HA §7.3.2) listed, not spelled out (N01) |
| §4.4 | QuasicoherentSheavesOnPrestacks §§8.1–8.2; SchemeAndStackFoundations §1.23; EnhancedDerivedSheaves §§E3.3, E5:abstract.5, E5:presentability.1 | yes | yes | Needs line unchanged |

- Source locators checked against the text this round: BHL Theorem 2.3 and Lemma 2.4 (BHL lines 187–207, arXiv v1), Stacks Lemma 66.6.3 (03H6) and, for the Tor-independence claim, Stacks Lemma 36.23.1 (0FLQ). Of the seeded sample, §§4.1, 4.2 and 4.4 fall in the changed passages.
- Library declarations opened at the pin: Mathlib `CategoryTheory.isLeftAdjoint_of_preservesColimits_of_isSeparating` in `Mathlib/CategoryTheory/Adjunction/AdjointFunctorTheorems.lean` (cocomplete, well-copowered, small separating set, colimit-preserving functor).
- Cross-roadmap citations: 12 rows resolved, on main and for QuasicoherentSheavesOnPrestacks at its open head. The dependency check printed `depcheck: 48 roadmaps, 163 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` is unchanged since `042160b` and elaborates with five `sorry` warnings and nothing else. The worker's automatic checks all passed.
- Changes outside the folder: only the SchemeAndStackFoundations §1.33 addition, unchanged since `042160b`.
- Overlap check: read QuasicoherentSheavesOnPrestacks, TannakianCategories, SchemeAndStackFoundations, StackPointsAndResidualGerbes; shared objects and owners as in the previous review; the new presentability statement for quasi-compact quasi-separated algebraic stacks has no other owner (searched the open heads and main), and applies QuasicoherentSheavesOnPrestacks §§3.4 and 6.2, which stop at prestacks with a flat atlas from an affine scheme.

Source independence: changed passages only; 4 passages (§4.1's presentability argument, §4.2's two paragraphs, the Check of §0.4) compared with 2 sources (BHL, Stacks), none shared; largest share HR, 40 of the 95 locators counted in the previous review, to which the change adds two (BHL Lemma 2.4, Stacks 03H6); arrangement not compared again, the change adding, removing and reordering no layer.

Research link: Layers 1–3 state the Tannaka duality theorems of Brandenburg–Chirvasitu 2014, Lurie 2004 and Hall–Rydh 2019, which Hall–Rydh use for algebraicity of Hom-stacks and Alper–Hall–Rydh for local quotient structure (HR §1, read). Layer 4 states Bhatt 2016 and Bhatt–Halpern-Leistner 2017, used for algebraization of adic points (BHL §1, read).

Scope: mainstream mathematics — headline targets are stated in J. Algebra 399 (2014) 675–692 [BC], Algebra & Number Theory 13 (2019) 1633–1675 [HR], Camb. J. Math. 4 (2016) 403–461 [Bhatt] and Adv. Math. 316 (2017) 576–612 [BHL]; Lurie's preprint theorem is restated as BHL Theorem 1.1. Venues verified in Crossref; no source author matches the pull request's author.

## Not verifiable

- Lurie, DAG VIII, Proposition 3.3.11 and Theorem 3.4.2 (§§4.3–4.4): read only through BHL's citations of them.
- Hall–Rydh, *Algebraic groups and compact generation…*, Proposition 2.6(i) (§0.4): read only through HR's citation.
- Brandenburg's thesis, Proposition 4.7.5 (§0.2): read only through HR's citation.
- The published numbering of BC, Bhatt, BHL and HR: the README cites the arXiv versions, which were read.

## Source issues

- **Misprint** in BHL at Corollary 3.14 (p. 14): the source writes the functors from compact objects to perfect complexes with the symbol for colimit-preserving functors; it should be the symbol for functors preserving finite colimits, as in its proof; affects nothing.
- **Misprint** in BHL at the proof of Lemma 3.13 (p. 13): the source cites a result of [HP14] with an unresolved locator printed as a question mark; it should name the statement that the connective truncated category is the Ind-completion of its almost perfect objects; affects the proof.

## For the human reviewers

- none
