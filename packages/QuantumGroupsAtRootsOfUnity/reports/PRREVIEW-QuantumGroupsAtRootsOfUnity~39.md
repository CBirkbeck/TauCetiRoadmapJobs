# Review of QuantumGroupsAtRootsOfUnity (pull request #9793 at 4873ad8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 15 lines changed since `1a23d36`, and of the title and description against this head. The repair names the two general inputs of the truncation route of 1.5, and both declarations exist at the pins and state what the route uses. No finding. One small correction, not blocking and carried from the previous review, concerns text this pull request did not write (the list of supplier layers in Milestone A). There is no format note and nothing for a human to decide.

## C01 — Untouched text: Milestone A's list of QuantumEnvelopingAlgebras layers (README, "How to read the build", line 99) omits sections that Layer 1 needs

Milestone A says "This needs QuantumEnvelopingAlgebras Layers 0, 1, 3 and 4 in rank one only, with 5.3's sign comparison". Layer 1 also needs QuantumEnvelopingAlgebras §2.1 (for 1.2), §7.1 and the modified algebra of §5.3 (for 1.1), and 1.5 at this head needs §2.3 (line 447). Someone who schedules Milestone A from that sentence finds Layer 1 blocked. Most of the omission is older than this pull request, so it is for a separate one: for example "QuantumEnvelopingAlgebras Layers 0–4 and §§5.3 and 7.1 in rank one only".

## Previous findings

- The previous report had no finding (no R-numbered item). Its two small corrections and its question:
- C01 (inputs of the truncation route not named) — repaired: "*Needs:* 1.1–1.4; QuantumEnvelopingAlgebras §§2.3, 3.2, 5.3; Mathlib `CategoryTheory.Abelian.Ext`, `IsLocalRing.span_eq_top_of_tmul_eq_basis`; Tau Ceti `CategoryTheory.Abelian.Ext.exists_epi_mk₀_comp_eq_zero`."
- C02 (Milestone A's supplier layers) — not repaired, and not this pull request's text: "This needs QuantumEnvelopingAlgebras Layers 0, 1, 3 and 4 in rank one only, with 5.3's sign comparison". Written again as C01 above.
- The question on the Tau Ceti statement about specialization of truncated weight summands — answered by the description: it was added after the pinned commit, so 1.5 does not cite it. Nothing of that kind is at the pin, so the README is right not to name it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.5 route, first step: an `Ext` class of positive degree pulls back to zero along an epimorphism (Tau Ceti `exists_epi_mk₀_comp_eq_zero`) | `X = Δ(λ)`, `Y = ∇(μ)`, degree `n + 1 = 2`; quiver `1 ⇄ 2`, class of `L(1) → P(2) → P(1) → L(1)` | declaration: `e : Ext X Y (n+1)` gives `Z`, `f : Z ⟶ X` epi, `(mk₀ f).comp e = 0`, any abelian `C` with `HasExt`; quiver: class dies on `P(1) → L(1)` | holds; `Z` is an object of `Rep_q(G)` as the README says | none |
| 1.5 route, dimensions: fibre dimension does not drop (Mathlib `IsLocalRing.span_eq_top_of_tmul_eq_basis`) | `A = ℤ[v, v⁻¹]`, `p = ker(A → k)` prime; `M = A/(v − 1)`, `k` with `q = 1` | declaration: `R` local, `M` finite, lifts of a basis of `κ ⊗ M` span `M`; so `dim_ℚ(v) ≤ dim_κ(p) = dim_k`; instance: `0 ≤ 1` | holds; direction `dim P_k ≥ dim P_(ℚ(v))` as stated | none |
| Supplier contracts, the two new bullets | file paths at the pins | `TauCeti/Algebra/Homology/Ext/Efface.lean` has the declaration in namespace `CategoryTheory.Abelian.Ext`; `Mathlib/RingTheory/LocalRing/Module.lean` has the other in `IsLocalRing` | names and paths exact | none |
| Milestone A list (C01) | Needs lines of 1.1, 1.2, 1.5 | listed Layers 0, 1, 3, 4 and 5.3's sign comparison; needed also §§2.1, 2.3, 5.3, 7.1 | incomplete | C01 |

The rows of the previous review for the untouched statements of 1.5 (the Donkin induction, the counterexample, the truncation and its dimension count) stand as in the previous review, of `1a23d36`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | QuantumEnvelopingAlgebras §2.3 | yes | yes | unchanged since `1a23d36`: `Δ(ν)` simple over `ℚ(v)` |
| 1.5 | QuantumEnvelopingAlgebras §3.2 | yes | yes | unchanged: `U_A^±` free of finite rank in each degree |
| 1.5 | QuantumEnvelopingAlgebras §5.3 | yes | yes | unchanged: the modified form over `A` and its base change |

- Source locators: the change adds none.
- Library declarations opened at the pins: 2 (the two above), each read with its hypotheses; the pinned Tau Ceti searched again for truncated weight summands, none.
- Cross-roadmap citations resolved: 3 (table above); none found nowhere.
- Automatic checks: all passed. Dependency check: `depcheck: 167 roadmaps, 1136 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD block)`. Nothing changed outside the folder except the pull request's own fingerprint record.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, `sorry` the only warning.
- Fingerprints: one unit, `QuantumGroupsAtRootsOfUnity.1.5`, recorded `editorial` and read so. The six stated bullets are as at the merge base; the route and the Needs line change, and the section loses no result it rested on. The kind is right.
- Title and description against this head: no sentence contradicted. They say that the roadmap on main is revised in 1.5 only, statements unchanged, name both declarations and the contracts that list them, and the record's kind. The other open pull request whose head conflicts with this one is named in the description with the rule for the order; its head does not change 1.5.
- Filed text: none found.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras; nothing shared. 1.5 owns the `Ext` vanishing and Donkin's criterion for `Rep_q(G)`; LanglandsParameterStacks §4.1 owns them for the algebraic group and 1.5 cites it at `q = 1`.

Source independence: changed passages only; 3 passages (the two added clauses of the route, the two contract bullets) compared with 1 source (Andersen–Stroppel–Tubbenhauer, Proposition 2.4, as the README cites it), none shared: they name library declarations and have no counterpart there. Arrangement not compared again: no layer is added, removed or reordered.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound; Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- That the Tau Ceti pull request the description links added the statements on base change of truncated weight summands: the review reads the pin only, where they are absent, as the description says.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
