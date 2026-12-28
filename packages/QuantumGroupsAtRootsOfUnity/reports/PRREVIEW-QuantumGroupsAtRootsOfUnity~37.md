# Review of QuantumGroupsAtRootsOfUnity (pull request #9793 at 1a23d36)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `ce70b86`. All three new pieces of 1.5 check out. The induction for Donkin's criterion needs `Ext²(Δ(λ), ∇(μ)) = 0`. The quiver counterexample is correct: all `Ext¹(Δ, ∇)` vanish, `Ext²(Δ(1), ∇(1))` is one-dimensional, and `P(1)` has no Weyl filtration. The truncation route proves the `Ext²` vanishing at every `q`, and its dimension count holds on a rank-one instance. Accepted, with two small corrections: one says that two general inputs of the truncation route are cited nowhere, and the other concerns untouched text in Milestone A. There are no format notes, and nothing is left for a human to decide.

## C01 — The truncation route for the `Ext²` vanishing uses two general facts that neither the Needs line nor the pinned libraries name

An implementer who follows the Needs line of 1.5 (line 447) will not find these two inputs of the route. Both facts are true in the generality used, so no stated result is affected.

- The route opens with "Some surjection `E → Δ(λ)` in `Rep_q(G)` pulls `x` back to `0`" (line 421). This is the effaceability of `Ext` classes of positive degree. The pinned Mathlib `CategoryTheory.Abelian.Ext` (`Mathlib/Algebra/Homology/DerivedCategory/Ext/`: `Basic`, `ExactSequences`, `ExtClass`, `EnoughProjectives`, `EnoughInjectives`) has the long exact sequences and vanishing against projective or injective objects. It has no lemma that a class of positive degree dies on some epimorphism.
- The step "Fibre dimensions of the finitely generated `A`-module `P_A` do not drop under specialization" (lines 432–433) is Nakayama's lemma at the kernel of `A → k`, followed by localization to `ℚ(v)`. Mathlib has the Nakayama step as `IsLocalRing.span_eq_top_of_tmul_eq_basis` (`Mathlib.RingTheory.LocalRing.Module`).

Smallest repair: add `IsLocalRing.span_eq_top_of_tmul_eq_basis` to the Needs line of 1.5. For the first fact, add a clause saying that it is the Yoneda description of `Ext²` in an abelian category. The pin does not supply it, so the clause would make it visibly part of this section's work.

## C02 — Untouched text: Milestone A's list of QuantumEnvelopingAlgebras layers omits sections that Layer 1 needs, and 1.5 now adds one more

In "How to read the build", Milestone A (line 99) says that it "needs QuantumEnvelopingAlgebras Layers 0, 1, 3 and 4 in rank one only, with 5.3's sign comparison". Layer 1 also needs:

- QuantumEnvelopingAlgebras §2.1, for 1.2;
- §7.1, for 1.1 and 1.8;
- §5.3's modified form itself, not only the sign comparison, for 1.1 and 1.7.

At this head 1.5 also needs §2.3 (line 447). Someone scheduling Milestone A from that sentence would find Layer 1 blocked. Most of the omission predates this pull request, so a separate pull request would fix it, for example to "QuantumEnvelopingAlgebras Layers 0–4 and §§5.3 and 7.1 in rank one only".

## Questions for the author

- The description says that the step on dimensions is in Tau Ceti and links a Tau Ceti pull request. At the Tau Ceti pin of `lake-manifest.json` I found no result on base change or specialization of truncated weight summands, and from here I cannot see whether that pull request has landed. Once it is at the pin, would you name its declaration on the Needs line of 1.5, which would also settle the second half of C01?

## Previous findings

