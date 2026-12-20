# Review of DecoratedRadoGroups (pull request #7246 at d1acec2)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review (the Check of 5.3 at `ℓ = 2`, the Summary's missing hypothesis on the fibres of `f`, the conditions of KP Thm. 1.2 in the Downstream consumers paragraph) are repaired, and the repairs introduce no new problem; the changed Lean statements elaborate and say what the README says. There is one format note, not blocking, and one question on two attributions to the printed version of KP that the arXiv version does not contain. The human reviewers are asked, as before, about the repaired forms of published statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | ProfiniteCohomology §2.1 | yes | yes | the explicit complex; heading "2.1 The complex" on main |
| 5.2 | ProfiniteCohomology §8.1 | yes | yes | `explicitCup11` is one of the six low-degree shapes |

Section 4.2, the other section whose text changed, cites only its own 4.1 and Mathlib.

## N01 — "is distinguished" in the Downstream consumers paragraph does not say from what

The new sentence (line 715) reads "`ℚ(√−7)` meets the others at every `ℓ` and is distinguished (KP Cor. 1.5)". The content is right: `ℚ(√−7)` has class number one and `3` is inert in it, so only "2 inert" fails, and KP Cor. 1.5 says that `G²_{ℚ(√−7)}` is not isomorphic to `G²_K` for the five fields named in the next sentence. Saying that would spare the reader the lookup: "… and its group `G²_{ℚ(√−7)}` is isomorphic to none of those of the five fields below (KP Cor. 1.5)".

## Questions for the author

- Two sentences of this head attribute text to the printed version that arXiv v1, the only version I could read, does not have: in 5.2 (line 531), that KP Rem. 4.2 "reads `H²(G, ℤ_ℓ)` as Baer classes of topological extensions" (the arXiv remark stops at the convention on the topology of the coefficients), and in 5.10 (line 680), "KP footnote 2, to the proof of Prop. 4.14, printed p. 26" (the arXiv version has only the two address footnotes). Are both in the Math. Z. text? The journal is behind a paywall here. No stated result depends on either: the classification is Tau Ceti's declaration, and the claim about discontinuous characters holds.

## Previous findings

