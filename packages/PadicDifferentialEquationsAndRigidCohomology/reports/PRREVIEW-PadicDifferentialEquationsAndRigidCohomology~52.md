# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #10919 at 2be42dd)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 7 changed lines since `56b665d`. Changes are needed because the new projection argument requires nuclearity on all three terms, and RD.6.16 attributes the stronger definition to a source that uses the weaker one. I checked the counterexample, the Dwork application, the source texts, the suppliers and all three fingerprint entries. There is one small correction, no format note and no separate question for human reviewers.

## R01 (P2) — Stability of the subspace alone does not give the two traces in RD.6.5(c).

The proof at README line 11167 projects a lift, but “of such spaces with `θ` preserving `M′`” at line 11163 leaves open whether the restriction and quotient must themselves be nuclear. Take the completion `M` of `ℚ_p(t)` for the Gauss norm, its closed subspace `M′ = ℚ_p⟨t⟩` and multiplication by `t`. The quotient sequence is strict. These Banach spaces admit constant LF presentations with orthogonal bases (Serre, §1, Propositions 1–2, pp. 70–71). On the field `M`, every `h(t) ≠ 0` is invertible, so the middle operator is nuclear with trace zero.

On `M′`, multiplication by `t−1` misses 1 by evaluation at 1. In the quotient the classes of `(t−1)⁻ⁿ`, `n ≥ 1`, form an infinite independent family in the 1-primary space. Multiply any putative relation by the highest denominator and evaluate at 1 to kill its leading coefficient. Neither end has a nuclear trace. Specify a strict exact sequence **with nuclear operators on all three terms** in (c) and RD.6.16 step 3. In RD.6.16 the differentials intertwine nuclear operators. They commute with the primary projections and with the inverses on complementary blocks, so both constructions pass to kernels and images.

## R02 (P2) — RD.6.16 identifies two inequivalent definitions of nuclearity.

The assertion in step 3, README line 11443, that “Van der Put's nuclear operators” require decompositions “at every monic irreducible `h`” would let a reader apply the projection argument to operators for which it fails. Van der Put, *The cohomology of Monsky and Washnitzer*, §1, p. 34, condition (i), tests only minimal polynomials of nonzero eigenvalues. Multiplication by `t` in the new Check at line 11176 passes his test vacuously and fails RD.6.5 for `h = X−1`.

Replace that attribution with “We use the stronger definition in §RD.6.5, which also requires invertibility when the primary space vanishes. With this hypothesis the projection argument proves the identities in van der Put (1.5).”

## C01 — The RD.6.5 needs line omits the Banach Riesz decomposition.

The stage argument in the proof of RD.6.5 at README line 11167 needs invertibility even when the primary space vanishes. CompactOperators §§1.2 and 1.4 at line 11169 give coefficients and cyclicity. Add CompactOperators §3.2 to that line, as the supplier contract at line 14531 already does. Its index-zero assertion covers the injective case, and its splitting covers the other case.

## Verified sound

| Statement | Instances tried | Left-hand value | Right-hand value | Result and change |
| --- | --- | --- | --- | --- |
| RD.6.5, zero primary space | Zero operator θ on K², h=X−1 | h(0)=−1, primary dimension 0 | h(θ)=−I, inverse −I, trace of θ=0 | Nuclear, determinant 1 |
| RD.6.5(a,b), nonsplit h | ℚ₃, θ(x,y)=(−y,x), h=X²+1 | h(θ)=0, primary dimension 2, trace 0 | det(1−Tθ)=1+T², roots ±i, each simple | Both reciprocal roots counted |
| RD.6.5(c), projection proof | θ=J₂(1)⊕[2], h=X−1, quotient by first coordinate line | ker h(θ)²=K²⊕0, im h(θ)²=0⊕K | Primary dimensions 1→2→1, projection sends e₂+e₃ to e₂ upstairs and [e₂+e₃] to [e₂] downstairs | Exact on primary blocks for nuclear terms |
| RD.6.5(c), trace and determinant | Same sequence | Trace 4, determinant (1−T)²(1−2T) | 1+3=4, (1−T)·(1−T)(1−2T) | Both agree |
| RD.6.5(c), R01 | Gauss field completion, closed Tate algebra, h=X−1 | Middle primary dimension 0, trace 0, determinant 1 | Restriction misses 1, quotient primary dimension infinite, both traces undefined | Require nuclearity on all terms |
| RD.6.5(d) | θ=E₁₂, g=E₂₁ | θg=E₁₁, trace 1 | gθ=E₂₂, trace 1 | Cyclic |
| RD.6.5(e), RD.6.7 | Extract even coefficients, q=2, r>1 | x²ⁿ maps to xⁿ, both weighted norms r²ⁿ | Inclusion ratio r⁻ⁿ→0, diagonal 1,0,0,… | All stages give 1−T |
| RD.6.7, continuous composition | Extraction E and substitution S(x)=x² | ES(xⁿ)=xⁿ for every n | 1-primary dimension infinite, versus dimension 1 for E | ES is not nuclear |
| RD.6.5 new Check, RD.6.16 attribution | Multiplication by t, evaluation at 1 | Old test passes, trace 0, determinant 1 | Kernel and quotient give 0+1=1 and 1·(1−T)=1−T | New test fails since (t−1)f evaluates to 0≠1 |
| RD.6.16 step 3 | Affine line, q=3, canonical ψ | Function trace 3 minus form trace 0 gives 3 | H⁰=K with ψ=3, H¹=0, alternating trace 3 | Same cohomological conclusion |
| RD.6.17 | Rank zero, no rational points, dimension 1 | Terms have traces 0 and 0, difference 0 | Compact-support degree 2−i has signs +,−,+, total 0 | Parity preserved |
| RD.6.23 trace formula | One rational point, unit coefficient | Local trace 1 | Compact-support traces 1,0,…, factor (1−T)⁻¹ | Coefficient of T is 1 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| RD.6.5 | AdicSpacesPartIV §F1.3 | yes | yes | Fringe stages and final topology, lines 3102 and 3208 |
| RD.6.5 | CompactOperators §1.2 | yes | yes | Principal minors, line 420 |
| RD.6.5 | CompactOperators §1.4 | yes | yes | Cyclicity with a compact factor, line 472 |
| RD.6.5 | LocallyAnalyticDistributions §0.0 | yes | yes | Locally convex inductive limits, lines 62–68 |
| RD.6.5 | CompactOperators §3.2 | yes | yes | Contract only, lines 763–795 of supplier, see C01 |
| RD.6.16 | CompactOperators §1.2 | yes | yes | Banach coefficients, line 420 |
| RD.6.16 | CompactOperators §1.4 | yes | yes | Cyclic identity, line 472 |
| RD.6.16 | CompactOperators §§1.2–1.5 | yes | yes | Lines 420–497 include entirety, continuity and retracts. RD.6.5 handles LF spaces. |

