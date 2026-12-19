# Review of DecoratedRadoGroups (pull request #7246 at bb2ed16)
**Verdict:** needs changes

**Summary.** Changes are needed, all three of them one-clause repairs of false sentences beside the stated results: a Check of 5.3 is false at `ℓ = 2`, `f(w) = 2`; the Summary states the almost-sure Rado theorem without its hypothesis on the fibres of `f`; and the Downstream consumers paragraph drops the conditions of KP Thm. 1.2 at `ℓ = 2` and `ℓ = 3`, without which KP Cor. 1.5 refutes it. The four findings of the previous review are repaired, and every target, Lean signature and proof route was recomputed and holds. There are three small corrections and two format notes, none blocking; the human reviewers are asked about the repaired forms of published statements.

## R01 (P2) — The Check of 5.3 says `λ(v_ℓ(1), w)` is not a unit when `f(w) ≥ 2`; at `ℓ = 2`, `f(w) = 2` it is a unit, and (C4) forces what the Check calls a violation

A reader testing a candidate group at `ℓ = 2` against this Check (line 564) would reject every correct one with a vertex of level `2`.

`log₂` maps `1 + 2^{n+2} ℤ₂` onto `2^n ℤ₂`, so for odd `α` the element `log₂(1 + α 2^n)` has valuation exactly `n − 2`; at `n = 2` it is a unit of `ℤ/4` (for instance `log₂(5)` generates `ℤ₂`). Then (C4) reads `π_{v₂(1)} ∪ π_w = −(unit) · θ̃_w`, so `π_{v₂(1)} ∪ π_w` does generate `⟨θ̃_w⟩`. The Check of 1.1 that this one cites has the right bound: "never a unit when `f(w) ≥ 2` (when `f(w) ≥ 3` at `ℓ = 2`)", and 2.4 uses the unit at level `2` (the label out of `v₂(1)` is odd there, the one out of `v₂(2)` even).

Write "when `f(w) ≥ 2` (`f(w) ≥ 3` at `ℓ = 2`)" in the Check of 5.3.

## R02 (P2) — The Summary states that a graph with independent uniform labels is Rado with probability one, with no hypothesis on `f`; when a fibre of `f` is finite the probability is `0`

The Summary (lines 17–18) is where a reader takes the headline theorems from, and this one is false for a general `(Ω, f)`: "a graph with independent uniform labels is Rado with probability one, the Rado graphs forming a dense `G_δ` among all".

By the README's own Checks, a decorated graph in which `f⁻¹(1)` is finite is never Rado (2.4, line 279), and then the Rado set is empty and not dense (3.3, line 348). Sections 3.2 and 3.3 carry the hypothesis, as KP Thms. 2.8 and 3.9 do, and so do `ae_isRado` and `isGδ_dense_setOf_isRado` (`hfib`).

Add the hypothesis to the sentence: "when every level `n ≥ 1` is taken by infinitely many vertices, a graph with independent uniform labels is Rado with probability one, and the Rado graphs form a dense `G_δ`".

## R03 (P2) — The Downstream consumers paragraph says `G_K^2(ℓ)` is weakly Rado for every imaginary quadratic `K` with `Cl(K)[ℓ] = 0`; at `ℓ = 2` this is false without "2 inert in `K`"

The paragraph (lines 706–709) is the statement the roadmap exists for, and a consumer who writes the arithmetic roadmap from it would set a false target: "the Galois groups `G_K^2(ℓ)` of imaginary quadratic fields with `Cl(K)[ℓ] = 0` are weakly Rado groups".

KP Thm. 1.2 assumes in addition that `2` is inert in `K` when `ℓ = 2`, and that `K ⊗ ℚ₃ ≇ ℚ₃(ζ₃)` when `ℓ = 3`. The first cannot be dropped. Take `K = ℚ(√−7)`: its class number is `1`, `2` splits, and `3` is inert, so it satisfies the conditions at every odd `ℓ`. If `G_K^2(2)` were weakly Rado, 5.9 would give `G_K^2(ℓ) ≅ G_{ℚ(√−11)}^2(ℓ)` for every `ℓ`, hence `G_K^2 ≅ G_{ℚ(√−11)}^2` (a pro-nilpotent group is the product of its pro-`ℓ` parts), which KP Cor. 1.5 denies; KP remarks after it that the condition at `2` cannot be removed.

