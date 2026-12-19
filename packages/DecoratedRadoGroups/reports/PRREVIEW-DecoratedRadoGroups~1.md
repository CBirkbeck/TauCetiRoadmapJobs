# Review of DecoratedRadoGroups (pull request #7246 at d95ec70)
**Verdict:** needs changes

**Summary.** Changes are needed: two statements of `Suggested.lean` are false as written (scaling preserves the reciprocity law is stated for every prime and fails at `ℓ = 3`; the graph of a group is claimed to exist although the group structure allows a vertex of level `0`), section 4.1 plans again the universal coefficient sequence that CohomologyOfGroups and InductionRestrictionPartII already own, and one sentence of 4.3 on `ℤ_ℓ` coefficients has no supplier. There are four small corrections and three format notes, none blocking. The repairs of the printed paper that the README makes (Prop. 2.5 Step 2, Prop. 4.11, Prop. 5.9, the order-free labels) were checked against the source and hold; whether a roadmap should carry them is left to the human reviewers.

## R01 (P1) — `IsReciprocity.scale` is stated for every prime `ℓ` and is false for odd `ℓ`

The theorem in `Suggested.lean` (line 132) has no hypothesis `ℓ = 2`, while `IsReciprocity` is a parity condition on the representatives `.val` of the labels. For odd `ℓ` a unit can change that parity, so an implementer is asked to prove a false statement.

At `ℓ = 3`, take two vertices of level `1` with `λ(v, w) = λ(w, v) = 1` and `λ(v₃(2), ·) = 0`: the sum `1 + 1 + 0` is even, so the law holds. Scale by `γ_v = −1 = 2`, `γ_w = 1`: the labels become `2` and `1`, and `2 + 1 + 0 = 3` is odd. I checked this in Lean on a copy of the file: with this graph and this `γ`, the theorem as stated gives `False` for every `L : LogNormalization 3`. The README's 1.3 gives the reason "units of `ℤ/2^m` are odd", which is the case `ℓ = 2` only.

Add the hypothesis `(h2 : ℓ = 2)` to the theorem, and say "at `ℓ = 2`" in the sentence of 1.3.

## R02 (P2) — `existsUnique_isGraph` fails when a vertex has level `0`, which `TwoNilpotentGroupOn` allows

`DecoratedGraph` has the field `level_pos : ∀ v, 1 ≤ level v`; `TwoNilpotentGroupOn` (line 428) has no such condition and none of its fields forces it for odd `ℓ`. So `existsUnique_isGraph` (line 487) asserts the existence of a term of a type that can be empty.

Instance, `ℓ` odd: `G` the group of upper unitriangular `3 × 3` matrices over `ℤ_ℓ`, `χOne` and `χTwo` the two superdiagonal entries, `V` a one-point type with `level = 0`, `χ` trivial into `ZMod 1`. (C1) and (C2) hold, `cup_one_two` holds because the corner entry is a cochain with coboundary `∓ χOne · χTwo`, every other field is an identity in `ZMod 1`, and `cup_two_mod_two` is vacuous. No `DecoratedGraph ℓ L V level` exists, so the `∃!` is false. The README's Conventions say finite levels are `≥ 1`; the Lean structure does not.

Add `level_pos : ∀ v, 1 ≤ level v` as a field of `TwoNilpotentGroupOn` (or as a hypothesis of `existsUnique_isGraph`).

## R03 (P2) — Section 4.1 plans the universal coefficient sequence that two roadmaps on main already own

4.1 sets as a target the split exact sequence `0 → Ext¹(A, B) → H²(A, B) → Hom(∧²A, B) → 0` with *Needs:* only ProfiniteCohomology §2.1 and Mathlib's `exteriorPower`. CohomologyOfGroups §5.2 states the split cohomological universal coefficient sequence `0 → Ext¹_k(Hₙ₋₁(G, k), A) → Hⁿ(G, A) → Hom_k(Hₙ(G, k), A) → 0` for every group and every `k` of global dimension at most one, and InductionRestrictionPartII RS.6.8 states `Λ²A ≅ H₂(A, ℤ)` for every abelian group, sending `a ∧ b` to the class of `[a|b] − [b|a]`. With `n = 2`, `k = ℤ`, `G = A` these give the sequence of 4.1, for all abelian `A` and `B` and not only finite ones (4.1 itself opens with finite `B` and then takes `B = ℚ/ℤ`). Both roadmaps are on main and may be consumed.

