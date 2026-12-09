# Review of ModularityAndLanglandsExtensionsPartII (pull request #4867 at 0274a6a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 62 changed lines since `a0d9a08`. The change replaces the declared supplier gap for auxiliary-place lifting by citations of PotentialAutomorphyInfrastructurePartII §8.18 and, in §11.6, applies §8.18 to the semisimplification of the characteristic-zero point and then proves the point irreducible from its Steinberg place. The previous review's finding is repaired: the semisimplification argument and the irreducibility argument were recomputed and hold, and the three supplier sections it newly cites state what is used. There are no findings, no small corrections and no format notes; one fact is left for the human reviewers.

## Verified sound

Previous review (at 7183661), remark by remark:

- R01 (§11.6 applied §8.18, which assumes `ρ` semisimple, to a point not known to be semisimple): repaired. Step (3) now reads "applies to the semisimplification `ρ_x^{ss}`: its hypotheses (4)–(9) see only `ρ̄_x^{ss}` and `(ρ_x|_{G_{K_{2,ṽ_2}}})^{ss}`, and (1)–(3) pass to `ρ_x^{ss}`", and ends "so `ρ_x^{ss}` is irreducible and `ρ_x ≅ r_{Π′_2,ι}`"; step (4) treats the second point "in the same way".
- C01 (no order stated against #4629): repaired in the description ("#4629 goes first, and this pull request is rebased on it").
- N01 (§13.8 Check spoke of "the cyclotomic hypothesis"): repaired; the Check now names "Hypothesis (9) of PotentialAutomorphyInfrastructurePartII §8.18, and with it the order-`p` clause of its (7)".

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §11.6 step (3): ordinarity of weight `0` passes to `ρ_x^{ss}` (changed) | `V ⊇ W` stable, flag `Fil^i`; `n = 2`, `W` the line `Fil^1`, and `W` a complementary line | `G^i = (W ∩ Fil^i) ⊕ im(Fil^i → V/W)` has dimension `i`; `gr^i = ψ_i` on one summand; `n = 2`: `ψ_1, ψ_2` in order both cases | true |
| §11.6 step (3): (1), (2), (4)–(9) of §8.18 for `ρ_x^{ss}` (changed) | each clause against §8.18 as stated at this head | `(ρ^{ss})^c ≅ (ρ^{ss})^∨ε^{1−n}`; reduction of `ρ_x^{ss}` has semisimplification `ρ̄_x^{ss}`; `((ρ_x^{ss})|_{G_v})^{ss} = (ρ_x|_{G_v})^{ss}`; (6)–(9) residual | true |
| §11.6: generic with Steinberg cuspidal support is the Steinberg twist (changed) | `n = 2`: segments `{χ},{χν}`; `n = 3`: `{χ,χν},{χν²}` | any split of the chain `χ, χν, …, χν^{n−1}` into two or more segments has two adjacent, hence linked, segments; only the full segment is unlinked | true |
| §11.6: single Jordan block forces irreducibility (changed) | `ρ^{ss} = A ⊕ B`, `n = 4`, dimensions `3 + 1` and `2 + 2` | `dim ker N ≥ 2` for `N = N_A ⊕ N_B`; regular nilpotent has `dim ker N = 1` | true |
| §11.6: `Π′_2` unramified outside `S_{F_2} ∪ {v_2}` (changed) | a place `v ∤ p` where `ρ_x` is unramified | `WD` has trivial inertia and `N = 0`, so its preimage under `rec` is the spherical constituent | true |
| §11.6 step (4) (changed) | second point, input `Π′_2`, Steinberg place above `T_{F_2}` | `Π′_2` is a Steinberg twist at `T_{F_2}` by step (3), so (6) holds; (5) from the Steinberg ring at `T_{F_2}` | true |
| nt26 Proposition 3.9, pp. 20–21 | statement and proof | nt26 lines 933–938 (printed p. 20), proof to line 979 (p. 21); Tho24 Theorem 7.5 used at lines 961–966 | supports §11.6 |
| §13.8 (seeded sample; changed citation and Check) | nt26 Proposition 6.3; th24 Theorem 7.5; `p = 5, r = 1`; `p = 7, r = 4` | nt26 lines 2311–2334 (pp. 49–50), hypotheses (1)–(5) as restated; th24 lines 1965–1998 (pp. 44–45); `n = 6, 11`, `5 ∤ 6`, `7 ∤ 11` | locators and statement match |
| §13.8 Check: (9) gives the order-`p` clause of (7) (changed) | index of the image of `G_{F(ζ_p)}` divides `p − 1`; `p = 7` | an order-`7` quotient restricts onto a subgroup of index dividing `6`, so the subgroup has an order-`7` quotient | true |
| Contract paragraph for §8.18 (changed wording) | clause by clause against §8.18 at this head | (1)–(9) agree; `n ≥ 2`, `l > 3`, `l ∤ n`, `ρ` semisimple on both sides | same statement |
| Contract sentences for AG2.5, AutomorphicFormsOnReductiveGroups §4.3, SR.5.2 (added) | the three sections at this head | AG2.5 "Caraiani’s full away-prime compatibility": CM, RACSD cuspidal, `v ∤ ℓ`, `N` included; §4.3: local genericity of cuspidal `GL_n`; SR.5.2: unique unlinked segments, characteristic zero included | cited for what they state |
| `symPowerEulerProduct_levelOne_entire`, `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist` (headlines, unchanged) | `k = 12, n = 1`; `N = 11, k = 2, n = 2` | half-planes `Re s > 13/2` and `Re s > 2`; elaborated types unchanged | stand |

- Source locators checked against the text: 4 (nt26 Propositions 3.9 and 6.3 with proofs; th24 Theorem 7.5 with proof; th24 Proposition 7.4, statement at p. 43). Of the seeded sample only §13.8 lies in the change; the other 14 targets are untouched and unaffected.
- Supplier text opened at this head: PotentialAutomorphyInfrastructurePartII §§0.1, 8.16, 8.18; AutomorphicGaloisRepresentationsPartII AG2.5; AutomorphicFormsOnReductiveGroups §4.3; SmoothRepresentationsOfLocalGroups SR.5.2; LocalGaloisDeformationRings §2.26. The last four are not changed by this pull request and are on `main`.
- Dependency check: `depcheck: 36 roadmaps, 180 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: exit 0; the `sorry` warnings at lines 103 and 123 are the only output. The file is unchanged by the pull request, so signatures and the one-tactic probe of earlier reviews stand.
- Record: merge base and head have the same headings and layers; no item removed or reduced.
- Automatic checks: all passed.
- Pull request text: the paragraph on §11.6, the merge order with #4629, "three sections of suppliers it already had" and "Every cited roadmap is on `main`" agree with this head.
- Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the one shared object is the auxiliary-place lifting theorem (th24 Theorem 7.5), owned by PotentialAutomorphyInfrastructurePartII §8.18 and cited here.
- Downstream use (the changed interface): §11.6 step (3), 12 clauses: `F` imaginary CM → `K_2` (§11.1); `n ≥ 2`, `l > 3`, `l ∤ n` → §11.1; `ρ` semisimple → `ρ_x^{ss}`; (1)–(3) → the polarized ordinary point, passed to `ρ_x^{ss}`; (4) → §11.3; (5)–(6) → the Steinberg ring at `v_2`, step (2) and §6.9; (7) → §11.4 and the §11.6 statement; (8) → the place above `v_a` (§11.1); (9) → the §11.6 statement; irreducibility of the point → AG2.5, §4.3, SR.5.2.

Source independence: changed passages only. 4 passages compared with 2 sources (th24 Theorem 7.5 and its proof, p. 45; nt26 proof of Proposition 3.9, p. 21); nothing shared beyond the hypothesis list the mathematics forces, and the irreducibility argument of §11.6 is not in either source. Largest share nt26, 50 of about 95 key-cited locators. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 11–13 prove Newton–Thorne 2026 (symmetric power functoriality for Hilbert modular forms); §§11.6 and 13.8 use Thorne 2024 Theorem 7.5 through PotentialAutomorphyInfrastructurePartII §8.18; Layer 14 gives Newton–Thorne 2021 Theorems A, B and E. Rests on nt26 and th24 as read.

## Not verifiable

- Caraiani's Theorem 7.4 and Mínguez–Sécherre's Theorem 9.10, the sources behind AG2.5 and SR.5.2: not in this roadmap's manifest; the supplier sections were read, not their sources.
- Whether the published pagination of th24 and nt26 matches the arXiv pages cited: only the arXiv texts were read.
- bbm82 Théorème 3.1.1, kw09 Proposition 9.3 and kl87: cited by locator only; untouched by the change.

## Source issues

- none

## For the human reviewers

- The board's plan for this roadmap lists 13 supplier gaps; the README at this head uses 4 (drinfeld-steinberg-detection, artinian-crystalline-quotients, tensor-taylor-wiles-primes, formal-torus-patching). The other 9 are no longer named in `TauCetiRoadmap/ModularityAndLanglandsExtensionsPartII/README.md`.