Add the two conditions: "… with `Cl(K)[ℓ] = 0`, `2` inert in `K` if `ℓ = 2`, and `K ⊗ ℚ₃ ≇ ℚ₃(ζ₃)` if `ℓ = 3` (KP Thm. 1.2), are weakly Rado groups".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | CohomologyOfGroups §5.2 | yes | yes | split cohomological sequence, `k` of global dimension ≤ 1, second map the evaluation; used at `k = ℤ`, `n = 2` |
| 4.1 | InductionRestrictionPartII RS.6.8 | yes | yes | `abelian_multiplier_exteriorSquare`, every abelian group, `a ∧ b ↦` class of `[a|b] − [b|a]`; the heading reads "6.8 … (RS.6.8)" |
| 4.1 | ProfiniteCohomology §2.1 | yes | yes | `Z2`, `B2`, `H2` for topological coefficients |
| 4.1 | ProfiniteCohomology §3.1 | yes | yes | `explicitH2IsoGroupCohomology`, discrete `G`, discrete module |
| 4.3 | ProfiniteCohomology §2.1 | yes | yes | |
| 4.3 | ProfiniteCohomology §4.2 | yes | yes, for discrete coefficients | the `ℤ_ℓ` case is now proved in 4.3 itself, and the route holds |
| 4.4 | ProfiniteCohomology §5.5 | yes | yes | five-term sequence, profinite `G`, closed normal `N` |
| 5.1 | ProfiniteCohomology §2.1 | yes | yes | |
| 5.1 | ProfiniteCohomology §8.1 | yes | yes | `explicitCup11` is one of the six shapes |
| 5.2 | ProfiniteCohomology §2.1 | yes | yes | |
| 5.2 | ProfiniteCohomology §8.1 | yes | yes | |
| Dependencies (Layers 4, 5) | ProfiniteCohomology §§2.1, 3.1, 4.2, 5.5, 8.1; CohomologyOfGroups §5.2; InductionRestrictionPartII RS.6.8 | yes | as above | |
| 3.2 (prose) | RandomGraphs §9.1 | yes | yes | `ae_isomorphic_rado` is named there |
| 3.3 (prose) | CountableStructureSpaces, Worked examples, item 4 | yes | yes | the `G_δ` class of the Rado graph |

## C01 — `metadata.toml` has the topic `math.NT` and no `core = true`

The roadmap is number theory, group theory and combinatorics, which the repository's README lists among the core areas; its three suppliers on main all carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## C02 — 5.2 attributes to KP Rem. 4.2 a statement the remark does not make

Line 527 reads "KP Rem. 4.2, that `H²(G, ℤ_ℓ)` with profinite coefficients classifies topological extensions". The remark only fixes the convention: for the pair `{v_ℓ(1), v_ℓ(2)}` the two `H²` groups are taken with the profinite topology on the coefficients `ℤ_ℓ`. The classification is Tau Ceti's `TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv`, which does exist at the pin. Saying "KP Rem. 4.2 takes `H²(G, ℤ_ℓ)` with profinite coefficients; that this group classifies profinite extensions is Tau Ceti's …" would be accurate; the same clause stands in the supplier contract (line 778).

## C03 — `Suggested.lean` declares its own `ContinuousAlternatingMap`, the name and the object of a Mathlib structure

The structure at line 368 (a biadditive map `A →+ A →+ B`, continuous on `A × A`, vanishing on the diagonal) is Mathlib's `ContinuousAlternatingMap ℤ A B (Fin 2)`, written `A [⋀^Fin 2]→L[ℤ] B` (`Mathlib/Topology/Algebra/Module/Alternating/Basic.lean`); I checked that this type elaborates for additive commutative groups with a topology and nothing more. Inside the roadmap's namespace the local structure hides Mathlib's, and the README does not mention it. `IsProfiniteExteriorSquare` would read the same on Mathlib's type; if the curried form is preferred for the statement, another name and a clause in its docstring saying how it relates to Mathlib's would do.

## N01 — `exists_equiv_extending_of_isRado` still installs the structure with `letI` inside its statement

The two other theorems of Layer 2 now pass `Φ.toStructure` explicitly; this one (line 279) could do the same, `∀ g : @FirstOrder.Language.FGEquiv (language ℓ) V V Φ.toStructure Φ.toStructure, …`.

## N02 — The docstring of `TwoNilpotentGroupOn` cites "KP Defs. 4.1, 5.1, 5.2"

KP 5.2 is a Proposition (the graph of a group at `ℓ = 2`), and the docstring of `LogNormalization.nonempty` points to "Conventions, Checks", a list the Conventions do not have.

## Questions for the author

