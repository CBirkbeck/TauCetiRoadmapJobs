# Review of ModularCurvesPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 96 changed lines since `b1afaa5`. The four added units (§5.22, §6.8, §8.8, §17.11) and the five added list lines were recomputed on boundary cases and read against every section of this roadmap, of ModularCurves and of ComplexComparisonPartII that they cite; the merge-base README, the dependency direction, the elaboration of `Suggested.lean` and the pull request's text were checked as well. There is no finding. There is one small correction (statement (3) of §5.22 excludes p = 2 and 3 without needing to) and two format notes; nothing is left for a human to decide.

## C01 — Statement (3) of §5.22 assumes `p∤6n`, but neither the statement nor its route uses that p is prime to 6

A reader takes from "Let p be a prime with `p∤6n`" (§5.22, line 1977) that the identification of completed local rings fails or is unknown at p = 2, 3, and a later user at those primes would think the unit does not apply. It does: statement (2) of the same unit is asserted at every geometric point of `𝒴`, which lives over `ℤ[1/n]`, and the route for (3) uses only that `𝒴` is smooth over `ℤ[1/n]`, that `ℤ[1/n]→W` is flat, and (2) with `Aut(E,C)={±1}`. For example `N=1`, `M=5`, `p=2`: at an ordinary point of `Y₁(5)` over a finite field of characteristic 2 with `j≠0`, `Aut(E)={±1}`, so (2) gives the isomorphism, and (3) with `p∤n` would state it over W. The supersingular point `j=0`, where the automorphism group is larger, is already excluded by the hypothesis on `Aut`.

The smallest change is `p∤n` in place of `p∤6n` in (3); the two Checks with `6n=324` and `6n=192` stay true as they are. If the restriction is meant, a clause saying what it is for would do.

## N01 — §17.11 writes four proposed interface names in code font that `Suggested.lean` does not declare

`heckeOnPoints_divisor`, `heckeOnPoints_abelJacobi`, `heckeOnPoints_newformQuotient` and `heckeOnPoints_trace` (lines 4562–4565) follow the roadmap's existing "public interface" lists, so this is optional: written in prose, a reader could tell them from declared names.

## N02 — The second Check of §17.11 uses §17.2 (`(T₂)_*=[−2]` on `J₀(11)`), which the *Needs:* line does not list