- The previous report (pull request #8023 at `a5bf1cb`) had no findings. Its C01 asked for `§§` signs on the QuantumEnvelopingAlgebras lists of the Needs line of 1.7 and of Layer 1's Dependencies. That is repaired at this head, on `main`: line 507 reads "QuantumEnvelopingAlgebras §§0.1 (maps of data), 5.3 …" and line 690 reads "QuantumEnvelopingAlgebras §§0.1, 1.2, 2.1, 2.3, …". Its C02 was about that pull request's description and does not apply here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.5 route: multiplicity formula from `Ext¹` vanishing and 1.4 | `SL₂`, `q = 1`, char 2, `M = Δ(1) ⊗ Δ(1)` | `dim Hom(M, ∇(0)) = 1 = (M : Δ(0))`; `dim Hom(M, ∇(2)) = 1 = (M : Δ(2))`; `3 + 1 = 4 = dim M` | holds | none |
| 1.5 route: Donkin induction (λ minimal, lift to `M → Δ(λ)`, kernel via `Ext²`) | same `M`, uniserial `L(0)|L(2)|L(0)` | minimal `λ = 0`; `M → Δ(0) = Λ²` surjective, kernel `D²V = Δ(2)`, dims `4 = 3 + 1` | holds | none |
| 1.5 route: `Ext¹(M, L(ν)) = 0` for `ν < λ` | general | `Hom(M, ∇(ν)/L(ν)) → Ext¹(M, L(ν)) → Ext¹(M, ∇(ν)) = 0`; first term 0 by minimality (factors `< ν < λ`) | holds | none |
| 1.5 route: kernel closure via `Ext²(N, ∇(μ)) = 0` | `T(2) → Δ(0)`, char 2 | `Ext¹(T(2), ∇) = 0`, `Ext²(Δ(0), ∇) = 0` ⇒ `Ext¹(Δ(2), ∇) = 0`; kernel `Δ(2)` Weyl-filtered | holds | none |
| 1.5 counterexample: quiver `1 ⇄ 2`, radical square zero | `Δ(1) = ∇(1) = L(1)`, `Δ(2) = P(2)`, `∇(2) = I(2)` | `Hom(Δ(λ), ∇(μ))` is `δ_λμ k`; all `Ext¹(Δ, ∇) = 0` (`P(2)` projective, `I(2)` injective, no loop at 1); `Ext²(L(1), L(1)) = Ext¹(L(2), L(1))`, dim 1 | holds | none |
| 1.5 counterexample: `P(1)` not Weyl-filtered | `P(1)` (dim 2, head `L(1)`, socle `L(2)`) | only candidates: `Δ(2)` (head `L(2)` ≠ `L(1)`) or `Δ(1)²` (no factor `L(2)`): none | holds | none |
| 1.5 truncation: `dim P_k ≤ N`, `dim P_(ℚ(v)) ≥ N`, so equality | `SL₂`, `λ = 0`, `E` with weights `{2, 0, −2}` | `Γ = {0, 2}`, `S = {−2, 0, 2}`, `N = 1·1 + 1·3 = 4`; `P_A` spanned by `1_0, F1_0, E1_0, FE1_0` (`F^(2)E1_0 = F1_0`); `P_(ℚ(v)) = Δ(0) ⊕ Δ(2)`, dim 4 | holds | none |
| 1.5 truncation: `Δ(λ)` top, kernel Weyl-filtered | same, `q = 1`, char 2 | filtration `Δ(2) ⊂ P_k`, quotient `Δ(0)`; `dim Hom(P_k, Δ(0)) = 1`; kernel `Δ(2)` | holds | none |
| 1.5 truncation, degenerate | torus `I = ∅` | `U̇1_λ = k1_λ`, `P_k = k`, `N = 1`; `Rep_q` semisimple, `Ext² = 0` | holds | none |
| 1.5 truncation: maximal dominant weight is a maximal weight (used for primitivity and `m`) | general | a weight `ν + nαᵢ` has dominant conjugate `≥ ν + nαᵢ > ν` (1.2, `W`-invariance) | holds | none |
| C01: effacing epimorphism | quiver above, `x ∈ Ext²(L(1), L(1))` | `x` is the class of `L(1) → P(2) → P(1) → L(1)`; pulled back along `P(1) → L(1)`: `Ext²(P(1), L(1)) = 0` | fact true; no pinned lemma | C01 |
| C02: Milestone A list | Needs of 1.1, 1.2, 1.5 | listed: QuantumEnvelopingAlgebras Layers 0, 1, 3, 4 and 5.3's sign comparison; needed also §§2.1, 2.3, 5.3, 7.1 | list incomplete | C02 |
| 1.5 Needs line (cites a section the change adds) | QuantumEnvelopingAlgebras §§2.3, 3.2, 5.3 at this head | 2.3: character formula over `(ℚ(v), v)`; 3.2: free `U_A^±`, base change; 5.3: `U̇_A` free, `R U̇ = R ⊗ U̇_A` | supports route | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | QuantumEnvelopingAlgebras §2.3 | yes | yes | character formula for integrable highest-weight modules over `ℚ(v)`; the simple quotient of `V(ν)` has its character, so `Δ(ν)` is simple there |
| 1.5 | QuantumEnvelopingAlgebras §3.2 | yes | yes | `A`-bases of `U_A^±`, finite rank in each degree; base change `U_R = R ⊗_A U_A` (finite generation of `P_A`) |
| 1.5 | QuantumEnvelopingAlgebras §5.3 | yes | yes | `U̇_A = ⊕ U_A1_λ` free, `R U̇ = R ⊗_A U̇_A`, generators `u⁻1_λu⁺` (so `P_R = R ⊗_A P_A`) |

- Downstream use: kernel closure of 1.5 as 4.1 uses it (kernel of a surjection of Weyl-filtered modules is Weyl-filtered), 5 clauses: Weyl filtration → 1.5; `Ext¹(Δ, ∇) = 0` → 1.5 (Sawin, Lemma 6); `Ext²(Δ, ∇) = 0` → 1.5 truncation route (QuantumEnvelopingAlgebras §§2.3, 3.2, 5.3; Mathlib `IsLocalRing.span_eq_top_of_tmul_eq_basis`; effaceability: no pinned provider, C01); Donkin's criterion → 1.5; long exact sequence → Mathlib `CategoryTheory.Abelian.Ext.contravariantSequence_exact`.
- Source locators: the change adds none. One source text was read to compare wording: the supplementary notes of Andersen–Stroppel–Tubbenhauer, Proposition 3.5 and its proof, and Theorem 3.1 (arXiv:1503.00224).
- Library declarations opened at the pins: Mathlib `IsLocalRing.span_eq_top_of_tmul_eq_basis` (`Mathlib/RingTheory/LocalRing/Module.lean`), `CategoryTheory.Abelian.Ext` and its `ExactSequences` file, `Module.rankAtStalk` (`Mathlib/RingTheory/Spectrum/Prime/FreeLocus.lean`, the stalk rank, not a fibre dimension). Tau Ceti: no truncated-weight-summand or specialization result; `YonedaExt` covers `Ext¹` only.
- Automatic checks: all passed. Dependency check: `depcheck: 159 roadmaps, 1044 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`. Supplier-gap check passed. Nothing changed outside the folder except the pull request's own record file.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 19 warnings, all `declaration uses sorry`.
- Fingerprints: one unit, `QuantumGroupsAtRootsOfUnity.1.5`, is recorded `editorial` and read so. The six stated bullets of 1.5 are word for word as on `main`; only the route and the Needs line change, and the section loses no result it rested on. The kind is right.
- Record against the merge base: 11 layers, none removed, retitled or added; no heading and no Lean declaration removed. `metadata.toml`: `topic = "math.QA"`, `core = true`.
- Overlaps: the two other open pull requests that change this roadmap (#6810, #6828) leave 1.5 as on `main` and merge cleanly with this one. No cited id is dropped, and this pull request drops none.
- Filed text: none found.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras. 1.5 owns the `Ext` vanishing and Donkin's criterion for `Rep_q(G)`. LanglandsParameterStacks §4.1 owns them for the algebraic group, and 1.5 cites it for `q = 1`. None of the four roadmaps read states either result for quantum groups. Nothing is shared.

Source independence: changed passages only. 4 passages were compared with 1 source, the supplementary notes of Andersen–Stroppel–Tubbenhauer, Proposition 3.5. The Donkin induction follows the standard proof, in the roadmap's own words; at most 4 consecutive words are shared ("lifts to a surjection"), and the mathematics forces them. The counterexample and the truncation route have no source counterpart. Largest share and arrangement were not compared again: no layer is added, removed or reordered.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound; Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Misprint** in AndersenStroppelTubbenhauer2018 (supplementary notes) at the proof of Proposition 3.5, printed page 13 of the notes: the source says the kernel's `Ext¹` vanishes because `Ext¹(Δ_q(λ), ∇_q(μ))` vanishes; it should be `Ext²(Δ_q(λ), ∇_q(μ)) = 0`, which their Theorem 3.1 (all `i`) gives; affects nothing.

## For the human reviewers

- none