- 5.10 cites "KP footnote 2" twice (step 2 and the second Check) for the existence of discontinuous homomorphisms onto `ℤ_ℓ`. The arXiv version has only the two footnotes with the authors' addresses, on its first page, and no remark on discontinuous characters near Prop. 4.14. Is the footnote in the printed version only? The mathematical claim itself holds (the quotient of `∏_v ℤ/ℓ^{f(v)}` by its torsion subgroup is torsion-free, cotorsion and not divisible when the levels are unbounded, so it has a summand that maps onto `ℤ_ℓ`).

## Earlier findings

- R01 of the previous review (scaling and reciprocity at odd `ℓ`): repaired. `IsReciprocity.scale` now takes `(h2 : ℓ = 2)`, and 1.3 says "At `ℓ = 2` it also preserves the reciprocity law" with the counterexample at `ℓ = 3`; recomputed, `1 + 1 + 0` even, `2 + 1 + 0` odd.
- R02 (level `0`): repaired. `TwoNilpotentGroupOn` has the field `level_pos : ∀ v, 1 ≤ level v`, and 5.2 names it.
- R03 (the universal coefficient sequence planned again): repaired. 4.1 says the sequence "is not proved here. It is CohomologyOfGroups §5.2 …", with InductionRestrictionPartII RS.6.8 and ProfiniteCohomology §3.1 on its *Needs:* line and in the supplier contracts; both sections state what is used (table above).
- R04 (`ℤ_ℓ` coefficients): repaired. 4.3 now proves the one case 5.2 uses, "`H²(A, ℤ_ℓ)` … is free of rank one over `ℤ_ℓ`, generated by the class of the cup cochain `π₁ ∪ π₂`", by a three-step route that I checked step by step (table below).
- C01–C04 and N02, N03: applied (the guarded form of `exists_labelTwo_ne_labelOne`; the compactness binders; 4.1, 4.3, 4.4 on the *Needs:* line of 5.2; `isExtensionPair_of_isRado` for arbitrary `Ψ`; the docstring of `Coord`; the existence of a normalization). N01: two of three statements changed (N01 above). The first question is answered by the second paragraph of 5.8, which I verified for order type `ω`; the second by the description, which says the page numbers are the journal's (not verifiable, below).

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions: `logLabel`, normalization | `ℓ=3, n=1, α=1`; `ℓ=2, n=2, 3`; `α ↦ α+ℓ` | `log₃4 ∉ 3ℤ₃`; valuation `n−1` odd, `n−2` at 2 (unit at `n=2`); change lies in `ℓ^n ℤ_ℓ` | agrees with KP §2, §3 openings | none |
| 1.1 decorated graphs, isomorphisms | KP Def. 2.1, 3.1 axioms against the fields | `labelOne_eq` guarded by `ℓ≠2 ∨ 2≤level`; `labelTwo` odd iff level 1; labels into `v_ℓ(i)` not stored | matches source | none |
| 1.2 reciprocity | `v=w`, `f=1`; two level-1 vertices, labels `0,0` | `0 ≡ 1` false; `0+0 ≢ 1` | distinctness needed; Check true | none |
| 1.3 scaling | `ℓ=3`, labels `1,1`, `γ=(2,1)`; `ℓ=2` any unit | `1+1+0=2` even, `2+1+0=3` odd; at 2 units odd, parity kept | true with `ℓ=2`; Lean has `h2` | none |
| 1.4 requests; Checks | all labels `0`, `S={s}`; all `λ(s,v)=0` at level 1 | `γ·1 ≠ 0`; incoming `1` never met | Checks true; reading of KP Def. 3.3 confirmed at the source | none |
| 1.5 weakly Rado ⇔ Rado up to scaling | label of `r(c_k)` from `s=r(c_j)` after scaling; converse | outgoing `γ⁻¹·γ·λ = λ`; incoming `γ_s·γ_s⁻¹λ = λ`; converse: ask `γ_s·inc` in scaled graph | repair of KP Step 2 correct; finite `V`: both sides false | none |
| 2.1 encoding, `nonempty_iso_iff` | two vertices of different level, exchange | symbol `f(v)=n` fails | bridge true both ways | none |
| 2.2 Rado ⇔ extension pairs | request ↦ graph on `S ⊔ {new}`; `V` empty | image `∉ S` by injectivity; empty `V`: both sides false | true; `IsExtensionPair` read at the pin | none |
| 2.3 uniqueness, homogeneity | hypotheses of `equiv_between_cg`; different `level`, same `L` | needs pairs `(Φ,Ψ)`, `(Ψ,Φ)`: `isExtensionPair_of_isRado` twice; request admissible in `Ψ` since `L` shared | true | N01 |
| 2.4 `exists_labelTwo_ne_labelOne` | `ℓ` odd `n=1`; `ℓ=2`, `n=2` | `ZMod ℓ` has a value `≠ logLabel`; at 2: `logLabel` odd, `fromTwo` even | true in guarded form | none |
| 3.1 the law | `ℓ=2`, two level-1 vertices; factors of `infinitePi` | sum odd a.s., one label uniform; every factor a probability measure, so not the junk value `0` | true; KP's free-pair condition `f(w) ≥ 2` confirmed | none |
| 3.2 a.s. Rado | realizing events for distinct `v`; finite fibre | disjoint coordinates, equal positive probability; finite fibre: probability `0` | true with `hfib`; Summary omits it | R02 |
| 3.3 dense `G_δ` | finite fibre | Rado set empty, space nonempty | hypothesis needed and present | R02 |
| 4.1 the finite case | `(ℤ/2)², ℤ/2`; `ℤ/4, ℤ/4`; commutator of `(0,a),(0,b)` | `8 = 4·2`; `∧²=0`, `H²=ℤ/4`; `c(a,b) − c(b,a)` | true; sequence cited from suppliers | none |
| 4.2 `∧²_prof` | `ℤ_ℓ`; `ℤ_ℓ²` | `lim ∧²(ℤ/ℓ^n) = 0`, abstract `⋀² ≠ 0`; `lim ℤ/ℓ^n = ℤ_ℓ` | KP Prop. 4.3 | C03 |
| 4.3 `H²(ℤ_ℓ², ℤ_ℓ)` | inflation `ℤ/ℓ^{m+n} → ℤ/ℓ^m` on `Ext¹(·, ℤ/ℓ^n)`; lifting primitives; antisymmetrization | multiplication by `ℓ^n = 0`; cosets of finite `Hom(A, ℤ/ℓ^n)`, limit nonempty; `a·det ≠ 0` for `a ≠ 0` | rank one, symmetric classes `0`: true | none |
| 4.4 `ν_G`, converse | `ℤ_ℓ`; `(ℤ/ℓ)²`; Heisenberg `ℓ³` (order 8 at `ℓ=2`) | `∧²=0`; `∧²=ℤ/ℓ ≠ 0 = [G,G]`; `ℤ/ℓ ↠ ℤ/ℓ` | iff holds by duality | none |
| 4.5 Prop. 4.5 (Lean) | Heisenberg `→ (ℤ/ℓ)²` | `hsurj`, `hinj` hold, kernel `ℤ/ℓ`; target not free on abelianization | target hypothesis needed and present | none |
| 4.6 | `f=(1,2)` | `∧² ≅ ℤ/ℓ` | KP Prop. 4.6 | none |
| 5.1 `theta` | `ℓ=3, n=1, γ=1`; general `γ` | `θ(1,2)=θ(2,2)=1`, `θ(1,1)=0`; `Σ_k θ(k,1) = γ⁻¹`, so `ℓ^n γ·lift = 1` | KP's normalization in (C4) | none |
| 5.2 groups on `(Ω,f,g)` | (C3) at `{v_ℓ(1),v_ℓ(2)}`, mixed and finite pairs; level `0` | image of `H²` = image of `Ext¹` iff cup class in span of `θ̃`; level `0` excluded by `level_pos` | equivalent to KP's (C3) | C02, N02 |
| 5.3 order-free labels | exchange `x,y`; `x<y` against KP Prop. 4.7; `ℓ=2`, `f(w)=2` | relation changes sign; `λ=λ^KP`, `λ(w,v) = −λ^KP(w,v)`; `logLabel` a unit of `ℤ/4` | definition sound; second Check false at 2 | R01 |
| 5.5 model groups | identity, inverse, commutator of `e_x, e_y`; `dμ` | `θ(0,ρ)=0`; `(−μ−θ(ρ,−ρ), −ρ)`; `1` on `(x,y)`; `μ+μ'−(μ+μ'+θ) = −θ` | graph of `Gr(Φ,≤)` is `Φ` | none |
| 5.6 change of order | flipped pair | `θ_{x,y}+θ_{y,x} = ρ_xρ′_y+ρ_yρ′_x`; homomorphism defect `0` | true with sign `+ρ_xρ_y` | none |
| 5.7 graph determines group | `g ↦ (φ(g), π(g))`; KP Prop. 4.11 with order-reversing `γ` | `φ(gh) = φ(g)+φ(h)+θ`; KP indexes by `γ⁻¹v < γ⁻¹w` | true; KP's proof needs 5.6 | none |
| 5.8 scaling | `π_v ↦ γ_v π_v`; type-`ω` order | `λ′(x,y) = γ_x λ(x,y)`, labels from `v_ℓ(i)` fixed; above `S` only outgoing labels negate | true; agreement with KP for type `ω` | none |
| 5.9 weakly Rado groups isomorphic | chain 1.5 → `exists_scale` → 2.3 → 5.7; finite `V` | each link above; finite `V`: hypothesis false | true | none |
| 5.10 kernel characteristic | `ℓ=2, f(w)=3`; step 1 terms; step 3, `b=ℓ^k u` | `2·logLabel` valuation `2 < 3`; `π∪π = d(−binom(π,2))`, `ℓ^e·logLabel = 0`; `ℓ^{k+2e−1} θ̃_w ≠ 0` for `n > k+2e−1` | proof correct for both parities of `ℓ` | question |
| Downstream consumers | `K = ℚ(√−7)`, `ℓ = 2` | README: weakly Rado; KP Cor. 1.5: `G_K^2 ≇ G_{ℚ(√−11)}^2` | false without "2 inert" | R03 |

