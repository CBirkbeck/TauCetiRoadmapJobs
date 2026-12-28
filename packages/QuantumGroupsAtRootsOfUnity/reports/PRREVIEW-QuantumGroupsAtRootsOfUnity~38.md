# Review of QuantumGroupsAtRootsOfUnity (pull request #9793 at 1a23d36)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `ce70b86`. The rewritten route of 1.5 was recomputed step by step: the induction for Donkin's criterion and the closure under kernels do need `Ext²(Δ(λ), ∇(μ)) = 0`, the quiver counterexample is correct, and the truncation route proves that vanishing at every `q` over every field. No finding. There are two small corrections, neither blocking (two general inputs of the truncation route are named nowhere on the Needs line; an untouched sentence of Milestone A lists too few supplier layers), no format note, and nothing for a human to decide.

## C01 — The truncation route rests on two general facts that the Needs line of 1.5 does not name

An implementer who schedules 1.5 from its Needs line (line 447) does not see two inputs of the new route. Both are true in the generality used, so no stated result is affected.

- "Some surjection `E → Δ(λ)` in `Rep_q(G)` pulls `x` back to `0`" (line 421) is the effaceability of an `Ext` class of positive degree: write `x` as a Yoneda splice `0 → ∇(μ) → B → C → Δ(λ) → 0` and take `E = C`. The pinned Mathlib `CategoryTheory.Abelian.Ext` (the files under `Mathlib/Algebra/Homology/DerivedCategory/Ext/`) has the long exact sequences and the vanishing against projectives and injectives, and I found no lemma there that a class of positive degree dies on an epimorphism.
- "Fibre dimensions of the finitely generated `A`-module `P_A` do not drop under specialization" (lines 432–433) is Nakayama's lemma at the kernel of `A → k`, then localization to `ℚ(v)` and extension of scalars from the residue field to `k`. Mathlib has the Nakayama step as `IsLocalRing.span_eq_top_of_tmul_eq_basis` (`Mathlib.RingTheory.LocalRing.Module`).

Smallest repair: name `IsLocalRing.span_eq_top_of_tmul_eq_basis` on the Needs line, and add a clause to the first step saying that the surjection comes from the Yoneda description of `Ext²`, so that it is visibly part of this section's work.

## C02 — Untouched text: Milestone A's list of QuantumEnvelopingAlgebras layers omits sections that Layer 1 needs, and 1.5 now needs one more

In "How to read the build", Milestone A (line 99) says "This needs QuantumEnvelopingAlgebras Layers 0, 1, 3 and 4 in rank one only, with 5.3's sign comparison". Layer 1 already needs QuantumEnvelopingAlgebras §2.1 (for 1.2), §7.1 and the modified algebra of §5.3 itself (for 1.1); at this head 1.5 also needs §2.3 (line 447). Someone who schedules Milestone A from that sentence finds Layer 1 blocked. Most of the omission is older than this pull request, so it is a matter for a separate one: for example "QuantumEnvelopingAlgebras Layers 0–4 and §§5.3 and 7.1 in rank one only".

## Questions for the author

- The description says that the step on dimensions "is in Tau Ceti" and links a Tau Ceti pull request. At the Tau Ceti pin of `lake-manifest.json` I found no statement on base change or specialization of truncated weight summands, and I cannot see from here whether that pull request has landed. Once it is at the pin, would you name its declaration on the Needs line of 1.5? That would also settle the second half of C01.

## Previous findings

