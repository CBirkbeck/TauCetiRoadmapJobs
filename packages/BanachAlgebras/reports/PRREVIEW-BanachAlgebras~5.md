# Review of BanachAlgebras (pull request #7261 at dee4234)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `f08197e`. The change is one supplier addition, §2.3, placed at the end of Layer 2. I checked its mathematics by hand and in Lean against the pins. Both claims hold as stated: nearby idempotents are similar through Tau Ceti's intertwiner, and the two ends of a path of idempotents are similar. Blackadar's Propositions 4.3.2–4.3.3 state the same results, and nothing in Mathlib, Tau Ceti or another roadmap already owns them. There is no finding. On the added text there is one small correction (the example subalgebra in §2.3 is imprecise) and one format note (the layer's lists were not extended). The rest of the remarks are on untouched text and are for a separate pull request: four small corrections and one format note, carried over from the earlier review of this folder or from the automatic checks. Nothing is left for a human to decide.

## C01 — The example of a subalgebra in §2.3 names neither the ambient algebra nor the continuity that makes it a subalgebra

As written, a reader of this general section cannot tell in which A "the matrix functions on a closed disc with square-integrable derivative" form a unital subalgebra. Read literally, as all such functions, they are not one. On the disc, f = (log 1/|z|)^(1/3) near 0 has ∫|∇f|² finite (the integrand is s^(−4/3) after s = log 1/r), while f² does not (s^(−2/3)). Continuity is what makes products stay in the class: a continuous function is bounded on the closed disc, so (fg)′ = f′g + fg′ is square-integrable. The consumer's class 𝒟 is also holomorphic in the open disc. The smallest repair, in the second paragraph of §2.3 (line 690–691), is "such as, in A = C(𝔻̄, M_m(ℂ)) with the supremum norm, the continuous matrix functions holomorphic in 𝔻 with square-integrable derivative".

## C02 — Untouched text: README §3.1, line 757–759, lists the Šilov idempotent theorem as reused, but nothing supplies it

The sentence "reuse … the Šilov idempotent theorem: clopen subsets of the character space correspond bijectively to idempotents" points an implementer at a result that neither pinned library has. The only clopen subset of a character space in Tau Ceti is `Unitization.isClopen_singleton_augmentation`. Tau Ceti's "Šilov" theorems are the automatic-continuity ones (`NonUnitalAlgHom.continuous_of_jacobson_eq_bot`), and no section of this or another roadmap states the idempotent theorem. The earlier review raised this as its R02, and it is not repaired. Either drop the clause, or state the theorem as a target of §3.1 with the several-variable holomorphic calculus its proof needs.

## C03 — Untouched text: `Suggested.lean` keeps worked examples and a definition chosen from an admitted theorem

The `ClosestScalar` and `SwappedStar` sections (lines 74–144), `locallyCompact_realPower_iff` (line 357) and `exists_cantor_binary_group_homeomorph` (line 362) compute the README's Checks or specialise a neighbouring statement; they are not headline theorems. The README presents them as illustrations (lines 212, 341, 1494). `nearestScalar` (line 89) is `Classical.choose` of the admitted `existsUnique_nearestScalar`, so a definition rests on `sorry`, and `attemptedNorm` rests on it in turn. The earlier review raised this as its R03, and it is not repaired. Would you mark these declarations in their docstrings as sanity checks of the README's examples? Separately, take the centre in `nearestScalar` as an argument characterised by its minimising property, so that no definition depends on an admitted theorem.

## C04 — Untouched text: "Rieffel, p.38" supports less than §4.2 and §7.4 claim

Rieffel's p. 38 poses exercises: extending a nondegenerate *-representation of a *-ideal that has an approximate identity of norm one (problem B), and the multiplier algebra for a norm-one approximate identity, where `M(L¹(G)) = M(G)` "can be shown" (problem C.2). §4.2 (*Needs:* line 1113) extends bounded Banach-space representations with an approximate identity bounded by any C > 0. §7.4 (line 1624) proves Wendel's theorem, which p. 38 only mentions. The earlier review raised this as its R05, and it is not repaired. In §4.2, say that the source poses the contractive *-case. In §7.4, add Wendel's own paper (Pacific J. Math. 2 (1952), 251–261) next to Runde's Appendix A.