Cite CohomologyOfGroups §5.2 and InductionRestrictionPartII RS.6.8 on the *Needs:* line of 4.1 and under `## Exact supplier contracts`, with ProfiniteCohomology's comparison of the explicit `H²` with `groupCohomology` for the transport, and keep as 4.1's own content what those sections do not state: that on the explicit `H²` the `Ext¹` part is the classes of symmetric cocycles, that the second map is `c ↦ c(a, b) − c(b, a)`, and the generators for `ℤ/m × ℤ/n`.

## R04 (P2) — The sentence of 4.3 on `H²(ℤ_ℓ^r, ℤ_ℓ)` with profinite coefficients rests on nothing cited

4.3 asserts that for `A = ℤ_ℓ^r` and `B = ℤ_ℓ` with its topology "`Ext¹` vanishes and `H²(A, ℤ_ℓ)` … is `Hom_cont(∧²_prof A, ℤ_ℓ)`", and 5.2 uses it to identify the printed (C3) at the pair `{v_ℓ(1), v_ℓ(2)}` with the vanishing of `π_{v_ℓ(1)} ∪ π_{v_ℓ(2)}`. The route 4.3 names is the colimit over finite quotients, ProfiniteCohomology §4.2, and that theorem is for discrete coefficients (its layer opens "For profinite `G` and discrete `M`"). The passage from the coefficients `ℤ/ℓ^n` to continuous cochains in `ℤ_ℓ` is a separate step (the reductions give `H²(A, ℤ_ℓ) → lim_n H²(A, ℤ/ℓ^n)`, and one must show it bijective); I found no section of ProfiniteCohomology or its Part II that states it.

State that step as part of 4.3 with its own route (for instance: the groups `H¹(A, ℤ/ℓ^n)` are finite, so the primitives of the reductions of a cocycle can be chosen compatibly), or reduce the sentence to what 5.2 uses, that `H²(ℤ_ℓ², ℤ_ℓ)` is generated by the cup class, with that argument.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ProfiniteCohomology §2.1 | yes | yes | explicit `Z2`, `B2`, `H2`; the sequence itself is owned elsewhere (R03) |
| 4.3 | ProfiniteCohomology §4.2 | yes | for discrete coefficients only | not for the `ℤ_ℓ`-coefficient sentence (R04) |
| 4.4 | ProfiniteCohomology §5.5 | yes | yes | five-term sequence, profinite `G`, closed normal `N`, discrete `ℚ/ℤ` |
| 5.1 | ProfiniteCohomology §§2.1, 8.1 | yes | yes | `explicitCup11` is one of the six shapes of §8.1 |
| 5.2 | ProfiniteCohomology §§2.1, 8.1 | yes | yes | |
| Layer 4, Layer 5 (Dependencies) | ProfiniteCohomology §§2.1, 4.2, 5.5, 8.1 | yes | as above | |
| 3.2 (prose) | RandomGraphs §9.1 | yes | yes | `ae_isomorphic_rado` is named there |
| 3.3 (prose) | CountableStructureSpaces, Worked examples, item 4 | yes | yes | the `G_δ` class of the random-graph axioms |

## C01 — At `ℓ = 2`, `exists_labelTwo_ne_labelOne` is met by a vertex of level `1`, where the label out of `v₂(1)` is free

The docstring and 2.4 use the statement to show that no bijection exchanges the two infinite vertices, and that argument needs a vertex at which `λ(v_ℓ(1), ·)` is forced by `f` and `g`. At `ℓ = 2` a vertex of level `1` with `λ(v₂(2), w) = 1` and `λ(v₂(1), w) = 0` satisfies the Lean statement and says nothing about the exchange. Stating it as `∃ w, (ℓ ≠ 2 ∨ 2 ≤ level w) ∧ Φ.labelTwo w ≠ Φ.labelOne w` would carry KP Rem. 2.7 for every prime; 2.4 already constructs such a `w`.

## C02 — `existsUnique_isGraph` and `exists_scale` do not assume `G` compact and totally disconnected

