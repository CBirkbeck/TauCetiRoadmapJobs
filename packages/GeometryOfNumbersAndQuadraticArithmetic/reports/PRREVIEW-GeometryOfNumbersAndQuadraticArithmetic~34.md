# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `efa4dca`: the new item 6.12.2 (injectivity of `W^s(R) → W^s(K)` for a Dedekind domain), the shortened step (i) of 6.12.1, the extended `*Needs:*` lines, Dependencies paragraphs and supplier contracts of 2.10, 2.11 and 6.12, and the library names updated to the new pins. 6.12.2 and its route are correct, its source locator supports it, every library declaration and file the changed text names exists at the pins, and no finding remains. One small correction and two format notes stand, none blocking, and nothing is left for a human to decide.

## C01 — The characteristic-not-2 case of the integral Witt injection is now a target here and still a target of GeometryOfNumbersAndQuadraticArithmeticPartII §0.2

Item 6.12.2 (line 2960) states the injectivity of `W^s(R) → W^s(K)` for a Dedekind domain whose fraction field has characteristic not 2, so that consumers can cite it. GeometryOfNumbersAndQuadraticArithmeticPartII §0.2 (its line 59) still asks to prove the same map injective "for every Dedekind domain R, including fraction characteristic two", by the same intersection of a Lagrangian with the projective module, without citing 6.12.2. The library would be asked for the characteristic-not-2 case twice. The description says that both state it, but not which one owns it.

The repair lies in the consumer: §0.2 would cite 6.12.2 for characteristic not 2 and keep as its own only the characteristic-2 case. The alternative is to state 6.12.2 for every Dedekind domain (CDH III, Remark 2.3.17 (i), p. 48, supports it); the route would then need, in place of 6.4.2a and Witt cancellation, that a symmetric space over a field of characteristic 2 with zero Witt class has a Lagrangian, which no layer here states. ArithmeticKTheory §3.5 owns a different map, `W^q(R) → W^s(R)`, and is not affected.

## N01 — The Pila–Tsimerman reference entry records the state of checking rather than an edition

In the References entry (line 3260), "edition identified but not collated" is process narrative. "Locators refer to the arXiv v1 pagination; published in Compositio Math. 149 (2013), 204–216" says the same timelessly. (Carried from the previous review; unchanged.)

## N02 — The QuadraticFormInvariants contract names 6.12 under Layer 6 only

The `*Needs:*` lines of 6.12.1 and 6.12.2 use QuadraticFormInvariants Layers 1, 3, 4 and 6, but the supplier paragraph (line 3038) gives Layer 1 as "used by 2.1.1", Layer 3 as "used by 2.1.2" and Layer 4 as "used by 6.4.2a". Adding "and 6.12" to those three clauses would make the contract agree with the items.

## Previous findings

- The previous report (of `efa4dca`) had no findings (no R01, …). Its small corrections and format note at this head:
- C01 — partly repaired: "6.12.2. Let `R` be a Dedekind domain whose fraction field `K` has characteristic different from 2 … Prove that extension of scalars `W^s(R) → W^s(K)` is injective"; the consumer still restates it (C01 above).
- C02 — repaired: the `*Needs:*` lines of 2.10, 2.11 and 6.12, the Dependencies of Layers 2 and 6 and the contracts (with "### From TauCetiRoadmap.SchemeAndStackFoundations") name the inputs; one residue is N02.
- C03 — repaired: *Downstream consumers* names the three consumers of 2.10, 2.11 and 6.12, and the description now says "in some suppliers, lines naming the roadmaps that consume the new units".
- C04 — repaired: the description says "In GeometryOfNumbersAndQuadraticArithmetic the change conflicts with #3027, the other open revision of that README", with what the rebase does.
- N01 — not repaired: "edition identified but not collated" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 6.12.2 statement | `R = K` a field; rank 0; `R = ℤ`, `⟨1⟩` | field: identity map; rank 0: class 0 both sides; `⟨1⟩`: signature 1 over ℤ and ℚ, nonzero both sides | holds |
| 6.12.2 route, single space | `[P,B] − [Q,C]` | `= [P ⊕ Q, B ⊕ −C]` by `−[Q,C] = [Q,−C]`, the second Check of 6.4.2 | every class one space |
| 6.12.2 route, Lagrangian | `P` rank `n`, `Λ` of dim `n/2` | `P/(Λ∩P) ↪ (P⊗K)/Λ` torsion-free; `rk(Λ∩P) = n/2`; orthogonal in `P` saturated of rank `n − n/2 = n/2`, contains `Λ∩P`: equal; restriction onto `Hom(Λ∩P, R)` with kernel `Λ∩P` | metabolic |
| 6.12.2 route, example | `R = ℤ`, `B = [[0,1],[1,1]]` | `Λ = K·(1,0)`, `Λ∩P = ℤ(1,0)`, orthogonal `{(a,b): b = 0}` = itself; `ℤ²/ℤ(1,0) ≅ ℤ` free | Lagrangian over ℤ |
| 6.12.2 hypothesis char ≠ 2 | `K` of characteristic 2 | route uses 6.4.2a (`2` invertible) and Witt cancellation; source Remark 2.3.17 (i) says the statement still holds | hypothesis is the route's, not the truth's (C01) |
| 6.12.1 step (i) as changed | `R = O_(F,S)` | Dedekind, `char F = 0 ≠ 2`; `ExactW0` with `Hom(−, O_(F,S))`, sign `+1` in both items | 6.12.2 applies |
| `4·W(𝔽_q) = 0`, odd `q` | `q = 3`, `q = 5` | `q=3`: `−1 = 1²+1²`, `⟨1,1⟩` represents `−1`, det 1, so `≅ ⟨−1,−1⟩`; `4⟨1⟩ = ⟨1,1⟩+⟨−1,−1⟩ = 0`, `W(𝔽₃) = ℤ/4`. `q=5`: `−1 = 2²+0²`, `W = (ℤ/2)²` | killed by 4; `CharP.sq_add_sq` at `x = −1` gives the two squares |
| Even `q` | `𝔽_(2^e)` | 6.10 route: `L₀ = 𝔽₂`, `L₁ = 0`, two-periodic; both killed by 2 | killed by 4 |
| 4.4.6 with the renamed declaration | `τ = i/s²` | `exp(πiτ‖x‖²) = exp(−π‖x‖²/s²) = ρ_s`; `(τ/i)^(−n/2) = s^n`; `exp(πi(−1/τ)‖y‖²) = exp(−πs²‖y‖²) = ρ_(1/s)` | `s^n ρ_(1/s)` as stated |
| `Submodule.IsFullLattice` | Mathlib at the pin | `IsLattice`: finitely generated, independence preserved, no spanning; `IsFullLattice extends IsLattice` with `span_eq_top` | the full-lattice class is the intended one |
| Locator CDH III, proof of Cor. 2.3.16, p. 48 | CDHIII2026v4 lines 2226–2233 | Dedekind ring, fraction field of characteristic not 2; a form vanishing in `W^s(K)` has a strict Lagrangian, which descends to `P` | supports 6.12.2; the summand argument is the README's own |