- Previous findings: none. The supplied earlier review concerns #4629 at `84b73bd`, a different pull request. It had closed both minor remarks.
- Four insertions and three deletions retain all 8 layers and 546 RD headings. Only the README and its fingerprint record changed. The title and description match both sections. The seeded sample adds no other changed target. The metadata has `core = true`.
- Checked van der Put §1 pp. 34–35 including (1.5) and 3.4 pp. 39–40, Serre Propositions 1–2, 7, 9, 11–12, Crew I §§3.4–3.6 and Kedlaya-WeilII §§5.2–5.3 including Proposition 5.2.1 and Theorem 5.3.2.
- Four relevant pinned definitions are in Mathlib `LinearAlgebra/Trace.lean:75`, `LinearAlgebra/Matrix/Charpoly/Coeff.lean:293` and Tau Ceti `RingTheory/Dagger/WashnitzerAlgebra.lean:117`, `RingTheory/Dagger/WeakCompletion/Basic.lean:222`. Eight supplier rows resolved on main.
- Automatic checks passed, including the targeted build and the supplier-gap check. Direct elaboration gave 14 `sorry` warnings only. Compared 18 `#check` types with the README, no lost binders. None of 14 proofs closed with `rfl`, `infer_instance` or `simp`. The module docstring identifies the missing rigid cohomology carriers for the trace formula and Weil II.
- `depcheck: 160 roadmaps, 1141 edges, 0 problem(s)` and `sections: 0 finding(s) against 56b665dd031e (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints against `bedeb34` agree with the record. RD.6.5 strengthens the decomposition requirement. RD.6.16 and RD.6.16.3 explain the same alternating-trace argument on the same Dwork complexes, with no additional hypothesis on the complex.
- Filed text: none found.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, PadicHodgeTheory and CrystallineCohomology, including the listed open versions. RD.6.5 owns LF traces, CompactOperators owns Banach determinants and Riesz splitting, AdicSpacesPartIV owns fringe presentations and LocallyAnalyticDistributions owns locally convex limits. Part II uses the base Robba theory for bounded solutions, PadicHodgeTheory uses it for periods and CrystallineCohomology owns crystalline coefficients. No competing change to these two sections or dropped id.

Source independence: changed passages only. Four passages compared with two sources, van der Put and Serre. No copied prose or reused material found. Van der Put accounts for all three distinct numbered literary locators in the changed lines (§1, (1.5), 3.4). No layer changed order or scope. Monsky III was unavailable.

Research link: The README introduction to Layer RD.6 and Kedlaya (2005, arXiv v3), Theorem 5.3.2, p. 39, use alternating Dwork traces to pass from vanishing on differential forms to the rigid Lefschetz trace formula, which yields rationality of coefficient L-functions.

Scope: mainstream mathematics — number theory; headline targets in Kedlaya, Ann. of Math. 160 (2004) (journal page read) and Compositio Math. 142 (2006) (publisher's copy found); Duke 134 (2006) for finiteness as the README gives it, arXiv text held; no cited author is the pull request's author; rests on Mathlib and Tau Ceti power-series and derivation API.

## Filed text

Filed text: none found.

## Not verifiable

- Monsky, *Formal cohomology III*, pp. 315–343. The DOI led to JSTOR without a verified open text. No conclusion relies on its wording.

## Source issues

- **Error** in vanDerPut-MW at §1 (1.5), p. 35: the source says the eigenvalue-only definition on p. 34 suffices for trace and determinant identities under intertwining maps; it should be stated with the splitting also required for irreducibles with nonzero constant term and zero primary space; affects the proof.
- **Error** in Kedlaya-WeilII at Proposition 5.2.1, p. 38 (arXiv v3): the source says every Dwork operator factors through a compact Banach map, although coefficient extraction composed with Frobenius gives the infinite-dimensional identity; it should be a stagewise compactness assertion with algebraic nuclearity on the union; affects the proof.
- **Gap** in Kedlaya-WeilII at Theorem 5.3.2, p. 39 (arXiv v3): the source says vanishing on forms immediately gives vanishing of the alternating cohomology trace; it should be deduced by additivity on primary spaces through cycles and boundaries; affects the proof.

## For the human reviewers

- none