The README's (C1) is "pro-`ℓ`", and every other theorem of Layer 5 carries `[CompactSpace G] [TotallyDisconnectedSpace G]`; these two (lines 487 and 525) do not, and `TauCeti.IsProP` at the pin (`Topology/Algebra/Group/Profinite/ProP/Basic.lean`) only says that the quotients by open normal subgroups are `ℓ`-groups. The route of 5.3 (injectivity of inflation on `Ext¹`, the five-term sequence) uses profiniteness. I did not find a non-compact counterexample; the two signatures would agree with the README with the two instance binders added, or with compactness made part of the structure.

## C03 — The *Needs:* lines of 5.2 and 5.3 omit Layer 4

5.2 says the equivalence of its (C3) with the printed form is "part of this section" and derives it from 4.1 (generators of `H²` of a product of two cyclic groups) and, for the pairs with an infinite vertex, from 4.3; its Check, the injectivity of `Ext¹(G^ab, B) → H²(G, B)`, uses the transgression of 4.4, and 5.3 takes its uniqueness from that Check. The lines list `5.1; ProfiniteCohomology §2.1, §8.1` and `1.1, 5.2`. Add 4.1, 4.3 and 4.4 to the line of 5.2.

## C04 — 2.3 applies `equiv_between_cg` to a pair of infinite graphs, and 2.2 supplies extension pairs only from finite graphs

Mathlib's `FirstOrder.Language.equiv_between_cg` (`ModelTheory/PartialEquiv.lean`) takes `L.IsExtensionPair M N` and `L.IsExtensionPair N M` for the two countable structures themselves. 2.2 gives `IsExtensionPair` from every finite `Ψ` into a Rado `Φ`. The missing sentence is short (a finitely generated partial equivalence between two Rado graphs and a new point give a request over its finite image), and 2.3 would be complete with it.

## N01 — Three theorems put `letI := Φ.toStructure` inside their statement

`nonempty_iso_iff`, `isRado_iff_isExtensionPair` and `exists_equiv_extending_of_isRado` install the structure with `letI` in the signature; passing it explicitly (`@FirstOrder.Language.IsExtensionPair _ U V Ψ.toStructure Φ.toStructure`) keeps the statement free of local instances.

## N02 — `Coord` has a label coordinate for the pairs `(v, v)`

3.1 takes the labels of distinct finite vertices as coordinates; the Lean product also has the diagonal ones, which `ofCoords` ignores. The law is unaffected; one clause in the docstring of `Coord` would say so.

## N03 — A Check that a logarithm normalization exists

Every theorem is quantified over `L : LogNormalization ℓ`. A Check in the Conventions, that `x ↦ log(x)/q` on `1 + qℤ_ℓ` is one (and that `log₃(4) ≢ 0 mod 3` for it), would show the type is inhabited.

## Questions for the author

