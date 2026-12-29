# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #9838 at 513efd4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `ece7efb`. The change is one supplier addition, §R07.1.45 (finite group schemes of height one over any field of characteristic `p`, not necessarily commutative); the folder is unchanged since the previous review. I recomputed the statement, the four steps of its construction and its three Checks, read Stix's Proposition 48 at its printed page, opened the cited Tau Ceti declaration and supplier sections, and reran the dependency check, the section check and the elaboration: the section is true, correctly sourced, not stated elsewhere, and covers its use in CrystalsAndSyntomicWindowsPartV §1.1 (b). Accepted: no finding, one small correction (carried over, not blocking), no format note, nothing for a human to decide.

## C01 — The list of downstream consumers does not name CrystalsAndSyntomicWindowsPartV, the one roadmap that uses §R07.1.45

A reader who later revises §R07.1.45 cannot tell from `## Downstream consumers` (line 9487 on) that another roadmap depends on it, although that list records the consumers of other sections. CrystalsAndSyntomicWindowsPartV uses the order `p^(dim_k Lie N)` in step (3) of its §1.1 (b) and names §R07.1.45 in that section's *Needs:* line and in its Dependencies. One item at the end of the list would record it, for example: "**CrystalsAndSyntomicWindowsPartV** uses the order of a finite group scheme of height one (§R07.1.45) in its §1.1 (b)."

## Previous findings

- The previous review (at `2fbda04`) raised no finding. Its one small correction, C01, is not repaired: the list of downstream consumers still has no entry for CrystalsAndSyntomicWindowsPartV. It is carried above and does not block.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.45 | SchemeAndStackFoundations §0.29 | yes, on `main` (`### 0.29 Scheme Frobenius`) | yes | relative Frobenius into the twist, with no group, field or finiteness hypothesis, so it covers `N → Spec k` |
| §R07.1.45 | §R07.1.1 (this roadmap) | yes | yes | `F_G = F_{G/Spec k}` for commutative `G`, the commutative case the section mentions |
| §R07.1.45 | Tau Ceti `TauCeti.derivationLinearEquivTangentKer` | yes, at the pin (`TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`) | yes | `[CommSemiring A] [HopfAlgebra R A]`, no cocommutativity: derivations at the counit `≃ₗ[B]` the additive tangent kernel |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §R07.1.45: `F_N` trivial iff `a^p = ι(a)^p` iff `u^p = 0` on `𝔪` | `a = ι(a) + u`; `p = 2` | `F_N^*`: `a⊗c ↦ c·a^p`; trivial map: `a⊗c ↦ c·ι(a)^p`; `a^p = ι(a)^p + u^p` in characteristic `p` | holds | none |
| (i)–(ii): `𝔪` nilpotent; the `u_i` generate `Λ` | `𝔪` spanned by finitely many elements of `p`-th power `0` | `𝔪^{n(p−1)+1} = 0` for `n = dim 𝔪`; `𝔪 ⊆ Λ′ + 𝔪^j` for all `j` gives `𝔪 ⊆ Λ′` | holds | none |
| (iii): `r = dim_k Lie N` | `d(1·1) = 2d(1)`; `d(mm′)` for `m, m′ ∈ 𝔪`; `d(c + m) = φ(m̄)` | `d(k) = 0`, `d(𝔪²) = 0`; `φ` extended is a point derivation; dimension `r` on both sides | holds | none |
| (iv): `D_i = (id⊗d_i)∘Δ` derivation, `ι∘D_i = d_i` | non-cocommutative `Δ` in Sweedler form | `D(ab) = aD(b) + bD(a)` from `(id⊗ι)Δ = id`; `ιD = d` from `(ι⊗id)Δ = id`; `(D_i(u_j)) ∈ 1 + M_r(𝔪)`, invertible | holds | none |
| (iv): no nonzero reduced `g` with `g(u) = 0` | `g` of least degree; monomial `X^α`, `0 < α_j < p` | `∂_j X^α = α_j X^{α−e_j} ≠ 0` since `p ∤ α_j`; all partials zero forces a constant `c`, and `c ≠ 0` in `Λ` | holds | none |
| Order `p^(dim Lie N)`; `r = 0` | `𝔪 = 𝔪²`, `𝔪` nilpotent | `𝔪 = 0`, `Λ = k`, order `1 = p^0`; in general `dim k[X]/(X_i^p) = p^r` | holds | none |
| "No perfectness of `k` is used" | `k = 𝔽_p(t)` | no step extracts a `p`-th root; the residue field of `Λ` is `k` through `ι` | holds | none |
| Check: `α_p`, `μ_p`, trivial group | `u = X − 1`; `p = 2` | `(X−1)^p = X^p − 1 = 0`; `𝔪/𝔪²` of dimension `1`; order `p`; trivial: `0`, `1` | holds | none |
| Check: Frobenius kernel of `U₃` | product `(x,y,z)(x′,y′,z′)`; swap of factors | `z″ = z + z′ + xy′` against `z + z′ + x′y`; differ by `xy′ − x′y ≠ 0`; `r = 3`, order `p³` | holds | none |
| Check: `𝔾_a[F²]` | `Λ = k[X]/(X^{p²})` | `dim 𝔪/𝔪² = 1`, order `p²`, `X^p ≠ 0`; `p² ≠ p¹` | holds | none |
| Attribution: Stix 2012, Proposition 48, p. 43 | Stix12 lines 2269–2285, running head of printed p. 43 at line 2237 | finite flat group of Frobenius height 1 over a field: `A ≅ k[X_1..X_r]/(X_i^p)`; proof lifts a basis of `𝔪/𝔪²` | as stated | none |
| "Demazure Ch. II §5 is the reference Stix gives" | Stix12 lines 2219 and 4001 | heading of §8.5 names `[De72]` Chapter II.5; `[De72]` is Springer Lecture Notes 302, 1972 | as stated | none |
| "the count the sketches of §§R07.1.13 and R07.1.14 use" | README lines 828 and 851 | both cite Stix Proposition 48 for orders of Frobenius kernels | true | none |
| Consumer's use (C01) | CrystalsAndSyntomicWindowsPartV §1.1 (b), step (3) | uses `dim_k Λ = p^(dim_k Lie N)` for a height-one kernel; §R07.1.45 states exactly this | covered | C01 |

