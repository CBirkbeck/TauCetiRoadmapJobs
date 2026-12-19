# Review of GaloisCharacterizationOfPadicallyClosedFields (pull request #7245 at 0e9618f)
**Verdict:** needs changes

**Summary.** Changes are needed: eight findings, all P2. Four are false sentences (the Frobenius action on the Sylow pro-`q` subgroups of `G_{ℚ_p}` in 3.1, the topology criterion of 0.4 for trivial valuations, a Check of 2.2 that fails for `p = 2`, `q ≡ 3 mod 4`, and a sign slip in the route of 0.1). Two are supplier citations that do not state what is used (the isomorphism `G_K ≅ G_K̂` of Layer 5, the tame complement of 3.1). Two are duplications (0.3 restates theorems the pinned Tau Ceti proves; the Neukirch corollary of 6.3 is also stated by an open roadmap). There are five small corrections and three format notes, none blocking. The two Koenigsmann papers and four further journal sources could not be read, so Layers 1 and 2.3–2.5 were checked by computation only; nothing is left for a human beyond the questions at the end.

## R01 (P2) — In 3.1 the generator of the right factor of `ℤ_q ⋊ ℤ_q` does not act by `σ ↦ σ^p` unless `q = 2` or `p ≡ 1 mod q`

An implementer who builds the Sylow pro-`q` subgroup of `G_{ℚ_p}` with the stated action gets no group at all in general: a continuous homomorphism `ℤ_q → ℤ_q^×` lands in the pro-`q` part `1 + qℤ_q` (for odd `q`), and `p` need not lie there. For `p = 2`, `q = 3`: `2 ≡ −1 mod 3`, so multiplication by `2` has even order on `ℤ/3` and is not the image of a generator of `ℤ_3`. What acts is the image of `p` under the projection `ℤ_q^× = μ_{q−1} × (1 + qℤ_q) → 1 + qℤ_q`; for `p = 2`, `q = 3` this is `−2`. The reason is that the residue field of the fixed field of a Sylow pro-`q` subgroup is `⋃_{q ∤ n} 𝔽_{p^n}`, whose absolute Galois group is the `ℤ_q`-component of `ℤ̂`, and its generator is not the Frobenius `x ↦ x^p`. The source has the same slip (Rem. 2.30; see Source issues).

In 3.1 (line 446) replace "with the Frobenius acting on the inertia factor by `σ ↦ σ^p`" by "a topological generator of the right factor acting on the inertia factor by multiplication by the component of `p` in `1 + qℤ_q` (by `p` itself when `q = 2`), a unit of infinite order". In the Check (line 454) replace "`p` is not `1` in `ℤ_q^×`" by "that unit is not `1`, since `p` is not a root of unity". The use in Step 1.3 of 6.2 (line 726) needs only that the action is the cyclotomic one, and stands.

## R02 (P2) — Layer 5 takes `G_K ≅ G_K̂` from LocalFieldsRamificationPartII §§4.1–4.2, which do not state it

The Transfer Lemma's route (line 673) needs: for `K` henselian of height one, `G_K ≅ G_K̂`. LocalFieldsRamificationPartII §4.1 states that `K̂` is henselian and contains `Kʰ`, Krasner's lemma over a henselian base, and continuity of roots; §4.2 ("Decompletion") descends a separable algebraic extension of `Kʰ` to a henselian extension of `K`, and for henselian `K` its own Check says the statement holds trivially with `E = L`. Neither compares `K` with its completion, so the step that carries the whole lemma has no owner.

State it in this roadmap as a target of Layer 5 (or of 3.2, beside Krasner's lemma): "for `(K, v)` henselian of height one, `E ↦ E·K̂` is a bijection between finite Galois extensions of `K` and of `K̂` and induces `G_K ≅ G_K̂`" (Gitin–Koenigsmann–Stock Prop. 2.34), with the route through LocalFieldsRamificationPartII §4.1 (density, Krasner's lemma, continuity of roots), and cite that target in the Transfer Lemma. It is special to neither supplier's layer as they stand, so stating it here is the smaller change.

## R03 (P2) — 0.3 builds two statements that the pinned Tau Ceti already proves