Adding "§17.2 (Check only)" to the *Needs:* line (line 4572) would record it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.22(1): `𝒴` a scheme, finite étale over `Y₁(M)[1/n]` | M=4 rigidity; N=2, M=4 | α fixing Q of order 4: 4 divides deg(α−1)=2−tr α≤4, forcing α=−1, which moves Q; degree over `Y₁(4)[1/2]` is 3 | holds |
| 5.22(2): isomorphism iff `Aut(E,C)={±1}` | N=1, j=1728; generic j | group of order 2 acting faithfully on a domain has proper invariants; trivial group gives equality | both directions hold |
| 5.22(3): `W[[t]]` at stabiliser-free points | (N,M,p)=(27,6,5), (32,8,7); (1,5,2) | n=54, 6n=324; n=32, 6n=192; p∤6n. At (1,5,2), ordinary j≠0: (2) already gives the isomorphism | holds; factor 6 unused (C01) |
| 5.22(4): criterion | N=27; N=32; ramified ℓ, k=1,2 | inert ℓ: submodules `(ℤ/ℓ^{k−j})²`, order `ℓ^{2(k−j)}`, never cyclic of order `ℓ^k`. Ramified: `R/π^k`, cyclic only for k=1; `R/π²=R/ℓ≅(ℤ/ℓ)²` | holds |
| 5.22(4) against the elliptic-point counts of `Γ₀(N)` | N=2, 5, 7, 13, 4, 9 | ν₂≠0 iff 4∤N and no prime ≡3 mod 4; ν₃≠0 iff 9∤N and no prime ≡2 mod 3: ν₂(2)=1, ν₂(5)=2, ν₃(7)=2, ν₂(13)=ν₃(13)=2, zero at 4 and 9 | agrees |
| 5.22 Checks, N=13 and N=3 | `[i]` on `E[13]`; ω on `y²=x³+1` | x²+1=(x−5)(x+5) mod 13, two eigenlines; deg(1−ω)=Nm(1−ω)=3, kernel ω-stable | true |
| 6.8: determinant condition = equivariance | σ in the Galois group | `ζ^{det ρ(σ)·det(x,y)}` against `ζ^{χ(σ)det(x,y)}`: equal for all x, y iff det ρ=χ mod r | true |
| 6.8(4): image `SL₂(𝔽_p)` | r=3, p=2; p∣r | value of an rp-frame is `e_r^p·e_p^r`, a primitive rp-th root determined by and determining both; p=2: group of order 6; p∣r: `𝓔[p]⊂𝓔[r]` constant | holds; Checks true |
| 6.8(4): change of level | x, y in `E[r]⊂E[rp]` | ModularCurves §2.5 item 3 with N=r, M=p gives `e_{rp}=e_r^p`; cross terms between `E[r]` and `E[p]` are trivial | matches |
| 8.8(1): ι preserves pairings; local ring | m≥3 | `⟨(1,1),(0,ζ)⟩=ζ^1/1^0=ζ`, `e_m(q^{1/m},ζ)=ζ` (§4.8); ζ↦(0,ζ⁻¹) gives ζ⁻¹≠ζ. e·f=m with e=m (width), so f=1 | holds |
| 8.8(3): rational expansions | j, `ζ_m·j` | `j=t^{−m}+744+196884t^m+⋯`; `ζ_m·j∈ℚ(X(V))` would put `ζ_m` in a field where ℚ is algebraically closed | holds |
| 17.11(1): multiplicities | N=1, p=2, j=1728; cusp | `[i]`-orbits on the three lines of `E[2]`: sizes 1 and 2; degree 3, two distinct points. Cusps 1/N, 1/Np of `X₀(Np)` with ramification p, 1, both sent to ∞ | holds |
| 17.11(2) | general | `[Σz_D−(p+1)∞]=Σ_D[z_D−∞]`, both of degree 0 | holds |
| 17.11(3): eigenrelation | N=11, p=2; N<11 | a₂=−2 (five 𝔽₂-points), `Σz_D=−2z` on `X₀(11)`; no weight-two newform below level 11, so §16.5's `N≥5` costs nothing | holds |
| 17.11(4): trace | L/K | `τ(φ(z))=φ(τz)`, `τ(z_D)=(τz)_{τD}`; the double sum is Galois-stable, so in `B(K)` | holds |
| Added list lines 2001, 2144, 4580, 4802, 4932 | each against the *Needs:* lines | §5.22: ModularCurves §§2.1, 2.6; §6.8: §§0.4, 0.5, 2.5, 3.3, 5.2, 5.3; §17.11: §§5.9, 5.15 (Layer 5), §16.5 (Layer 16); consumers resolve at the head | true; no statement or instruction in them |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.22 | ModularCurves §2.1 | yes, on main | yes | `E[N](K)≅(ℤ/N)²` over an algebraically closed field with N invertible |
| §5.22 | ModularCurves §2.6 | yes, on main | yes | `α²−[tr α]α+[deg α]=0` and `(tr α)²≤4 deg α` |
| §6.8 | ModularCurves §0.4 | yes, on main | yes | Galois equivalence over any field K, with groups and alternating pairings |
| §6.8 | ModularCurves §0.5 | yes, on main | yes | effective descent in the forms used |
| §6.8 | ModularCurves §2.5 | yes, on main | yes | item 3: `e_{NM}(x,y)=e_N(x,y)^M` on N-torsion |
| §6.8 | ModularCurves §3.3 | yes, on main | yes | rigidity of full level for `N≥3` and of the fixed-pairing frames |
| §6.8 | ModularCurves §5.2 | yes, on main | yes | `Y_full(N)` and the fixed-pairing locus over every base |
| §6.8 | ModularCurves §5.3 | yes, on main | yes | the six-step construction of `Y(ρ)/ℚ`, which §6.8 repeats over F |
| §8.8 | ComplexComparisonPartII C1.9 | yes, on main | yes | proper coherent GAGA, giving meromorphic = rational functions |