- 5.8 defines weakly Rado groups through the order-free labels, and 5.9 cites KP Thms. 4.13 and 5.8, whose hypothesis is weak Rado for the labels `λ^KP` of a fixed well-ordering. For a well-ordering of type `ω` the two agree (all but finitely many realizers lie above `S`, and the sign of the outgoing labels is absorbed by the unit). For other well-orderings I could not decide it: the realizers of a request may lie on either side of the elements of `S`. Is the equivalence intended, and should 5.8 state under which orderings it holds?
- The README cites "KP's p. 14" (3.1) and "KP p. 20" (4.5) as printed pages. In the arXiv version the first passage is on its page 15 and the second on its page 20; I could not read the journal's pagination. Are both numbers the journal's?

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.1 decorated graphs; `logLabel` | `ℓ=3, f=1, g=1`; `ℓ=2, f=2,3`; dependence on `α` | `log₃4 ≢ 0 mod 3`; valuation `f−1` odd, `f−2` at 2; changing `α` by `ℓ` (4) moves image into `ℓ^n ℤ_ℓ` | agrees with KP Defs. 2.1, 3.1 | none |
| Conventions: normalization automatically continuous | abstract hom `ℤ_ℓ → ℤ_ℓ` | `φ(ℓ^n x) = ℓ^n φ(x)`, so `ℓ^n ℤ_ℓ ↦ ℓ^n ℤ_ℓ` | true | N03 |
| 1.2 reciprocity | `v = w`, `f = 1`; two level-1 vertices with labels `0, 0` | `0 ≡ 1` false; `0 + 0 ≢ 1` | distinctness needed, Check true | none |
| 1.3 scaling preserves reciprocity (Lean) | `ℓ=3`, labels `1, 1`, `γ = (2, 1)` | before `1+1+0 = 2`, after `2+1+0 = 3` | false for odd `ℓ` | R01 |
| 1.4 Checks | all labels `0`, `S = {s}`; all `λ(s, v) = 0` at level 1 | request `λ(v,s)=1`: `γ·1 ≠ 0`; request `λ(s,v)=1` unmet | both Checks true | none |
| 1.5 weakly Rado ⇔ Rado up to scaling | incoming label of `r(c_k)` from `s = r(c_j)` after scaling | KP: `γ_s λ_s(2)`; README: `γ_s · γ_s⁻¹ λ = λ` | KP Step 2 incomplete, repair correct; finite `V`: both sides false | none |
| 2.1 encoding, `nonempty_iso_iff` | two vertices of different level, exchange | unary symbol `f = n` fails | bridge true | N01 |
| 2.2 Rado ⇔ extension pairs | request ↦ graph on `S ∪ {new}`; reciprocity of `Ψ` at 2 | new point's image `∉ S` by injectivity; request parity = `Ψ`'s law | true both directions | C04 |
| 2.3 uniqueness, homogeneity | `equiv_between_cg` hypotheses | needs pairs `(Φ, Φ′)`, `(Φ′, Φ)`; 2.2 gives finite `Ψ` | true, one step unstated | C04 |
| 2.4 `exists_labelTwo_ne_labelOne` | `ℓ=2`, level 1; level 2 | level 1: `1 ≠ 0` with free `λ(v₂(1),·)`; level 2: `logLabel` odd, `λ(v₂(2),·)` even | true, weak at 2 | C01 |
| 3.1 the law at `ℓ = 2` | two level-1 vertices | `λ(v,w)+λ(w,v)` odd a.s.; `λ(v,w)` uniform | coset and product descriptions agree | none |
| 3.2 a.s. Rado | events for distinct `v` | coordinates `g(v), λ(v₂(2),v), λ(v,s), λ(s,v)` disjoint; equal positive probability | true; `infinitePi` not junk (all factors probability measures) | none |
| 3.3 dense `G_δ` | finite fibre | Rado set empty, not dense | hypothesis needed; open dense sets, countably many | N02 |
| 4.1 sequence | `(ℤ/2)², ℤ/2`; `ℤ/4, ℤ/4` | `8 = 4·2`; `∧² = 0`, `H² = ℤ/4` | true; owned on main | R03 |
| 4.2 `∧²_prof` | `ℤ_ℓ`; `ℤ_ℓ²` | `lim ∧²(ℤ/ℓ^n) = 0`; `⋀²_ℚ ℚ_ℓ ≠ 0`; `lim ℤ/ℓ^n = ℤ_ℓ` | KP Prop. 4.3; Hausdorff follows from totally disconnected group | none |
| 4.3 profinite sequence, "split" | purity of `Ext¹` in the colimit | pure at each finite stage, bounded exponent ⇒ direct summand | split true; `ℤ_ℓ` sentence unsupplied | R04 |
| 4.4 `ν_G`, converse | abelian `ℤ_ℓ`, `(ℤ/ℓ)²`; Heisenberg `ℓ³` | `∧² = 0`; `∧² = ℤ/ℓ ≠ 0`; `ℤ/ℓ ↠ ℤ/ℓ` | iff by duality (dual injective, bijective iff inflation zero) | none |
| 4.5 Prop. 4.5 | Heisenberg `→ (ℤ/ℓ)²` | iso on abelianizations, kernel `ℤ/ℓ` | target hypothesis needed; statement true | none |
| 4.6 product of cyclic groups | `f = (1, 2)` | `∧² ≅ ℤ/ℓ` | KP Prop. 4.6 | none |
| 5.1 `theta` | `ℓ=3, n=1, γ=1` | `θ(1,2)=θ(2,2)=1, θ(1,1)=0`; `Σ_k θ(k,1) = 1 = γ⁻¹` | matches KP (C4) normalization | none |
| 5.2 groups on `(Ω, f, g)` | level `0` vertex, `ℓ` odd | all fields hold in `ZMod 1`; no decorated graph | Lean lacks `level ≥ 1` | R02, C02, C03 |
| 5.3 order-free labels | exchange `x, y`; scaling `π_v ↦ γ_v π_v` | relation invariant (`π_y∪π_x = −π_x∪π_y`); `λ′(x,y) = γ_x λ(x,y)` | consistent with KP Prop. 4.7 via `λ(w,v) = −λ^KP(w,v)`; Prop. 6.4 gives `π_x(Frob_y)` | none |
| 5.5 model groups | commutator of `e_x, e_y`; inverse | `θ(e_x,e_y) − θ(e_y,e_x) = 1` on `(x,y)`; `(−μ − θ(ρ,−ρ), −ρ)` | graph of `Gr(Φ)` is `Φ` (`θ = −dφ`) | none |
| 5.6 change of order | flipped pair | `θ_{x,y}+θ_{y,x} = ρ_xρ′_y+ρ_yρ′_x`; map `ρ_xρ_y − μ` is a homomorphism (difference `0`) | true; sign as stated | none |
| 5.7 graph determines group | KP Prop. 4.11 with order-reversing `γ` | KP's map indexes target by `γ⁻¹v₂ < γ⁻¹w₂`; `θ` differs by `ρ_xρ′_y − ρ_yρ′_x` | KP proof assumes order preserved; repair correct | none |
| 5.9 weakly Rado groups isomorphic | chain 1.5 → 2.3 → 5.7 → 5.8 | each link checked above | true for order-free labels | question 1 |
| 5.10 kernel characteristic | `ℓ=2, f(w)=3`; step 3 with `b = ℓ^k u` | `2·logLabel` has valuation `2 < 3`, so `≠ 0`; `ℓ^{k+2e−1} θ̃_w ≠ 0` for `n > k+2e−1` | KP's exponent fails at 2; `e = 2` proof correct | none |