"A topologically finitely generated profinite group is small" is `TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq` (`TauCeti/Topology/Algebra/Group/OpenSubgroup/TopologicallyFinitelyGenerated.lean`), for any topological group and every index `n`; Completed/ProfiniteProPGroups Layer 3 is its roadmap item. Topological finite generation of `G_F` for finite `F/ℚ_p` is `TauCeti.isTopologicallyFinitelyGenerated_fieldAbsoluteGaloisGroup` (`TauCeti/NumberTheory/LocalField/Generation/AbsoluteGaloisGroup.lean`). A new roadmap cites what the library has. On a copy of the file, `isSmall_absoluteGaloisGroup_padic` closes with the single term `fun n => Set.finite_coe_iff.mp ((TauCeti.isTopologicallyFinitelyGenerated_fieldAbsoluteGaloisGroup p ℚ_[p]).finite_openSubgroup_index_eq n)`, so as a target it asks an implementer for nothing.

In 0.3 turn the first and third bullets into citations of these two declarations (and list them under "From Tau Ceti"); keep the definition of small, the bullet on open subgroups and quotients, and Lem. 3.19. In `Suggested.lean`, mark `isSmall_absoluteGaloisGroup_padic` as a sanity check of `IsSmall` against the library, or drop it.

## R04 (P2) — The criterion of 0.4, "two valuations induce the same topology exactly when they are dependent", fails for trivial valuations

With the README's own definition (Conventions: dependent means a common nontrivial coarsening), take `v = w` the trivial valuation: both induce the discrete topology, and their only common coarsening is trivial, so they are independent. The statement at line 153 is therefore false as written; the source's Fact 2.41 has the same gap. Write "two nontrivial valuations". The uses in 1.3 and 3.2 are of nontrivial valuations and are unaffected.

## R05 (P2) — The second Check of 2.2 is false for `p = 2` and `q ≡ 3 mod 4`

The Check (line 355) takes `K = ℚ_q`, `q ≠ p`, `ζ_p ∈ K`, `S = K^{×p}`, and says every `x ∉ S` is `p`-rigid and Thm. 2.69 returns the `q`-adic valuation. For `p = 2` the condition `ζ_2 ∈ K` always holds, and for `q = 3`: `x = −1 ∉ ℚ_3^{×2}`, and `1 + x·4 = −3` has odd valuation, so it is not in `S ∪ xS`; `−1` is not `2`-rigid. Then `−1 ∈ T_S`, `(K^× : T_S) ≤ 2 = p`, and Thm. 2.69 does not apply; nor is `−1 ∈ S`, the section's standing hypothesis. For odd `p` the Check holds (I verified: a unit non-`p`-th power `u` has `a^p + u b^p` a unit of arbitrary class, never `0` mod `q` since `−u` is not a `p`-th power), and for `p = 2`, `q ≡ 1 mod 4` as well. Add "`p` odd, or `p = 2` and `q ≡ 1 mod 4`".

## R06 (P2) — The Neukirch corollary of 6.3 is also a target of the open roadmap DecompositionGroupsOfNumberFields