## C05 — Untouched text: `Suggested.lean` lines 153 and 162 use the deprecated `continuous_subtype_val`

Elaboration at the pins gives two deprecation warnings besides the `sorry` warnings, and the file will stop compiling when the alias is removed. Replace both occurrences with `continuous_subtypeVal`.

## N01 — The Layer 2 lists do not record §2.3

The Layer 2 Dependencies line (line 707) and `### From Tau Ceti` (line 2069) do not name §2.3's Tau Ceti inputs (`TauCeti.intertwiner`, `IsIdempotentElem.intertwiner_mul`). `## Downstream consumers` (line 1996) does not name EntireCurvesAndGeneralTypePartII, which cites §2.3. One sentence in each list would keep the record complete.

## N02 — Untouched text: the scope paragraph appears twice

Lines 2011–2021 under `## Scope and ownership` and lines 2127–2137 under `## Exact supplier contracts` are the same paragraph word for word. Delete the second copy. This was the earlier review's R04.

## Verified sound

**Earlier review of this folder** (its five findings, at another pull request's head; checked against this head):

| Earlier finding | At dee4234 |
|---|---|
| R01 build advisory about the module system | No longer arises: `lake env lean` on `Suggested.lean` exits 0 with no advisory. |
| R02 Šilov idempotent theorem with no supplier | Not repaired (README line 758 unchanged); untouched text, C02. |
| R03 worked examples and sorry-dependent data in `Suggested.lean` | Not repaired (lines 74–144, 357, 362); untouched text, C03. |
| R04 scope paragraph twice | Not repaired (lines 2011 and 2127); untouched text, N02. |
| R05 Rieffel p.38 states less | Not repaired (lines 1113, 1624); untouched text, C04. |

Scope check of the addition: §2.3 is Blackadar's Propositions 4.3.2 (nearby idempotents) and 4.3.3 (homotopic idempotents), printed p. 21. Blackadar's z = ef + (1−e)(1−f) is `TauCeti.intertwiner f e`, and his hypothesis ‖e−f‖‖2e−1‖ < 1 implies §2.3's ‖(p−q)(2p−1)‖ < 1. The added section is general (any unital complex Banach algebra), carries no record line and no gap, and is numbered and placed by the rule. The old "2.3" mentions all follow a source key (Dales §§2.1–2.3, Runde Theorem 2.3.x).

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.3 identity u = 1 − (p−q)(2p−1) | general idempotent p, any q | u = 1−p−q+2qp; RHS = 1−(2p²−p−2qp+q) = 1−p−q+2qp using only p² = p; Lean probe proves it from `hp` alone | pass (q² = q unused) |
| up = qu | general | up = qp; qu = qp (`IsIdempotentElem.intertwiner_mul`, `Algebra/Ring/Idempotent/Pair.lean`) | pass |
| u invertible if ‖(p−q)(2p−1)‖ < 1, q = upu⁻¹ | Lean probe, `[NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]` | `Units.oneSub` needs only `HasSummableGeomSeries`; probe proves ∃ unit equal to `intertwiner p q` with u·p·u⁻¹ = q, no `NormOneClass` | pass |
| degenerate cases | A = 0; p = q; p = 0, q = 1; ℂ with ‖z‖ = 2\|z\| | A = 0: u = 1 = 0, a unit; p = q: u = 1 (`intertwiner_self`); 0, 1: product = 1, norm ‖1‖ ≥ 1 (2 when renormed), so the hypothesis fails, consistent with 0 ≁ 1 | pass |
| partition for a path | M = max‖2p_t − 1‖ | M finite by compactness; M = 0 forces ½ idempotent, so A = 0; else uniform continuity with ‖p_s − p_t‖ < 1/M gives each product norm < 1 | pass |
| telescoping order p_1u = up_0, u = u_(l−1)⋯u_0 | three rank-one idempotents E0, E1, E2 in M₂(ℚ) | u_i p_i = p_(i+1) u_i chains to p_l u = u p_0; Blackadar's convention z⁻¹ez: u₁u₂ gives E2 (true), u₂u₁ does not (false) | §2.3 order right |
| u in the generated subalgebra; inverse in an inverse-closed one | `Algebra.adjoin ℂ (p '' Icc 0 1)` | each u_i = p_(i+1)p_i + (1−p_(i+1))(1−p_i) is a polynomial in the p_t; u⁻¹ ∈ B by inverse-closedness; for 𝒟: (U⁻¹)′ = −U⁻¹U′U⁻¹ ∈ L² | pass |
| path statement in Lean | scratch statement | `∃ u : Aˣ, ↑u ∈ Algebra.adjoin ℂ (p '' Set.Icc 0 1) ∧ p 1 * u = u * p 0` elaborates under `ContinuousOn` and pointwise `IsIdempotentElem` | statable |
| example subalgebra (C01) | f = (log 1/\|z\|)^(1/3) | ∫\|∇f\|² ∝ ∫s^(−4/3)ds < ∞; for f²: ∫s^(−2/3)ds = ∞; with continuity, (fg)′ = f′g + fg′ ∈ L² | imprecise |
| Check 1 | p = diag(1,0), q = [[1,z],[0,0]] | (p−q)(2p−1) = [[0,z],[0,0]], operator norm \|z\|; u = [[1,−z],[0,1]], det 1; qu = up = diag(1,0); Lean probe closes all four | pass |
| Check 2 | p = diag(1,0), q = 1 | (p−1)(2p−1) = diag(0,1), norm 1; u = p, det 0; traces 1 ≠ 2; Lean probe | pass, sharp |
| Check 3 | constant path; trace | intertwiner p p = 1; trace of an idempotent is its rank, so it is a continuous integer and constant | pass |
| consumer use (EntireCurvesAndGeneralTypePartII (36)(ii)) | P ∈ 𝒟(M_m), path of dilations | U from §2.3 lies in the subalgebra generated by the P_t ⊆ 𝒟(M_m); W = U⁻¹ ∈ 𝒟 by 7.1's inverse-closedness | §2.3 suffices |
| Šilov clause (C02) | library search at the pins | no idempotent ↔ clopen statement for character spaces; Tau Ceti Šilov = automatic continuity | no supplier |
| Rieffel p.38 (C04) | text of problems B and C.2 | source: *-ideal, *-representation, norm-one approximate identity; README 4.2: bounded action, bound C > 0 | overclaim of the locator |
| headline theorems (unchanged) | elaboration | 30 `sorry` warnings and 2 deprecation warnings, exit 0; no declaration added, removed or restated | unchanged |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | Tau Ceti `TauCeti.intertwiner` | `TauCeti/Algebra/Ring/Idempotent/Pair.lean` | yes: q·p + (1−q)(1−p) in any ring | |
| §2.3 | Tau Ceti `IsIdempotentElem.intertwiner_mul` | same file | yes: `intertwiner p q * p = q * intertwiner p q` for idempotents | |
| §2.3 | Mathlib `Units.oneSub` | `Mathlib/Analysis/SpecificLimits/Normed.lean` | yes: unit 1 − t for ‖t‖ < 1 | no `NormOneClass` |
| §2.3 | Mathlib `Algebra.adjoin`, uniform continuity | `CompactSpace.uniformContinuous_of_continuous` (`Topology/UniformSpace/HeineCantor.lean`) | yes | |
| EntireCurvesAndGeneralTypePartII (36), Needs line 96 | BanachAlgebras §2.3 | this head, line 671 | yes | consumer citation |

Downstream use: (36)(ii) of EntireCurvesAndGeneralTypePartII, 4 clauses: invertible conjugator of P(0) and P → §2.3 path statement; membership in 𝒟 → §2.3's subalgebra clause with 7.1 (products, dilations); inverse in 𝒟 → 7.1 inverse-closedness with §2.3's inverse-closed clause; telescoping → §2.3 route.

Overlap check: read VonNeumannAlgebras, OperatorAlgebraDynamics, BanachSpaceTheory, OperatorTheory/UnboundedOperators and CStarAlgebras (on main), plus StableHomotopyKTheory §4.29 and OperatorKTheory §1.1. Nothing is shared with §2.3. CStarAlgebras §9.2 owns the unitary conjugacy of nearby C*-projections. StableHomotopyKTheory §4.29 uses the idempotent lemma inside the proof route of `continuousFunctions_projective_free` without stating it. Tau Ceti has only the C*-projection theorem (`IsStarProjection.exists_mem_unitary_mul_mul_star_eq_of_norm_sub_lt_one`) and the local operator-family results (`TauCeti.isOpen_setOf_isUnit_intertwiner`). A search of all open heads and main for similar, homotopic or conjugate idempotents finds no other owner. The owner of the Banach-algebra statement is BanachAlgebras §2.3.

- Source locators checked against the text: Blackadar Propositions 4.3.2–4.3.3 (printed p. 21, author's copy); Rieffel p. 38 problems B and C.2; Schlichting Lemma 10.1 (manuscript p. 90), which proves homotopy invariance by a bundle argument and is not a source of §2.3.
- Library declarations opened at the pins: `TauCeti/Algebra/Ring/Idempotent/Pair.lean`, `TauCeti/Algebra/Star/Projection/Pair.lean`, `TauCeti/Analysis/CStarAlgebra/Projection/Perturbation.lean`, `TauCeti/Analysis/Normed/Operator/IdempotentRange.lean`, `TauCeti/Analysis/CStarAlgebra/Idempotent.lean`, `TauCeti/Analysis/Complex/Germ/Idempotent.lean`, `TauCeti/Analysis/Normed/Algebra/AutomaticContinuity/Commutative.lean`, `TauCeti/Analysis/Normed/Algebra/Character/Unitization.lean`, `Mathlib/Analysis/SpecificLimits/Normed.lean` (`Units.oneSub`).
- Cross-roadmap citations resolved: StableHomotopyKTheory §4.29, OperatorKTheory §1.1, CStarAlgebras §9.2 (main); EntireCurvesAndGeneralTypePartII (36), 7.1 and its supplier contract (this head).
- Dependency check: `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Rerun of the automatic checks: every counter 0 apart from the choice in `nearestScalar` (C03) and the set-aside item below.
- Elaboration of `Suggested.lean`: exit 0, 30 `declaration uses sorry` warnings, 2 deprecation warnings (C05). The scratch probe for §2.3 (the identity, the nearby result, Checks 1–2 proved; the path statement with `sorry`) elaborates.
- Wording: §2.3 has no run of five words in common with Blackadar §4.3, StableHomotopyKTheory §4.29 or the docstrings of `Pair.lean`, and contains no hidden characters, links or HTML.

Source independence: changed passages only; §2.3 (two paragraphs, three Checks) compared with 3 texts (Blackadar §4.3, StableHomotopyKTheory §4.29, the Tau Ceti docstrings of `Algebra/Ring/Idempotent/Pair.lean`): no shared run of five words; §2.3 carries no source locator, so there is no largest share; arrangement not compared (no layer added, removed or reordered).

Research link: §2.3 is the similarity of nearby and of homotopic idempotents on which the K-theory of Banach algebras rests (Blackadar 1998, §4.3, read); its consumer EntireCurvesAndGeneralTypePartII uses it to conjugate idempotent matrix functions on the closed disc. The roadmap's headlines are Johnson's amenability theorem and Lomonosov's invariant-subspace theorem (Lomonosov 1973), per the README's summary and references.

Scope: mainstream mathematics — the change adds §2.3, which Blackadar, *K-Theory for Operator Algebras*, 2nd ed. (MSRI Publications 5, Cambridge University Press, 1998), Propositions 4.3.2–4.3.3, p. 21, states; venue read in the book's own preface (author's copy); no source is the pull request author's; the rest of the roadmap is unchanged.

## Not verifiable

- Kato, *Perturbation Theory for Linear Operators*, Chapter I §4.6, which Tau Ceti cites for the intertwiner: behind Springer's paywall, and the sources service reported a network error for the arXiv search. It is not needed, since §2.3 cites no source and Blackadar §4.3 covers it.

Automatic checks set aside as false positives: a rerun of the checks reported the three files of the EntireCurvesAndGeneralTypePartII folder as changes outside this roadmap's folder, but that folder is a roadmap the same pull request adds.

## Source issues

- **Misprint** in Blackadar, *K-Theory for Operator Algebras* (2nd ed.), at the proof of Proposition 4.3.3, printed p. 21: the source says the conjugating elements are u_t·u_(t1), …, u_t·u_(t(n−1))⋯u_(t1), latest factor leftmost; it should be u_(t1)⋯u_(t(n−1))·u_t, since z⁻¹ez = e_t needs the earliest factor leftmost; affects the proof.

## For the human reviewers

- none