- Source locators checked against the text: 15 sampled sections plus 5.3, 5.8, 5.10 and the Conventions, 34 locators of KP (arXiv:2301.10342v1), all at the stated numbers.
- Library declarations opened at the pin: `FirstOrder.Language.IsExtensionPair`, `FGEquiv`, `equiv_between_cg` (`ModelTheory/PartialEquiv.lean`); `Measure.infinitePi` (`Probability/ProductMeasure.lean`); `dense_iInter_of_isOpen`; `TopologicalAbelianization`; the discrete topology on `ZMod N` (`Topology/Instances/ZMod.lean`); `TauCeti.IsProP`; `TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv`; `TauCeti.ContCohomology.H2`, `explicitCup11`; `TauCeti.radoGraph`.
- Cross-roadmap citations resolved on main: ProfiniteCohomology §§2.1, 4.2, 5.5, 8.1; RandomGraphs §9.1; CountableStructureSpaces worked example 4; all exist. Dependency check: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (18 theorems). `#check`-level comparison of the 48 elaborated signatures with the README: the two binders reported as dropped are `Fact ℓ.Prime` on definitions that do not use primality; the mismatches found are R01, R02, C02.
- One-tactic probe: decided by reading; no theorem restates a definition. `IsReciprocity.scale` was refuted on a copy of the file (R01).
- Downstream use: "two weakly Rado groups on countable `(Ω, f, g)`, `(Ω′, f′, g′)` are isomorphic as topological groups" (Downstream consumers; KP Thms. 4.13, 5.8), 9 clauses: pro-`ℓ` → `TauCeti.IsProP` with the compactness binders; class ≤ 2 → `commutator G ≤ center`; characters → `G →ₜ* Multiplicative _`; (C2) → 5.2; (C3), (C4) → 5.1, 5.2, `IsContCoboundary`, `theta`, `logLabel`; graph → 5.3 `IsGraph`; weakly Rado → 1.4, 5.8; countable → `[Countable V]`; conclusion → `G ≃ₜ* G′`. Stated in Lean as `nonempty_continuousMulEquiv`.
- Downstream use: "every automorphism of the topological group preserves `ker π_{v_ℓ(1)}`" (KP Props. 4.14, 5.9), 3 clauses: weakly Rado group → 5.8; automorphism → `G ≃ₜ* G`; kernel → `χOne.toMonoidHom.ker`. Stated as `map_ker_χOne`.
- Overlap check: read RandomGraphs, InfinitaryLogic (completed), StructuralRamseyAndTopologicalDynamics, ProfiniteProPGroups (completed), ProfiniteCohomologyPartII, CohomologyOfGroups; the undecorated Rado graph is RandomGraphs' and Tau Ceti's; the universal coefficient sequence is CohomologyOfGroups §5.2 with InductionRestrictionPartII RS.6.8 (R03); the profinite exterior square, groups free on their abelianization and decorated graphs have no other owner (ProfiniteCohomologyPartII §4.2 is the non-abelian exterior square of a discrete group, a different object). The pull request changes nothing outside the folder.

