# Review of HalfIntegralWeightModularForms (pull request #3403 at b0ef9fd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 180 changed lines since `ee5214c`. The four added sections (4.8 twists and `U(t)`, `V(t)`; 4.9 conjugation of coefficients; 5.6a Waldspurger's identity with character; 5.6b Waldspurger packets) were recomputed statement by statement, with their Checks, and their supplier citations resolved on `main`; no stated result or Check was found false, so there is no finding. There are four small corrections and two format notes, none blocking. The locators into Waldspurger 1981 and Shimura 1973 could not be read against the text, and one point is left for the human reviewers.

## C01 — The pull request's title and description do not say that it revises this roadmap

A reader of the pull request learns of a new roadmap only: the title is "RationalTwoTorsionTwoConverse: roadmap" and the description speaks of that roadmap and of RankOneConverse. The head also revises `TauCetiRoadmap/HalfIntegralWeightModularForms/README.md`, a roadmap on `main`: it adds §§4.8, 4.9, 5.6a and 5.6b (174 lines added, 6 changed), adds GL2AutomorphicRepresentationsAndTransfer (R16.5.3, R16.6.1) as a supplier, widens the use of MetaplecticAutomorphicForms to Layers 3–6 in 5.6b, and leaves `Suggested.lean`, every layer id and every earlier item unchanged.

A sentence that would be right: "Also revises HalfIntegralWeightModularForms (on main): adds §§4.8–4.9 (twists, `U(t)`, `V(t)`, conjugation of coefficients) and §§5.6a–5.6b (Waldspurger's identity with character; Waldspurger packets and the existence of a nonzero coefficient), with GL2AutomorphicRepresentationsAndTransfer R16.5.3 and R16.6.1 as a new supplier; nothing is removed or renumbered and `Suggested.lean` is unchanged."

## C02 — The local packet statement of 5.6b has no locator

In 5.6b (lines 1401–1406) the packet of `π′_v` is said to have one member for a principal series and two for a discrete series, exactly one of them `𝐞_t`-generic for each `t`; the only source named in the section is Waldspurger 1981, Théorème 1, p. 378, and that is cited for the global classical statement under (H1) and (H2), not for the local packets or for the automorphy of the product of the generic members. An implementer has no place to start for the local statement. I checked the statement itself against the standard description (principal series: one genuine principal series, generic for every `𝐞_t`; discrete series: two members, the generic one selected by a sign depending on the square class of `t`; at `∞` the holomorphic weight-`3/2` member for `t > 0`) and it is consistent. A locator for the packet structure and the global multiplicity statement would complete it; Waldspurger's later paper on the Shimura correspondence and quaternions (Forum Math. 3, 1991) is where I would expect it, but I did not open it, so the choice of locator is yours. The References entry for Waldspurger 1981 still reads "(5.6)" and would name 5.6a and 5.6b as well.

## C03 — The new supplier is missing from the scope and supplier-contract sections

5.6a and 5.6b consume GL2AutomorphicRepresentationsAndTransfer R16.5.3 and R16.6.1 (lines 1368, 1397, and the Dependencies line of Layer 5), but that roadmap appears neither under "Consumed, not redefined" nor under "Exact supplier contracts", and the paragraph "From the other roadmap suppliers" (line 2111 on) still lists MetaplecticAutomorphicForms as §§6.17–6.20, 7.1, 7.10, 7.49 only, although 5.6b now uses its Layers 3–6. A reader who takes the contracts section as the complete list misses a supplier. Both cited sections exist on `main` and say what is used (R16.5.3: `L(s, π_f) = L_f(s + (k−1)/2)` in the unitary normalization; R16.6.1: the cuspidal class of a primitive newform, with conductor, weight and central character). One bullet under "Consumed, not redefined" and one clause in the contracts paragraph would do.

## C04 — 5.6a does not say how the Dirichlet character `χ₀^{−1}` twists `π_F`

The display of 5.6a (line 1373) uses `L(1/2, π_F ⊗ χ₀^{−1}η_t)` with `χ₀` a Dirichlet character. The supplier it cites for `π_F` records both conventions in play: R16.6.2 on `main` says the central character is `χ^{−1}` on finite units and `χ(p)` on a good uniformizer. Under the reading in which the twist has Dirichlet series `∑ a_F(n) χ₀(n)^{−1} η_t(n) n^{−s−(2k−1)/2}` the identity is Waldspurger's; under the inverse dictionary the twist would be by `χ₀`, a different representation whenever `χ` is not quadratic (its central character is `χ⁴`, not trivial). For `χ = 1` the two agree, so the Check of the section cannot tell them apart. One clause fixes it: say that `π_F ⊗ ν`, for a Dirichlet character `ν`, is the twist whose `L`-series away from the level and the conductor is `∑ a_F(n) ν(n) n^{−s−(2k−1)/2}`.

