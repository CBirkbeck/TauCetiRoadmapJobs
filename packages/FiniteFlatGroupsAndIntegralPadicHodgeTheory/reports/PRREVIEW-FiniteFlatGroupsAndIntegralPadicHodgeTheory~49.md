# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #9838 at 2fbda04)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 42 changed lines since `ece7efb`. The change is one supplier addition, §R07.1.45 (finite group schemes of height one, over any field of characteristic `p`, not necessarily commutative). I recomputed its statement, each step of its proof and its three Checks, read Stix's Proposition 48 at its printed page, resolved its supplier citations and searched for an earlier owner; the result is true, correctly sourced, new to the roadmaps and the pinned libraries, and is what CrystalsAndSyntomicWindowsPartV §1.1 (b) uses. Accepted: no finding, one small correction (the list of downstream consumers does not name the new consumer), no format note, and nothing for a human to decide.

## C01 — The list of downstream consumers does not name CrystalsAndSyntomicWindowsPartV, the one roadmap that uses §R07.1.45

A reader who wants to know which roadmaps use the new section, or who later revises it, finds no consumer in `## Downstream consumers` (line 9487 on), although that list records the other roadmaps that rely on sections added at the end of a layer (for example EnriquesSurfacesAndIntegralNonexistence with §R07.6.12). CrystalsAndSyntomicWindowsPartV uses the order `p^(dim_k Lie N)` of §R07.1.45 in step (3) of its §1.1 (b), and lists it in that section's *Needs:* line and in its Dependencies. One item at the end of the list would record it, for example: "**CrystalsAndSyntomicWindowsPartV** uses the order of a finite group scheme of height one (§R07.1.45) in its §1.1 (b)."

## Previous findings

- The previous review of this folder (of another pull request, at `0c8e708`) raised no finding, small correction or format note, so there is nothing to repair.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.45 | SchemeAndStackFoundations §0.29 | yes, on `main` (`### 0.29 Scheme Frobenius`) | yes | `Hom.relativeFrobenius` into the twist, with naturality and base change, and no group, finiteness or field hypothesis, so it covers `N → Spec k` |
| §R07.1.45 | §R07.1.1 (this roadmap) | yes | yes | `F_G : G → G^{(p)}` for affine commutative `G` over `k`, which is the remark's commutative case |
| §R07.1.45 | Tau Ceti `TauCeti.derivationLinearEquivTangentKer` | yes, at the pin (`TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`) | yes | section `Hopf`: commutative Hopf algebra `A` over a commutative semiring `R`, commutative `B`, with no cocommutativity. Derivations at the counit `≃ₗ[B]` the additive tangent kernel |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §R07.1.45: `F_N` trivial iff `a^p = ι(a)^p` iff `u^p = 0` on `𝔪` | the algebra maps of `F_N` and of the trivial map; `a = ι(a) + u` | `a⊗c ↦ c·a^p` against `a⊗c ↦ c·ι(a)^p`; `a^p = ι(a)^p + u^p` in characteristic `p` | holds | none |
| §R07.1.45: `r = dim_k Lie N` | `d ↦ (a ↦ ι(a) + d(a)ε)`; `d(c + m) = φ(m̄)` for `φ ∈ (𝔪/𝔪²)^*` | `d(1) = 2d(1)` gives `d(k) = 0`, and `d(𝔪²) = 0`; `d((c+m)(c′+m′)) = cφ(m′) + c′φ(m)` is Leibniz; so dimension `r` | holds | none |
| (i)–(ii): `𝔪` nilpotent, `Λ′ = Λ` | `a = λ + m`, `m ∈ 𝔪^j` | `ι(λ) = 0`, so `λ ∈ Λ′ ∩ 𝔪` and `ab ∈ Λ′ + 𝔪^{j+1}`; `𝔪^n = 0` gives `𝔪 ⊆ Λ′` | holds | none |
| (iv): `D_i = (id ⊗ d_i)∘Δ` is a derivation with `ι∘D_i = d_i` | non-cocommutative `Δ` (Sweedler sums) | `D(ab) = aD(b) + bD(a)` by `(id⊗ι)Δ = id`; `ιD = d` by `(ι⊗id)Δ = id`; `det(D_i(u_j)) ∈ 1 + 𝔪`, a unit | holds | none |
| (iv): no nonzero reduced `g` with `g(u) = 0` | minimal `g`; `∂/∂X_j` of a monomial with exponent `α_j < p` | the coefficient `α_j ≠ 0` in `𝔽_p`, so all partials `0` forces a constant; `1 ≠ 0` in `Λ`, since `ι(1) = 1` | holds | none |
| order `p^(dim Lie N)`; `r = 0` | `𝔪 = 𝔪²` with `𝔪` nilpotent | `𝔪 = 0`, `Λ = k`, order `1 = p^0` | holds | none |
| "No perfectness of `k`" | `k = 𝔽_p(t)` | `Λ` is local with residue field `k` (the identity section); no step takes a `p`-th root | holds | none |
| Check: `α_p`, `μ_p`, trivial group | `u = X − 1` | `(X − 1)^p = X^p − 1 = 0`; `dim 𝔪/𝔪² = 1`; order `p`; trivial group: `r = 0`, order `1` | holds | none |
| Check: Frobenius kernel of `U₃` | `(x,y,z)·(x′,y′,z′)`; points `(s,0,0)`, `(0,t,0)` over `k[s,t]/(s^p,t^p)` | `z″ = z + z′ + xy′`; `Δ(z^p) = z^p⊗1 + 1⊗z^p + x^p⊗y^p`; the two products differ by `st ≠ 0`; `r = 3`, order `p³` | holds | none |
| Check: kernel of `x ↦ x^{p²}` on `𝔾_a` | `Λ = k[X]/(X^{p²})` | `dim 𝔪/𝔪² = 1`, order `p²`; `X^p ≠ 0`, so `F_N ≠ 1`; `p² ≠ p^1` | holds | none |
| Attribution to Stix Prop. 48, p. 43 | Stix12 lines 2269–2285 (printed p. 43) | finite flat group over a field of Frobenius height 1: `A ≅ k[X_1..X_r]/(X_i^p)`; the proof chooses lifts of a basis of `𝔪/𝔪²` | as stated | none |
| "Demazure Ch. II §5 is Stix's reference" | Stix12 line 2219 | the §8.5 (characteristic `p`) heading cites `[De72] Chapter II.5`; `[De72]` is Springer LNM 302, 1972 (line 4001) | as stated | none |
| "count of orders" of §§R07.1.13–R07.1.14 | lines 827–828 and 851 | both take the orders `p^{nv}` and `p^n` of Frobenius kernels from Stix Proposition 48 | true | none |
| Consumer's use (touched by C01) | CrystalsAndSyntomicWindowsPartV §1.1 (b), step (3) | uses `dim_k Λ = p^(dim_k Lie N)` with the same height-one condition and the same `Lie N` | covered | C01 |