Source independence: 20 passages compared with 1 source (KP), none shared beyond formulas and hypothesis lists; largest share KP, 40 of 42 locators; contents compared with KP: independent (Layers 1–3 treat both primes at once across KP §§2–3 and add the relational encoding and the generic statement, Layer 5 merges KP §4.2 and §5; the order 1, 2, 4 → 5 is forced by the *Needs:* lines of 5.4, 5.7, 5.9).
Research link: The headline targets are the group-theoretic half of Koymans–Pagano 2024, who use them to show that the maximal two-step nilpotent quotients of the absolute Galois groups of five imaginary quadratic fields are isomorphic, a negative answer in the line of Neukirch–Uchida; rests on the README and KP §1.
Scope: mainstream mathematics — Koymans–Pagano, Math. Z. 306 (2024), Springer, states every headline target and central notion; venue verified from the Crossref record of DOI 10.1007/s00209-023-03424-1, text read as arXiv:2301.10342v1. Rado 1964 and Erdős–Rényi 1963 are background only.

## Not verifiable

- The journal's pagination of KP ("p. 14" in 3.1, "p. 20" in 4.5): only the arXiv version (v1, the only one) was read; its theorem, definition and equation numbers agree with every number the README cites.
- Rado 1964 and Erdős–Rényi 1963: cited bibliographically for the undecorated graph, no statement of the roadmap rests on them; not opened.
- The instance for R02 was verified by hand, not in Lean.

Automatic checks set aside as false positives: the report that the name of the weakly Rado predicate for groups occurs nowhere (it is declared in `Suggested.lean` at line 534).

## Source issues

- **Gap** in KP at Prop. 2.5, proof, Step 2: the source says the scaled graph realizes every request with the scaling units of the chosen vertices; it should also correct the incoming labels from already scaled vertices of `S`; affects the proof.
- **Misprint** in KP at Prop. 2.5, proof, Step 2, last sentence: the source says the scaled graph is weakly Rado; it should be Rado; affects nothing.
- **Misprint** in KP at Def. 3.1: the source says the category is defined as in Definition 3.1; it should be Definition 2.1; affects nothing.
- **Misprint** in KP at Def. 3.2: the source says the congruence holds for all pairs of finite vertices; it should be for distinct ones, since `v = w` of level one gives `0 ≡ 1`; affects a stated result.
- **Misprint** in KP at Def. 3.3, second requirement: the source says the labels into the two infinite vertices vanish if `n ≥ 2`; it should be for every `n`; affects a stated result.
- **Misprint** in KP at Def. 3.3, third requirement: the source says the congruence uses the label from `v₂(2)` to the vertex `v` being requested; it should be the requested value `λ_{v₂(2)}(2)`; affects nothing.
- **Misprint** in KP at §3, paragraph after (3.1): the source says the index pairs exclude `v = v₂(1)` if `f(w) = 1`; it should be if `f(w) ≥ 2`; affects nothing.
- **Gap** in KP at Prop. 4.11, proof: the source says permuting coordinates along a graph isomorphism is a homomorphism of the model groups; it should also treat pairs whose order the isomorphism reverses; affects the proof.
- **Error** in KP at Prop. 5.9, proof: the source says the proof is identical to that of Prop. 4.14; it should use `4 · (χ ∪ π₀) = 0`, since `2 · (π_{v₂(1)} ∪ π_w) ≠ 0` when `f(w) ≥ 3`; affects the proof.

## For the human reviewers

- The README states repaired forms of published statements (order-free labels in place of KP's order-dependent ones; README 5.3, 5.6, 5.7, 5.10) and says three printed proofs are incomplete. I confirmed each against arXiv v1; no published correction is cited.
- Not tested against the journal text: KP was read as arXiv:2301.10342v1 only; the published Math. Z. version was not opened.
- The whole roadmap rests on one 2024 article; no later refereed work using its §§2–5 is cited in the README, and I searched for none.