## N01 — Two letters carry two meanings in 4.8 and 4.9

In 4.8 `r` is the modulus of `ν`, while Layer 4's standing `r` is the conductor of `ψ`, and both occur in `h_{ψ,s} ⊗ ν` and in `S_0(Nr², χν²)`. In the Route of 4.9, `γ` is an automorphism of `ℂ` and, in "transforms with `χ(d) j(γ, z)^{2k+1}`", a matrix. A second letter in each place would remove the clash.

## N02 — `χ(t′/t)` in 5.6a is not explained

It is `χ(t′)χ(t)^{−1}`, which is defined because `t/t′ ∈ (ℚ_p^×)²` for `p ∣ N` forces `t` and `t′` to have the same prime factors among those of `N`, so `t′/t` is a unit at every `p ∣ N`. A half sentence would say so.

## Verified sound

| Statement | Instances and computed values | Result | Change |
|---|---|---|---|
| 4.8 twist: `f ⊗ ν ∈ M(Nr², χν²)` | `α_jγα_{j′}^{−1}` has lower row `(c, d − cj′/r)`, integral iff `j′ ≡ jd² (r)`; `c = r²c₀`, `4 ∣ c₀`: `(c/d′) = (c₀/d)`, `ε_{d′} = ε_d`; coefficient sum gives `ν(nd²)` | factor `χ(d)ν(d)²` | none |
| 4.8 Hecke relation, `p ∤ Nr` | three terms: `ν(p²n) = ν(p)²ν(n)`; `ν(p)²·ν(n)`; `ν(p)⁴ν(n/p²) = ν(p)²ν(n)` | `ν(p)²·ν(n)·b(n)` on both sides | none |
| 4.8 `V(t)`, `U(t)` level and character | `θ ∈ M(8,1)`, `t = 2`: `U(2)θ = θ(2z) ∈ M(8, χ₂)`; `t = 4`, `N = 16`: `U(4)θ = θ`, `χ₄ = 1`; `γ_j` lower row `(tc, d − cj′)`, `(tc/d′) = (t/d)(c/d)` needs `4t ∣ c` | as stated | none |
| 4.8 theta subspace | `{n : t ∣ sn²} = gℤ`, so `U(t)h_{ψ,s} = ψ(g)g·h_{ψ,sg²/t}`; `v_p(r²sg²/t) ≤ v_p(N/4)` prime by prime using `4t ∣ N`; Möbius sum over `e ∣ m`; `r′²e²s ∣ r²·N/4` | lands in the stated `S_0` | none |
| 4.8 Checks | `θ ⊗ 1₃`: removes `n ∈ 3ℤ`, i.e. `θ(9z)`, level `36`, `χ₉` trivial; `h_{χ₋₄,1} ⊗ χ₋₄ = h_{χ₋₄,1}`, `64·16 = 1024` | true | none |
| 4.9 membership criterion | weights `k+1`, `2k+1`; characters `χχ₋₄^{k+1}`, `χ²χ₋₄` from `j² = χ₋₄(d)(cz+d)`; `G/θ` has law `χ(d)j^{2k+1}`; `θ` has a zero at cusp `1/2` | criterion correct; needs `H` | none |
| 4.9 Checks | `ψ(2) = i` mod 5: `ψ(−1) = −1`; coefficient at `q⁴` is `2i + (−i)(−2) = 4i`; level `4·25 = 100` | true | none |
| 5.6a | `χ = 1`: `χ₀^{−1}η_t = η_{(−1)^k t}`, 5.6's twist; `5 ≢ 1`, `17 ≡ 1 (mod 8)`; local factors at `p ∣ N` agree for `t`, `t′`, so naive and automorphic `L`-values give the same identity | consistent with 5.6 | C04, N02 |
| 5.6b existence statement | `π′ ⊗ η_t = π_F ⊗ η_{−t}`; the theta lift of `π_F ⊗ η_{−t}` for `𝐞_t` is nonzero iff the central value is, lies in the packet of `π′`, is `𝐞_t`-generic everywhere | true as stated | C02 |
| 5.6b Check on 37a | `a₂, a₃, a₅, a₃₇ = −2, −3, −2, −1`; `χ₋₄(−37) = −1`, root number `+1`; `2∑_{n ≤ 400} a_nχ₋₄(n)n^{−1}e^{−2πn/√592} = 2.451389…` | `2.4514` confirmed | none |
| Consumer fit (RationalTwoTorsionTwoConverse §8.1) | `F_η ⊗ ψ^{−1}χ₋₄η_D = E ⊗ χ_{−σ}χ₋₄χ_D`: `σ = 1` gives `E^{D}`, `σ = −1` gives `E^{−D}`, both `E^{σD}` | 5.6a is the identity it uses | none |