- Source locators checked against the text (KP, arXiv:2301.10342v1): 45, covering the 15 sampled sections and every other locator of the README; all at the stated numbers except the footnote and the two page numbers listed below.
- Library declarations opened at the pin: `FirstOrder.Language.FGEquiv`, `IsExtensionPair`, `equiv_between_cg`, `Embedding.toPartialEquiv` (`ModelTheory/PartialEquiv.lean`); `Measure.infinitePi` (`Probability/ProductMeasure.lean`); `dense_iInter_of_isOpen`; `TopologicalAbelianization`; `MeasureTheory.Measure.haar`; Mathlib's `ContinuousAlternatingMap`; `TauCeti.IsProP`; `TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv`; `TauCeti.ContCohomology.H2`, `explicitCup11`, `explicitH2IsoGroupCohomology`; `TauCeti.radoGraph`.
- Cross-roadmap citations resolved on main: 14 rows of the table above, all found. Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (20 theorems), no `set_option`, no sorried data. The 50 elaborated signatures were compared with the README; the two binders reported as dropped are `Fact ℓ.Prime` on `decoratedGraphLaw` and `theta`, which do not use primality.
- One-tactic probe on a copy of the file: none of the 20 theorems closes with `simp`, `rfl`, `infer_instance` or `trivial`.
- Headline theorems (1.5, 2.3, 3.2, 3.3, 4.2, 4.5, 5.3, 5.4, 5.7, 5.9, 5.10) are stated; the module docstring names what is in the README only (the model groups, the limit construction, the coefficient sequence, the law at `ℓ = 2`).
- Downstream use: "two weakly Rado groups on countable `(Ω,f,g)`, `(Ω′,f′,g′)` are isomorphic as topological groups" (Downstream consumers; KP Thms. 4.13, 5.8), 9 clauses: pro-`ℓ` → `TauCeti.IsProP` with the compactness binders; class ≤ 2 → `commutator G ≤ center`; characters → `G →ₜ* Multiplicative _`; (C2) → 5.2; (C3), (C4) → 5.1, 5.2, `IsContCoboundary`, `theta`, `logLabel`; graph → 5.3 `IsGraph`; weakly Rado → 1.4, 5.8; countable → `[Countable V]`; conclusion → `G ≃ₜ* G′`. Stated as `nonempty_continuousMulEquiv`. The arithmetic hypothesis under which a Galois group is such a group is outside this roadmap and is misstated in the prose (R03).
- Downstream use: "every automorphism of the topological group preserves `ker π_{v_ℓ(1)}`" (KP Props. 4.14, 5.9), 3 clauses: weakly Rado group → 5.8; automorphism → `G ≃ₜ* G`; kernel → `χOne.toMonoidHom.ker`. Stated as `map_ker_χOne`.