The rows for the statements the diff does not touch stand as in the previous review, of `efa4dca`.

- Source locators checked against the text: 1 (CDH III, proof of Corollary 2.3.16, with Remark 2.3.17 read beside it).
- Library declarations opened at the pins: Mathlib `Submodule.IsFullLattice` and `Submodule.IsLattice` (`Algebra/Module/Lattice/Full.lean`, `Basic.lean`), `CharP.sq_add_sq` (`FieldTheory/Finite/Basic.lean`), `Module.free_of_finite_type_torsion_free'` (`LinearAlgebra/FreeModule/PID.lean`), `Module.projective_of_localization_maximal` (`RingTheory/LocalProperties/Projective.lean`), `NumberField.InfinitePlace.denseRange_algebraMap_pi`; Tau Ceti `TauCeti.fourier_cexp_pi_mul_I_mul_norm_sq_mul` (`Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`), `SchwartzMap.tsum_eq_tsum_dual_fourier` and `…_of_even` (`Analysis/Fourier/Poisson/Lattice.lean`), `TauCeti.WittRing.globalToLocal` with `globalToLocal_injective`. Every `TauCeti/…` file path the README names exists at the pin; no `Submodule.IsLattice` or `fourier_gaussian_of_im_pos` remains in the README, and `Suggested.lean` uses neither.
- Cross-roadmap citations resolved at this head: ArithmeticKTheory §3.5 (cites §6.12 and `ExactW0` of 6.4.2), ComplexMultiplicationAndExplicitReciprocityPartII (cites §2.11), LevelOneAutomorphicFormsForClassicalGroups (cites §2.10), GeometryOfNumbersAndQuadraticArithmeticPartII §0.2; internal 6.4.2, 6.4.2a, 6.10 `finiteEvenFieldHomotopyLimit`.
- Record: no layer, item or heading of the README at the merge base is removed or retitled; four headings added.
- Dependency check: `depcheck: 34 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form and gets no remark. Elaboration at the new pins: 21 `sorry` warnings, no other message, no `set_option`. Nothing changed outside the pull request's own roadmap folders.
- Pull request text: read against this head; the sentences on this roadmap (Dependencies, contracts, the SchemeAndStackFoundations subsection, 6.12.2, the conflict with #3027) agree with it.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory, SuccessiveMinima; nothing shared with the changed passages. The Dedekind Witt injection of 6.12.2 is owned here for characteristic not 2 and restated by GeometryOfNumbersAndQuadraticArithmeticPartII §0.2, which owns the characteristic-2 case (C01); ArithmeticKTheory §3.5 owns `W^q(R) → W^s(R)`. #2772 merges cleanly with this head; #3027 conflicts in this README, as the description now says.

Source independence: changed passages only; 2 passages (statement and route of 6.12.2) compared with 1 source (CDHIII2026v4, proof of Corollary 2.3.16 and Remark 2.3.17), none shared; largest share Schlichting2010, as in the previous review; contents not compared, since the diff adds, removes and reorders no layer.

Research link: 2.11 is the lattice step of Pila–Tsimerman's André–Oort theorem for abelian surfaces (Pila–Tsimerman 2013, Lemma 3.7); 6.12 is the signature input to finite generation of Witt and L-groups of number rings (Calmès et al. 2020, Corollary 2.3.16). Rests on the README's sources, both read.

## Not verifiable

- Knebusch–Scharlau [KS71], Lemma 1.4, which CDH III cites for the descent of the Lagrangian, was not opened; the README does not cite it and gives its own argument, which was checked.
- The published Compositio version of Pila–Tsimerman (2013) was not opened; the README cites the arXiv v1 pagination.

## Source issues

- none

## For the human reviewers

- none