- Downstream use: the even coefficient system of RationalTwoTorsionTwoConverse §8.1, 5 clauses: carrier and `T(p²)` → §§0.3–0.4, 1.1; existence of a form with `a(D₀) ≠ 0` → 5.6b with MetaplecticAutomorphicForms 7.49; restriction to the filter → 4.8; ratio identity → 5.6a; rational descent → 4.7, 4.8, 4.9.
- Earlier review: it accepted another pull request's head with no finding, so nothing was to be checked as repaired.
- Record against the merge base: 0 layers and 0 headings removed or retitled; the 6 changed lines are two Dependencies lines and three scope bullets, each extended; no item reduced.
- Cross-roadmap citations resolved on `main`: GL2AutomorphicRepresentationsAndTransfer R16.5.3, R16.6.1 (and R16.6.2 read for the character convention); MetaplecticAutomorphicForms Layer 3 (3.1–3.44), 7.49; ModularForms §8.1 (rational descent of cusp spaces with the diamond action, every weight `k ≥ 1`).
- Dependency check: `depcheck: 50 roadmaps, 198 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. No file changed outside the pull request's own folders.
- Automatic checks: all passed on this head, including the targeted build of `Suggested.lean`; the file is identical to the one at the merge base, so the elaboration, the signature comparison and the one-tactic probe were not repeated.
- Seeded sample: the targets that fall in changed text are 4.8 and 5.6a; their source locators are under Not verifiable. The other sampled targets lie in untouched text the change does not affect.
- Other open pull requests that change this roadmap: eight, all merging cleanly with this head; no id cited here is dropped by any.

Overlap check: read ModularForms, SiegelModularForms, ThetaSeries (main) and MetaplecticAutomorphicForms; twists, `U(t)`, `V(t)` and conjugation of holomorphic half-integral forms: this roadmap; Waldspurger's coefficient identity and the `Mp₂` packets: this roadmap (5.6 already owned the trivial-character case; MetaplecticAutomorphicForms owns the local theta correspondence and the weight-`1/2` Maass side); rational structure of integral-weight cusp spaces: ModularForms §8.1, consumed.

Source independence: changed passages only; 4 added passages (the Routes of 4.8 and 4.9, the statements of 5.6a and 5.6b) read; 0 could be compared with a source, since neither Waldspurger 1981 nor Shimura 1973 was readable; largest share Shimura 1973, about 16 of 62 locators; contents not compared (no layer added, removed or reordered).

Research link: the added sections supply the half-integral-weight inputs (Shimura 1973; Waldspurger 1981) that RationalTwoTorsionTwoConverse Layer 8 uses for the 2-converse theorem for elliptic curves with rational two-torsion (2026 preprint named in the pull request); the roadmap as a whole serves the LMFDB's half-integral-weight data. Rests on the README and the consumer's README.

## Not verifiable

- Waldspurger 1981: "Corollaire 2 and the end of its proof, pp. 483–484" (that (H2) is used only across square classes at `2`), "(H2), stated before Théorème 1, p. 378" and "Théorème 1, p. 378" in 5.6a–5.6b. No legal copy: the sources service found none and the author's page lists neither this paper nor the 1991 one.
- Shimura 1973, Lemma 3.6 (twists), cited in the Route of 4.8: the only copy found is behind the journal archive's paywall. The statement it is cited for was recomputed directly (first row of the table).

## Source issues

- none

## For the human reviewers

- **Not tested.** Shimura 1973 has the largest share of the README's locators (about 16 of 62) and Waldspurger 1981 carries both new Layer 5 sections; neither text could be read, so wording and locators in the added passages were not compared with them.