Overlap check: read RandomGraphs, InfinitaryLogic (completed), StructuralRamseyAndTopologicalDynamics, ProfiniteProPGroups (completed); the undecorated Rado graph and `Pr(G(ℕ,p) ≅ R) = 1` are RandomGraphs' and Tau Ceti's, pro-`ℓ` groups are ProfiniteProPGroups'; decorated graphs, the profinite exterior square and groups free on their abelianization occur in no other roadmap, open or on main (searched by object). The pull request changes nothing outside the folder.

Source independence: 14 passages compared with 1 source (KP), none shared beyond formulas and hypothesis lists; largest share KP, 45 of 47 locators; contents compared with KP: independent (Layers 1–3 cut KP §§2–3 by subject and treat both primes at once, Layer 4 is KP §4.1, Layer 5 merges §4.2 and §5; the order 1, 2, 4 → 5 is forced by the *Needs:* lines of 5.4, 5.7 and 5.9).
Research link: The headline targets are the group-theoretic half of Koymans–Pagano 2024, who use them to show that the maximal two-step nilpotent quotients of the absolute Galois groups of five imaginary quadratic fields are isomorphic, a negative result in the line of Neukirch–Uchida; rests on the README and on KP §1.
Scope: mainstream mathematics — Koymans–Pagano, Mathematische Zeitschrift 306 (2024), art. 31, Springer, states every headline target and central notion; venue verified from the Crossref record of DOI 10.1007/s00209-023-03424-1, text read as arXiv:2301.10342v1. The pull request's author matches neither author. Rado 1964 and Erdős–Rényi 1963 are background only.