- Source locators checked against the text: 2 (Stix 2012, Proposition 48 and its proof, printed p. 43, Stix12 lines 2269–2285; the §8.5 heading naming Demazure Chapter II.5, line 2219); Demazure's venue taken from Stix's bibliography, line 4001. No locator of the README is flagged as unverified, and none of the fifteen seeded targets lies in the changed passage or in a passage it affects.
- Library declarations opened at the pins: `TauCeti.derivationLinearEquivTangentKer` and `TauCeti.tangentKer` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`); Tau Ceti's `α_p` (`TauCeti/Algebra/AlgebraicGroup/AdditiveFrobeniusKernel/Basic.lean`) and the `p`-th-power law for group algebras (`TauCeti/Algebra/MonoidAlgebra/Torsion.lean`). Neither Mathlib nor Tau Ceti states the height-one structure theorem.
- Ownership: no roadmap on `main` or at an open head states it. ReductiveGroups §9C treats only the Frobenius kernels of split reductive groups, through distribution algebras, and AdditivePolynomialsAndWoundUnipotentGroups only the kernels `α_(pʳ)`. Step 0: a standard theorem on finite group schemes in characteristic `p` (Demazure 1972; Stix 2012), by neither the pull request's author nor anyone named in it.
- Record: the merge base and the head have the same 7 layers; 1 heading added (`R07.1.45`, unused at the merge base, placed after §R07.1.44 and before the layer's Examples); 0 lines deleted; no Lean declaration added, removed or restated; nothing changed outside the pull request's three roadmap folders.
- Dependency check: `depcheck: 167 roadmaps, 1145 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged): 7 warnings, each `declaration uses sorry`, and no error. The one signature lead (`BreuilKisin.frob` without `[CharP k p] [PerfectRing k p]`) changes no object, since `WittVector.frobenius` is defined over every commutative ring.
- Overlaps: #6719 conflicts in this README textually. Its copy is an older text of `main` and leaves the end of Layer R07.1 alone, and the description says that whichever of the two merges second is rebased. #6810 merges cleanly. No cited id is dropped, and no id is added twice.
- Filed text: none found.

Downstream use: CrystalsAndSyntomicWindowsPartV §1.1 (b), step (3), 4 clauses: finite group scheme `N = Spec Λ` over `k` → §R07.1.45's setting (`N` the kernel by CrystalsAndSyntomicWindows §3.4 (b)); height one `a^p = ι(a)^p` → §R07.1.45's definition; `Lie N = ker(N(k[ε]) → N(k))` → §R07.1.45 with `TauCeti.derivationLinearEquivTangentKer`; `dim_k Λ = p^(dim_k Lie N)` → §R07.1.45's order.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology and LocalGaloisDeformationRings. Nothing is shared with the changed passage: their "height one" is that of Kisin modules and `p`-divisible groups, not Frobenius height.

Source independence: changed passages only. I compared 5 passages of §R07.1.45 (the statement, construction steps (ii), (iii) and (iv), and the Checks) with 1 source, Stix 2012 §8.5 (Lemmas 46–47 and Proposition 48 with its proof, pp. 42–43). They share nothing beyond forced phrases of at most four words ("isomorphism of `k`-algebras", "lift a basis"). The injectivity argument uses invariant derivations where Stix uses Kähler differentials. Largest share: Stix12, 1 of the 2 locators of the changed passage (Demazure not readable). Arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: finite flat group schemes and `p`-divisible groups as used in modularity lifting (Raynaud 1974; Fontaine–Laffaille 1982; Breuil 2000; Kisin 2006). The added §R07.1.45, the order `p^(dim Lie)` of a height-one group (Demazure 1972; Stix 2012, Prop. 48), enters CrystalsAndSyntomicWindowsPartV §1.1 (b) on its route to function-field BSD. This rests on the README, the consumer README and Stix as read.

Scope: mainstream mathematics — headline sources Raynaud, Bull. Soc. Math. France 102 (1974), Fontaine–Laffaille, Ann. Sci. ÉNS 15 (1982), Kisin, Progr. Math. 253, Birkhäuser (2006), as the README's references give them; §R07.1.45 is Demazure, LNM 302, Springer (1972), Ch. II §5, venue from Stix's bibliography (publisher page unavailable).

## Filed text

Filed text: none found.

## Not verifiable

- Demazure 1972, Chapter II §5: the text is paywalled and recorded as uncertified, and the publisher's page did not load. I checked only the README's claim that Stix names it as the reference for his section on characteristic `p`.

## Source issues

- none

## For the human reviewers

- none