- Source locators checked against the text: 2 (Stix 2012, Proposition 48 with its proof, printed p. 43; the heading of §8.5 naming Demazure). No locator of the README is flagged unverified; none of the fifteen seeded targets lies in the changed passage or in a passage it affects.
- Library declarations opened at the pin: `TauCeti.derivationLinearEquivTangentKer` and the `CommGroup` and `Module` instances on `tangentKer` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`). Neither pinned library states the height-one structure theorem.
- Cross-roadmap citations resolved: 1 (SchemeAndStackFoundations §0.29, on `main`); 9 citations of §R07.1.45 from CrystalsAndSyntomicWindowsPartV read.
- Record: 7 layers at the merge base and at the head; 1 heading added (`R07.1.45`, after §R07.1.44 and before the layer's Examples); 0 lines deleted; no Lean declaration changed; no list line added; nothing changed outside the pull request's three roadmap folders.
- Dependency check: `depcheck: 168 roadmaps, 1160 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed; no unit's fingerprint changes.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 7 warnings, each `declaration uses sorry`.
- Overlaps: another open pull request (Abelian schemes and `p`-divisible groups, part 5) conflicts textually in this README; the description's shared-folders paragraph states that whichever merges second is rebased. No cited id is dropped and no id is added twice.
- Filed text: none found.

Downstream use: CrystalsAndSyntomicWindowsPartV §1.1 (b), step (3), 4 clauses: finite group scheme `N = Spec Λ` over `k` → §R07.1.45's setting; height one → §R07.1.45's definition; `Lie N = ker(N(k[ε]) → N(k))` → §R07.1.45 with `TauCeti.derivationLinearEquivTangentKer`; `dim_k Λ = p^(dim_k Lie N)` → §R07.1.45's conclusion.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology, LocalGaloisDeformationRings; nothing shared with the changed passage (their "height" is that of Kisin modules and `p`-divisible groups, not Frobenius height).

Source independence: changed passages only; 5 passages of §R07.1.45 (statement, steps (ii), (iii), (iv), Checks) compared with 1 source, Stix 2012 §8.5, none shared (the injectivity argument uses invariant derivations where Stix uses Kähler differentials); largest share Stix12, 1 of the 2 locators of the changed passage; Demazure 1972 not readable; arrangement not compared, as the diff adds, removes and reorders no layer.

Research link: finite flat group schemes and `p`-divisible groups as used in modularity lifting (Raynaud 1974; Fontaine–Laffaille 1982; Kisin 2006, per the README's references). The added §R07.1.45 (Demazure 1972; Stix 2012, Proposition 48) serves CrystalsAndSyntomicWindowsPartV §1.1 (b), on the route to function-field Birch–Swinnerton-Dyer, per that README.

Scope: mainstream mathematics — headline sources Raynaud, Bull. Soc. Math. France 102 (1974), Fontaine–Laffaille, Ann. Sci. ÉNS 15 (1982), Kisin, Progr. Math. 253, Birkhäuser (2006), as the README's references give them; §R07.1.45 is Demazure, LNM 302, Springer (1972), Ch. II §5, venue from Stix's bibliography (publisher page not read).

## Filed text

Filed text: none found.

## Not verifiable

- Demazure 1972, Chapter II §5: paywalled, no legal copy read. Only the README's claim that Stix names it as the reference for his section on characteristic `p` was checked.

## Source issues

- none

## For the human reviewers

- none