## Not verifiable

- "KP footnote 2" (5.10): not in the arXiv version, the only one read (question above).
- The journal's page numbers "p. 14" (3.1) and "p. 20" (4.5): in the arXiv version the first passage is on its page 15, the second on its page 20; the journal's pagination was not read.
- Rado 1964 and Erdős–Rényi 1963: cited bibliographically for the undecorated graph; no statement rests on them; not opened.
- The instance of R03 rests on KP Cor. 1.5 as stated; its proof (KP §8) was not checked.

Automatic checks set aside as false positives: the report that the name of the weakly Rado predicate for groups occurs nowhere in the libraries (it is a declaration of `Suggested.lean`, in the namespace of the group structure).

## Source issues

- **Gap** in KP at Prop. 2.5, proof, Step 2: the source says the graph scaled by the units of the chosen vertices realizes every request; it should also correct the incoming labels from already scaled vertices of `S`; affects the proof.
- **Misprint** in KP at Prop. 2.5, proof, Step 2, last sentence: the source says the scaled graph is weakly Rado; it should be Rado; affects nothing.
- **Misprint** in KP at Def. 3.1: the source says the category is defined as in Definition 3.1; it should be Definition 2.1; affects nothing.
- **Misprint** in KP at Def. 3.2: the source says the congruence holds for all pairs of finite vertices; it should be for distinct ones, since `v = w` of level one gives `0 ≡ 1`; affects a stated result.
- **Misprint** in KP at Def. 3.3, second requirement: the source says the labels into the two infinite vertices vanish if `n ≥ 2`; it should be for every `n`; affects a stated result.
- **Misprint** in KP at Def. 3.3, third requirement: the source says the congruence uses the label from `v₂(2)` to the vertex being requested; it should be the requested value `λ_{v₂(2)}(2)`; affects nothing.
- **Misprint** in KP at §3, paragraph after (3.1): the source says the index pairs exclude `v = v₂(1)` if `f(w) = 1`; it should be if `f(w) ≥ 2`; affects nothing.
- **Misprint** in KP at Prop. 4.3, proof, third paragraph: the source says the limit homomorphism goes from `A` to `B`; it should be from `∧²_prof A` to `B`; affects nothing.
- **Gap** in KP at Prop. 4.11, proof: the source says permuting coordinates along a graph isomorphism is a homomorphism of the model groups; it should also treat pairs whose order the isomorphism reverses; affects the proof.
- **Error** in KP at Prop. 5.9, proof: the source says the proof is identical to that of Prop. 4.14; it should use `4 · (χ ∪ π₀) = 0`, since `2 · (π_{v₂(1)} ∪ π_w) ≠ 0` when `f(w) ≥ 3`; affects the proof.

## For the human reviewers

- The README states repaired forms of published statements and says three printed proofs are incomplete (1.5, 5.3, 5.6–5.7, 5.10). I confirmed each against arXiv v1; no published correction is cited.
- 5.8 defines weakly Rado groups through labels indexed without an order, which differ from KP's by a sign; the README proves agreement with KP's definition for well-orderings of type `ω` only and says so.
- Not tested against the journal text: KP was read as arXiv:2301.10342v1; the Math. Z. version, its page numbers and its footnotes were not opened.