- R01 — repaired: "`λ(v_ℓ(1), w)` is not a unit when `f(w) ≥ 2` (`f(w) ≥ 3` at `ℓ = 2`; Check of 1.1) … At `ℓ = 2`, `f(w) = 2` the label is a unit and (C4) forces `π_{v₂(1)} ∪ π_w` to generate `⟨θ̃_w⟩`."
- R02 — repaired: "and, when every level `n ≥ 1` is taken by infinitely many vertices, a graph with independent uniform labels is Rado with probability one, and the Rado graphs form a dense `G_δ` among all."
- R03 — repaired: "imaginary quadratic fields `K` with `Cl(K)[ℓ] = 0`, `2` inert in `K` if `ℓ = 2`, and `K ⊗ ℚ₃ ≇ ℚ₃(ζ₃)` if `ℓ = 3` (KP Thm. 1.2), are weakly Rado groups."
- C01 (`core = true`), C03 (Mathlib's `ContinuousAlternatingMap` instead of a local structure of that name), N01 (no `letI` in the homogeneity statement), N02 (the two docstring pointers): applied. C02: the convention of KP Rem. 4.2 is now described as the arXiv remark has it, and the classification is credited to Tau Ceti; the added clause on Baer classes is the first half of the question above. The earlier question on "footnote 2" is answered by a locator into the printed version, which I could not open (its second half).

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Check of 5.3 (changed) | `ℓ=2`, `f(w)=2` and `3`; `ℓ=3`, `f(w)=2` | `log₂(1+4α)`: valuation `2−2=0`, unit of `ℤ/4`; at `3`: valuation `1`, not a unit of `ℤ/8`; `ℓ=3`: valuation `1`, not a unit of `ℤ/9` | both sentences true; agrees with the Check of 1.1 and with 2.4 | none |
| Summary, almost-sure Rado and dense `G_δ` (changed) | a finite fibre `f⁻¹(1)`; all fibres infinite | finite fibre: excluded by the new hypothesis (probability `0`, Rado set empty); infinite: 3.2, 3.3 with `hfib` | same hypothesis as 3.2, 3.3, `ae_isRado`, `isGδ_dense_setOf_isRado` | none |
| Downstream consumers (changed) | `ℚ(√−7)`; the five fields `p = 11, 19, 43, 67, 163` | `h=1`, `−7 ≡ 2 mod 3` inert, `−7 ≡ 1 mod 8` so `2` splits: only "2 inert" fails; each `p ≡ 3 mod 8`, `h = 1`, `−p mod 3 ∈ {1, 2}` so unramified at `3` | matches KP Thm. 1.2, Cor. 1.5 and the remark after it (KP lines 75–79, 205–211) | N01 |
| 4.2 `IsProfiniteExteriorSquare` on Mathlib's type (changed) | `A = 0`; `A = ℤ/ℓ`; wrong model `W ≠ 0`, `b = 0` | every `c` is `0` (`c ![ka, ma] = km·c ![a, a] = 0`), `W = 0` works; wrong model: `φ = 0` and `φ = id` both factor `c = 0`, uniqueness fails | definition determines `W`; `![a, a]` vanishes by `map_eq_zero_of_eq`; continuity on `Fin 2 → A ≅ A × A` | none |
| 2.3 `exists_equiv_extending_of_isRado` (restated) | `g` with empty domain; elaborated type | identity automorphism extends it; `#check` gives `∃ e, ↑g ≤ e.toEmbedding.toPartialEquiv` with `Φ.toStructure` on both sides | same statement as before, structure passed explicitly | none |
| 5.2, the clause on KP Rem. 4.2 (changed) | KP lines 679–682; Tau Ceti module docstring | remark: profinite topology on the coefficients for the infinite pair, nothing on extensions; Tau Ceti: bijection of profinite extensions modulo continuous equivalence onto `H²(G, M)` | convention and library credit correct; "Baer classes" attribution not found in arXiv v1 | question |

The rows for the untouched statements stand as in the previous review, of `bb2ed16`.

- Source locators checked against the text (KP, arXiv:2301.10342v1): 4 in the changed passages (Thm. 1.2, Cor. 1.5 and the remark after it, Rem. 4.2, Prop. 4.14 and its proof); the sampled sections were not changed except 5.2 and 5.3, checked above.
- Library declarations opened at the pin: Mathlib `ContinuousAlternatingMap` (`Mathlib/Topology/Algebra/Module/Alternating/Basic.lean`); `TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv` (`Topology/Algebra/GroupExtension/Cohomology.lean`); `FirstOrder.Language.FGEquiv`, `PartialEquiv.instLE`, `Embedding.toPartialEquiv` through the elaborated statement.
- Cross-roadmap citations resolved on main: the 2 rows above. Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (20 theorems), no `set_option`, no sorried data; `#check` of the three changed declarations compared with the README.
- One-tactic probe on a copy: `exists_equiv_extending_of_isRado` and `exists_isProfiniteExteriorSquare` close with none of `rfl`, `simp`, `infer_instance`, `trivial`.
- The pull request's title and description still describe this head; nothing changed outside the folder; `metadata.toml` now has `core = true`.

Overlap check: read RandomGraphs, InfinitaryLogic (completed), StructuralRamseyAndTopologicalDynamics, ProfiniteProPGroups (completed); the undecorated Rado graph and `Pr(G(ℕ,p) ≅ R) = 1` are RandomGraphs' and Tau Ceti's, pro-`ℓ` groups are ProfiniteProPGroups'; the change adds no object, and nothing else is shared.

Source independence: changed passages only: 3 passages compared with 1 source (KP), none shared; largest share KP, 45 of 47 locators; contents not compared again (the change adds, removes and reorders no layer; independent in the previous review).
Research link: The headline targets are the group-theoretic half of Koymans–Pagano 2024, who use them to show that the maximal two-step nilpotent quotients of the absolute Galois groups of five imaginary quadratic fields are isomorphic, a negative result in the line of Neukirch–Uchida; rests on the README and on KP §1.
Scope: mainstream mathematics — Koymans–Pagano, Mathematische Zeitschrift 306 (2024), art. 31, Springer, states every headline target and central notion; venue verified from the Crossref record of DOI 10.1007/s00209-023-03424-1, text read as arXiv:2301.10342v1. The pull request's author matches neither author. Rado 1964 and Erdős–Rényi 1963 are background only.

## Not verifiable

- "KP footnote 2, to the proof of Prop. 4.14, printed p. 26" (5.10) and the clause that KP Rem. 4.2 reads `H²(G, ℤ_ℓ)` as Baer classes of extensions (5.2): neither is in arXiv v1; the journal text is behind a paywall, and arXiv has no later version.
- The journal's page numbers "p. 14" (3.1) and "p. 20" (4.5), as in the previous review.
- KP Cor. 1.5 is used as stated; its proof (KP §8) was not checked.

Automatic checks set aside as false positives: the report that the name of the weakly Rado predicate for groups occurs nowhere in the libraries (it is a declaration of `Suggested.lean`, in the namespace of the group structure).

## Source issues

- none

## For the human reviewers

- The README states repaired forms of published statements and says three printed proofs are incomplete (1.5, 5.3, 5.6–5.7, 5.10). The previous review confirmed each against arXiv v1; no published correction is cited.
- 5.8 defines weakly Rado groups through labels indexed without an order, which differ from KP's by a sign; the README proves agreement with KP's definition for well-orderings of type `ω` only and says so.
- Not tested against the journal text: KP was read as arXiv:2301.10342v1; the Math. Z. version, its page numbers and its footnotes were not opened, and two attributions of this head rest on it (question to the author).