- The previous report on this head had no finding. Its two small corrections are C01 and C02 above, unchanged, since the head is the same.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.5 route: `Ext¹(M, L(ν)) = 0` for `ν < λ`, `λ` minimal | general | `Hom(M, ∇(ν)/L(ν)) → Ext¹(M, L(ν)) → Ext¹(M, ∇(ν)) = 0`; first term `0`: its factors `L(ν′)`, `ν′ < ν < λ` | holds | none |
| 1.5 route: lift to a surjection `M → Δ(λ)` | general; `SL₂`, `q = 1`, char 2, `M = Δ(1) ⊗ Δ(1)` | `rad Δ(λ)` has factors `L(ν)`, `ν < λ`, so `Ext¹(M, rad Δ(λ)) = 0`; instance: `λ = 0`, kernel `Δ(2)`, `4 = 1 + 3` | holds | none |
| 1.5 route: kernel satisfies the hypothesis via `Ext²` | general | `Ext¹(M, ∇) = 0 → Ext¹(K, ∇) → Ext²(Δ(λ), ∇) = 0` | holds | none |
| 1.5 route: closure under kernels | `0 → K → M → N → 0` | `Ext¹(M, ∇) = 0 → Ext¹(K, ∇) → Ext²(N, ∇) = 0`, then Donkin | holds | none |
| 1.5 route: multiplicity formula from `Ext¹` and 1.4 | `M = Δ(1) ⊗ Δ(1)`, `SL₂`, char 2 | `dim Hom(M, ∇(0)) = 1`, `dim Hom(M, ∇(2)) = 1`; `(M:Δ(0)) = (M:Δ(2)) = 1` | holds | none |
| 1.5 counterexample: quiver `1 ⇄ 2`, radical square zero | `Δ(1) = ∇(1) = L(1)`, `Δ(2) = P(2)`, `∇(2) = I(2) ≅ P(1)` | `Hom(Δ(λ), ∇(μ)) = δ k` (1,0,0,1); `Ext¹(Δ, ∇)`: 0,0,0,0; `Ext²(L(1), L(1)) = Ext¹(L(2), L(1))`, dim 1 | holds | none |
| 1.5 counterexample: `P(1)` has no filtration | `P(1)`, factors `L(1), L(2)` | candidates `Δ(2) = P(2)` (head `L(2)` ≠ `L(1)`), `Δ(1)²` (factors `L(1), L(1)`): neither | holds | none |
| 1.5 truncation: dominant weights of `S` are `Γ`; `P_A` finitely generated | general | dominant weight of `Δ(ν)`, `ν ∈ Γ`, is `≤ ν ≤` a weight of `E`; finitely many `β, γ` with `λ + β`, `λ + β − γ ∈ S` | holds | none |
| 1.5 truncation: `m = dim Hom(P_k, ∇(ν)) ≤ dim ∇(ν)_λ` | `ν` maximal weight | `Hom(P, ∇(ν)) = ` primitive vectors of weight `−w₀ν` in `P*`, all of that weight space, dim `m`; a map is fixed by the image of `1_λ` | holds | none |
| 1.5 truncation: `dim P_k = N` | `SL₂`, `λ = 0`, `E` with weights `{2, 0, −2}` | `Γ = {0, 2}`, `N = 1·1 + 1·3 = 4`; `P` spanned by `1_0, E1_0, F1_0, FE1_0` (`EF1_0 = FE1_0`), dim 4; over `ℚ(v)`: `Δ(0) ⊕ Δ(2)`, dim 4 | holds | none |
| 1.5 truncation: `Δ(λ)` top quotient, `K` Weyl-filtered, `x = 0` | same; torus (`I = ∅`) | `Hom(P_k, Δ(λ)) = Δ(λ)_λ`, dim 1; `Ext¹(K, ∇) = 0 → Ext²(Δ(λ), ∇) → Ext²(P_k, ∇)` injective; torus: `P_k = k`, `N = 1` | holds | none |
| C01: effacing surjection; semicontinuity | quiver above; `A`-module `A/(v−1)` | `x` = class of `L(1) → P(2) → P(1) → L(1)`, zero on `P(1)`; fibre dims `1 ≥ 0` | true, not on the Needs line | C01 |
| C02: Milestone A list | Needs lines of 1.1, 1.2, 1.5 | listed Layers 0, 1, 3, 4 and 5.3's sign comparison; needed also §§2.1, 2.3, 5.3, 7.1 | incomplete | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | QuantumEnvelopingAlgebras §2.3 | yes | yes | character formula for integrable highest-weight modules over `(k, q)` with `q` not a root of unity: `Δ(ν)` is simple over `ℚ(v)` |
| 1.5 | QuantumEnvelopingAlgebras §3.2 | yes | yes | `U_A^±` free on root-vector monomials, finite rank in each degree; `U_R = R ⊗_A U_A` |
| 1.5 | QuantumEnvelopingAlgebras §5.3 | yes | yes | `dot U_A = ⊕ U_A 1_λ` free, `R dot U = R ⊗_A dot U_A`, generators `u⁻1_λu⁺` |

- Downstream use: closure under kernels as Layer 4 uses it, 5 clauses: Weyl filtration → 1.5; `Ext¹(Δ, ∇) = 0` → 1.5 (Sawin, Lemma 6); `Ext²(Δ, ∇) = 0` → 1.5 truncation route (1.1–1.4, QuantumEnvelopingAlgebras §§2.3, 3.2, 5.3; the two facts of C01); Donkin's criterion → 1.5; long exact sequence → Mathlib `CategoryTheory.Abelian.Ext`.
- Source locators: the change adds none; the six stated bullets of 1.5 and their locators are word for word as at the merge base.
- Library at the pins: Mathlib `IsLocalRing.span_eq_top_of_tmul_eq_basis` (`Mathlib/RingTheory/LocalRing/Module.lean`) opened; the ten files of `Mathlib/Algebra/Homology/DerivedCategory/Ext/` searched for an effacing-epimorphism lemma, none; Tau Ceti searched for truncated weight summands, none.
- Cross-roadmap citations resolved: 3 (table above), and LanglandsParameterStacks §4.1 (Donkin's criterion for the algebraic group, unchanged sentence).
- Automatic checks: all passed. Dependency check: `depcheck: 163 roadmaps, 1095 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`. Nothing changed outside the folder except the pull request's own fingerprint record.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, `sorry` the only warning.
- Fingerprints: one unit, `QuantumGroupsAtRootsOfUnity.1.5`, recorded `editorial` and read so. The statements are unchanged; only the route and the Needs line change, and the section loses no result it rested on. The kind is right.
- Record against the merge base: 11 layers, none removed, retitled or added; no heading and no Lean declaration removed. `metadata.toml` has `core = true`. The two other open pull requests that change this roadmap merge cleanly with this one.
- Filed text: none found.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras. 1.5 owns the `Ext` vanishing and Donkin's criterion for `Rep_q(G)`; SpidersAndWebs cites 1.4–1.5 for them; LanglandsParameterStacks §4.1 owns them for the algebraic group and 1.5 cites it at `q = 1`. Nothing shared.

Source independence: changed passages only; 4 passages (the Donkin induction, the counterexample, the truncation route, the `q = 1` sentence) compared with 1 source by its statements (Andersen–Stroppel–Tubbenhauer, Proposition 2.4 and its supplementary proof, as the README cites them), none shared: the counterexample and the truncation route have no counterpart there. Largest share and arrangement not compared again: no layer is added, removed or reordered.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound; Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- Whether the Tau Ceti pull request that the description links has landed: it is not at the pinned Tau Ceti, and the review reads the pin only.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