6.3 (line 768) states, and the scope paragraph owns ("the Main Theorem with its corollaries"), that a subfield `K` of `ℚᵃˡᵍ` has `G_K ≅ G_{ℚ_p}` exactly when it is the decomposition field of a prime over `p`. DecompositionGroupsOfNumberFields §3.4 (open pull request #6684, "Fields whose Galois group is local") states the same equivalence from the same source, Neukirch 1969 Thm. 1, for `k ⊆ K ⊆ Ω`, with the index-one case spelled out and the Check `K = ℚ̄ ∩ ℚ_p`. One statement would have two owners.

The smallest change: keep the derivation as a Check of the Main Theorem ("the Main Theorem recovers the index-one case of Neukirch 1969 Thm. 1"), and say in the scope section that Neukirch's theorem as a target is not owned here. No supplier edge to the open roadmap is then needed.

## R07 (P2) — 3.1 cites LocalFieldsRamificationPartII §3.2 for the tame complement, which is its §3.3

3.1 (line 439) and the Layer 3 Dependencies say "§3.2 gives the tame complement". §3.2 there is the existence of maximal extensions with prescribed ramification; the statement used, `Kᵘ ⊗_K K_rt ≅ Kᵗ` for `K_rt` maximal tame totally ramified, is the unit `3.3 Unramified and tame complements`. The supplier contract already says "§3.2 (with 3.3)". Cite LocalFieldsRamificationPartII §3.3 in 3.1 and in the Dependencies of Layer 3 (keeping §3.2 if the maximal extension is wanted too).

## R08 (P2) — In the route of 0.1 it is `√x`, not `x`, that changes sign

Line 91: "a quadratic extension `F(√x) ⊆ R` has two orderings, with `x` positive in one and negative in the other". In `F(√x)` the element `x` is a square, hence positive in every ordering. The two orderings induced from `R` by the identity and by the nontrivial automorphism differ on `√x` (Gitin–Koenigsmann–Stock, proof of Lem. 2.56). Write "with `√x` positive in one and negative in the other".

## C01 — The list of closed normal subgroups of `ℤ_q ⋊ ℤ_q` in 3.1 is not complete as a list of subsets

Line 447 gives `q^sℤ_q × 1` and "the subgroups `q^{s₁}ℤ_q ⋊ q^{s₂}ℤ_q`". With `u` the acting unit and `t ≠ 0`, `s ≥ 1` such that `1 − u^t ∈ q^sℤ_q`, the closed subgroup generated by `q^sℤ_q × 1` and `(1, t)` is normal and contains `(1, t)` although `1 ∉ q^sℤ_q`, so it is not a product set of that form. What Step 1.1 uses is true and shorter: every closed normal subgroup not contained in `ℤ_q × 1` is non-abelian (it meets `ℤ_q × 1` nontrivially, because the centraliser of `ℤ_q × 1` is itself). State that.

## C02 — Additive Hilbert 90 is not Mathlib's at the pin

0.2 (lines 104–108) says Hilbert 90 "in its multiplicative and additive forms" is Mathlib's. Mathlib's `RepresentationTheory/Homological/GroupCohomology/Hilbert90.lean` lists the additive form under TODO. The form the route of Lem. 3.25 uses (trace zero exactly when `x = g y − y`, cyclic `L/K`) is Tau Ceti's `TauCeti.exists_apply_sub_eq_iff_trace_eq_zero` (`TauCeti/FieldTheory/Galois/Hilbert90.lean`). Name it in 0.2 and under "From Tau Ceti".

## C03 — Two slips in the References

The first author of the preprint is Leo Gitin, so "R. Gitin" should be "L. Gitin" (title page of arXiv:2602.08095v2). The EuDML record of Koenigsmann's "p-Henselian fields" gives *manuscripta math.* 87 (1995), 89–100, not 89–99.

## C04 — The converse in 2.3 is stated under "`p` odd" while its Lean form covers every `p`

`isStronglyPRigid_of_isPHenselian` has no hypothesis `p ≠ 2`; the README bullet (line 366) stands under the section's "`p` is odd". The statement is true for `p = 2`: if `v(a) ∉ 2vK` then `v(x²) ≠ v(a y²)`, and `1 + 𝔪 ⊆ K²` by 1.1 (a). Say in the bullet that it holds for every prime `p`.

## C05 — The module docstring's reason for leaving 3.2 out of the Lean file does not hold

It says 1.3 and 3.2 "need the coarsening order on valuation subrings of LocalFieldsRamificationPartII §5.1". Mathlib's `ValuationSubring K` carries the inclusion order with a top element at the pin; F. K. Schmidt's theorem elaborates as written with it (hypotheses `HenselianLocalRing V`, `HenselianLocalRing W`, `V ≠ ⊤`, `W ≠ ⊤`, `∀ U, V ≤ U → W ≤ U → U = ⊤`, conclusion `IsSepClosed K`). Either give the true reason these are not stated (they are not headlines) or state F. K. Schmidt's theorem.

## N01 — A Mathlib pull-request number stands in the text

Lines 107 and 883–884 name "Mathlib PR #41911 (open)". A reader a year on cannot use it; "the Artin–Schreier analogue of `isCyclic_tfae`, which Mathlib lacks at the pin and which is built here as `isCyclic_charP_tfae`" says the same.

## N02 — `AxKochenErshov 6.1` is written without a section sign in four places

Lines 11, 699, 705 and 781 (the last a Dependencies line), while every other supplier section has `§`. This roadmap has a section 6.1 of its own; write `AxKochenErshov §6.1`.

## N03 — K3BlochGroups §5.8 is cited in a Check of 0.1 and listed nowhere

Line 98 uses it for the completeness of real closed fields. Mark it as used by the Check only, or add it to the Layer 0 Dependencies and the supplier contracts.

## Verified sound

Supplier citations of the roadmap's sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | EtaleDualityAndPerverseSheavesPartII §5.9 | yes | yes | field fact (ii): Artin–Schreier and elements of prime order |
| 0.1 Check | K3BlochGroups §5.8 | yes | yes | completeness of real closed fields; N03 |
| 0.3, 4.1 | Completed/LocalGaloisGroups Layer 7 | yes | yes | topological finite generation; see R03 |
| Conventions, 1.1, 3.1, 4.4 | LocalFieldsRamificationPartII §5.1 | yes | yes | composites and coarsenings |
| 1.1 | LocalFieldsRamificationPartII §1.3 | yes | yes | henselization |
| 2.4 | SaturationAndQuantifierElimination §0.3 | yes | yes | `κ`-saturated elementary extension |
| 3.1 | LocalFieldsRamificationPartII §2.2 | yes | yes | `D ⊇ I ⊇ W`, `D/I ≅ G_κ`, character group |
| 3.1 | LocalFieldsRamificationPartII §3.2 | yes | no | tame complement is §3.3; R07 |
| 3.2 | LocalFieldsRamificationPartII §4.1 | yes | yes | Krasner, continuity of roots |
| 3.2, 4.4 | DefectOfValuedFields §1.5 | yes | yes | henselianity of composites |
| 4.4 | AxKochenErshov §5.6 | yes | yes | coarsening by the convex hull of `|p|` |
| 4.4, 6 | SaturationAndQuantifierElimination §3.3 | yes | yes | `IsPresburgerGroup` |
| 5 | PerfectoidSpaces §P1.11 | yes | yes | three-condition criterion |
| 5 | PerfectoidSpaces §P3.8 | yes | yes | `Perfectoid.fontaineWintenberger_nonempty` is in its Lean file |
| 5 | LocalFieldsRamificationPartII §4.1, §4.2 | yes | no | `G_K ≅ G_K̂` not stated; R02 |
| 6.1 | AxKochenErshov 6.1 | yes | yes | axioms and ring-definability of `ℤ_p`; N02 |
| 6.1, 6.2, 6.3 | PadicallyClosedFields §1.1, §3.3 | yes | yes | characterization; `L₀`, completions |
| 6.1 | PadicallyClosedFields Layer 7 | yes | yes | `exists_absoluteGaloisGroup_equiv` |

Adversarial table (GKS = arXiv:2602.08095v2):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 0.1 torsion (Thm. 1.1, Lem. 2.56) | `ℝ`; `F(√x) ⊆ R` | `G_ℝ = C₂` normal; `x = (√x)²` positive in both orderings | statement sound, route slip | R08 |
| 0.3 small (after Cor. 3.17, Lem. 3.19) | `ℤ̂`; free on `ℵ₀`; `n = 0` | 1 subgroup per index; `ℵ₀` maps to `C₂`; no open subgroup of index 0 in a compact group | sound; in Tau Ceti | R03 |
| 0.4 topology criterion | `v = w` trivial; `p`-adic vs `q`-adic on `ℚ` | same discrete topology, independent; different topologies, independent | fails for trivial | R04 |
| 1.1 criteria (Lem. 2.37, Cor. 2.39) | trivial `V`; `ℚ, ℤ_(2)`; `ℚ_p(ζ_p)` | `1 + 0 = 1^p`; `−7 ≡ 1 mod 8` splits; `[ℚ_p(ζ_{p²}) : ℚ_p] = p(p−1)` | sound | none |
| 1.2 elementarity | `ℝ`, `p = 2`; dense `K ⊂ ℝ` with `K^{×2}` open | no 2-henselian valuation, V-topology; `x = r²(x/r²)` square, so euclidean | sound (source unread) | none |
| 1.3 canonical `p`-henselian | `ℚ_p(ζ_p)`; `ℂ((t))` | `𝓗₂ = ∅`, least of `𝓗₁` is `p`-adic; `𝓗₂ = {t-adic}` | sound (source unread) | none |
| 2.2 Thm. 2.69 and Check | `ℚ_3`, `p = 2`; `ℚ_q`, `p` odd; `ℚ_5`, `p = 2` | `1 − 4 = −3 ∉ ±ℚ_3^{×2}`; all rigid, index `p²`; all rigid, index 4 | theorem sound, Check false | R05 |
| 2.3 strongly `p`-rigid | `v(a) ∉ pvK`, `p = 2` and odd; char `p` | `x^p + aⁱy^p = x^p(1 + m)` or `aⁱy^p(1 + m)`; `1, a, …` independent over `K^p` | sound for all `p` | C04 |
| 2.4 Koenigsmann | `a = 0`; `K = ℂ`; `K` finite | excluded by `a ∉ K^p`; no `a`; Check via `x^p + 2y^p = 4z^p` | consistent (source unread) | none |
| 3.1 absolute ramification | `vK` free of rank `κ`; `p = 2, q = 3`; `p ≡ 1 mod q` | dual of `vK ⊗ ℚ_q/ℤ_q` is `ℤ_q^κ`; action `−2`, not `2`; action `p` | action misstated | R01, C01 |
| 3.5 Thm. 3.29 and Lean | `ℝ`; `ℂ((t))`; `ℚ_q`; `ℝ((t))`; `s = 1` in Lean | `C₂`, `ℤ_p` excluded and no valuation; `ℤ_p ⋊ ℤ_p` both true; `ℤ₂ ⋊ C₂` excluded; `s = 1` gives procyclic | README = Lean | none |
| 4.3 Pop's lemma | `ℚ_p`; `ℂ_p`; `ℚ_p((t))` | discrete, `𝔽_p`; trivial classes, `ℚ`, perfect; least value `v(p)`, `𝔽_p` | sound; Lean "least above 1" suffices: `(1+𝔪)^p ⊆ 1+𝔪²` | none |
| 4.4 standard decomposition, `ℤ`-groups | `ℚ_p((t))`; `ℚ × ℤ`; `ℤ × ℤ` | `t`-adic, `p`-adic, trivial; `[Γ : nΓ] = n`; `[Γ : 2Γ] = 4` | sound | none |
| 5 Transfer Lemma | `ℚ_p`; `ℚ_p(p^{1/p^∞})`; Step 2.1 use on `(Kv₀, v̄_p)` | not `p`-divisible; not small; height one, hull of `v(p)` | sound; one input unowned | R02 |
| 6.1 easy direction | `p = 2` formula; `d = 1` | `y³ = 1 + 2x³`; `[F : ℚ_p] = 1` | sound | none |
| 6.2 hard direction | Step 3.3 with `v_K(p) = 1, 2`; order of `p` mod `(p−1)²` | `(p−1)² + 2` vs `2(p−1)² + 2`; `p^k ≡ 1 + k(p−1)`, order `p−1` | sound | none |
| 6.3 corollaries | `ℚ`; `ℚ_p ∩ ℚᵃˡᵍ` | infinitely many quadratic extensions; `p`-rank 1, algebraic | sound; shared | R06 |
| `isSmall_absoluteGaloisGroup_padic` | one-term probe | closes from two Tau Ceti lemmas | padding | R03 |
| `nonRigidHull`, `IsPRigid` | `s + xt = 0`; infinite index | excluded by `≠ 0`; `index = 0` disjunct | README = Lean | none |
| `IsTamelyBranching` | `(vK : pvK) = p` encoding; `z = 0` | generator class with clause 2 gives index exactly `p`; forces `v(y) = 0`, excluded | README = Lean | none |

- Downstream use: Main Theorem (Summary; 6.2), 4 clauses: `G_K` → Mathlib `Field.absoluteGaloisGroup`; isomorphism of profinite groups → Mathlib `ContinuousMulEquiv`; `K ≡ ℚ_p` → Mathlib `ElementarilyEquivalent` in `Language.ring` with `compatibleRingOfRing`; `ℚ_p` → Mathlib `Padic`. Stated as `nonempty_absoluteGaloisGroup_equiv_padic_iff`; elaborates.
- Downstream use: Galois characterization of henselianity (3.5), 5 clauses: henselian → `HenselianLocalRing`; tamely branching → 3.4, `IsTamelyBranching`; Sylow pro-`p` → `TauCeti.IsProPSylow`; the three excluded shapes → intrinsic conditions in the Lean statement (checked above); closed normal abelian `N` → Mathlib `Subgroup`.
- Source locators checked against the text: 61 in GKS (all of 0.1, 0.3, 0.4, 3.1–3.5, 4.1–4.4, 5, 6.1–6.2 and Thm. 1.7), 2 venue records (EuDML).
- Library declarations opened at the pin: 9 (`isCyclic_tfae`, the Hilbert 90 file, `IsSemireal`, `Padic.mulValuation`, `TauCeti.IsProPSylow`, the two of R03, `TauCeti.exists_apply_sub_eq_iff_trace_eq_zero`, `ValuationSubring` order).
- Cross-roadmap citations resolved: 18 rows above, 2 not stating what is used.
- Automatic checks: dependency check `depcheck: 48 roadmaps, 163 edges, 0 problem(s)`; the section check reports nothing for this README; `Suggested.lean` elaborates with `sorry` warnings only (15); two probe files elaborated.
- Signatures: the elaborated types of the 27 declarations, as the worker recorded them, were read against the README; the only section variables are `p` and `Fact p.Prime`, and no statement lost a hypothesis.

Overlap check: read PadicallyClosedFields, AxKochenErshov, DefectOfValuedFields, DecompositionGroupsOfNumberFields; Neukirch's index-one theorem is shared with DecompositionGroupsOfNumberFields §3.4 (R06); its F. K. Schmidt theorem (primes in solvably closed extensions) is a different statement from 3.2's; nothing else shared.

Source independence: 11 passages compared with 1 source (GKS), none shared; largest share GKS, about 95 of 126 locators; contents compared with GKS §§1–5: independent (Layer 3 draws on its §§2.2, 2.3 and 3.4, Layer 4 on §§2.3.2, 3.1–3.3; Layers 1 and 2.3–2.5 are from Koenigsmann's papers, which could not be read).

Research link: The Main Theorem is Efrat 1995 and Koenigsmann 1995 (Pop's conjecture, 1988); the route is Gitin–Koenigsmann–Stock 2026, which ties it to Jahnke–Kartas on perfectoid fields. Rests on GKS §1 and the README.

Scope: mainstream mathematics — Koenigsmann, J. reine angew. Math. 465 (1995) and manuscripta math. 87 (1995), both verified on EuDML records; Efrat, Israel J. Math. 91 (1995), from the GKS bibliography only; GKS itself is an arXiv preprint restating these.

## Not verifiable

- Koenigsmann 1995 (Crelle 465): only the EuDML record page could be fetched; the Setting, Definition, Prop. 1.1, Lem. 1.2, Lem. 2.1, Main theorem, Cor. 2.2, Prop. 3.1, Examples 1–3 were not read.
- Koenigsmann 1995b (manuscripta math. 87): record page only; Obs. 1.1, Props. 1.2–1.4, Thm. 1.5, Thm. 2.1, Cor. 2.2, Rem. 2.3, Prop. 3.1, Thm. 3.2 were not read.
- Efrat 1995, Jarden–Ritter 1979, Neukirch 1969, Arason–Elman–Jacob 1987, Ware 1981: publisher pages paywalled or not in a licence class; Thm. A, the Theorem of p. 2 and §2 Example (1), Theorem 1, Thms. 3.8–3.9, Lem. 4.3 and Thm. 4.4 were not read.

Automatic checks set aside as false positives: the report of TeX-only syntax at nine places, all of which are inside inline code spans that wrap across a line break and render as code.

## Source issues

- **Error** in GKS at Remark 2.30, p. 17: the source says the generator of the right factor of the Sylow `q`-subgroup `ℤ_q ⋊ ℤ_q` of `G_{ℚ_p}` acts by raising to the power `p`; it should be the component of `p` in `1 + qℤ_q` (false for `p = 2`, `q = 3`); affects nothing.
- **Gap** in GKS at Fact 2.41, p. 20: the source says two valuations induce the same topology if and only if they are dependent; it should assume both nontrivial (two trivial valuations are independent with equal topologies); affects nothing.
- **Gap** in GKS at Step 1.1 of §5, p. 75: the source lists the closed normal subgroups of `ℤ_q ⋊ ℤ_q` as products of subgroups of the factors; it should allow non-product extensions, all still non-abelian; affects nothing.

## For the human reviewers

- none