- Earlier review: it had no finding. Its small correction (the new units carry no source locator) is not held here: each unit derives its statement from the sections of its *Needs:* line, in a visible route, which is what a unit without a source line owes.
- Record: README at `b1afaa5` against the head: no layer, heading or item removed or retitled; four headings added at the ends of Layers 5, 6, 8 and 17; four old list lines extended at their ends only.
- Internal sections opened for the new units: §§3.9, 4.1, 4.8, 4.10, 5.8, 5.9, 5.10, 5.13, 5.14, 5.15, 6.1, 6.3, 6.4, 6.5, 8.2, 9.1, 9.9, 13.2, 16.5, 17.2, 17.3; each states what the unit takes from it (for instance §3.9 for fineness of `Y₁(M)`, `M≥4`; §9.1 for the cyclic-level maps `X₀(Np)→X₀(N)`; §13.2 for `(T_p)_*=π₂*π₁^*`).
- Consumers resolved at this head: AnticyclotomicLocalUnits §5.8 (§5.22) and §§6.3–6.4 (§17.11); ModularFormsPartII §§5.1, 5.4 (§8.8); PotentialAutomorphyDworkMotivesPartII §§9.11–9.12 (§6.8).
- Duplication, by object: the mod-p monodromy of a twisted curve, the `Aut(E,C)` criterion, the rational cusp of `X(ℤ/m×μ_m)` and the Hecke action on points were searched for on main and at the open heads. GeometricFreyMazur §8.3 (full `SL₂` monodromy for large p on a bounded-gonality base) and HeegnerPointEulerSystems (uses `T_ℓ` on Heegner divisors) state different things; §5.14's sentence on base change covers only V defined over ℚ.
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Lean: `Suggested.lean` is unchanged by the pull request and elaborates with seven `sorry` warnings and nothing else; the ten elaborated signatures show no lost binder. Automatic checks: all passed.
- Seeded sample: of its fifteen targets only §17.11 lies in changed text; it has no source locator and was verified by computation (rows above) and read beside Milne, *Modular Functions and Modular Forms*, §10, printed p.106 (MilneMF line 5441), which describes `T(p)` on `Y₀(N)` through the `p+1` subgroups in characteristic zero. Pull-request text: the sentences on this folder (four new units, the skipped numbers 6.6, 6.7, 8.6, 8.7, README only, every cited roadmap on main) agree with the head.

Overlap check: read AlgebraicModularFormsAndSerreWeights, EisensteinIdealAndRationalTorsion, ModularCurves; nothing shared. ModularCurves owns `Y(ρ)/ℚ` (§5.3), which §6.8 cites and extends to a field of characteristic zero.

Source independence: changed passages only. The four new units carry no source locator; 5 passages compared with 2 sources (§17.11(1) and its route with MilneMF §10, p.106; §8.8(3) with MilneMF's treatment of function fields; the routes of §5.22(4), §6.8(1) and §6.8(4) with ModularCurves §§2.6, 5.3, 2.5), none shared beyond forced formulae. Largest share: none in the changed passages. Contents not compared, since no layer is added, removed or reordered.

Research link: the README's summary places the integral curves after Deligne–Rapoport and the Ihara theorems after Ribet and Calegari–Dimitrov–Tang. The new §§5.22 and 17.11 serve the signed local-units decomposition of Rubin, following Burungale–Kobayashi–Ota, through AnticyclotomicLocalUnits §§5.8, 6.3–6.4. This rests on the two READMEs.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
