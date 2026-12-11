# Review of LogCalabiYauPairs (pull request #4246 at 82a4d3a)

**Verdict:** accepted

**Summary.** Accepted: the 54 changed lines were checked and no finding arises. The rewritten route of §5.3, item 4, now gets `R¹f_*𝒪_Y = 0` from the two point-blowup composites of the common resolution instead of from `h¹(𝒪_Y) = g(C)`; every step was recomputed and every input is a cited section that states what is used or a Mathlib declaration present at the pin. Both format notes of the previous review are repaired. Two small corrections remain (the folder still has no `Suggested.lean`; three lines of the supplier lists still describe the earlier route), none blocking; the same questions as before are left for a human.

## C01 — The Lean statement of §8.3 is still a fenced block of the README, so nothing builds it

The folder holds `README.md` and `metadata.toml` only. The block under "Lean interfaces" was elaborated as a file at this head's pins: `sorry` is the only warning. The contributing guide allows prototypes embedded in the markdown, so this does not block; moving the block unchanged into `Suggested.lean`, with the bullets above it as the module docstring, would let the build keep it true as the libraries move.

## C02 — Three lines of the supplier lists still describe the earlier route of §5.3

The new route of item 4 no longer uses Stein factorisation, and it newly uses the cohomology of the projective line over a ring and the genus-zero curve criterion; the `*Needs:*` line of §5.3 was updated, but a reader of the lists is still sent to the old inputs. In the SchemeAndStackFoundations contract (lines 3787–3790): "§4.9 (Stein factorisation, §5.3 and §7.5; …)" should name §7.5 only; "§3.2 (`scheme_riemann_hurwitz`; §8.5)" should add the genus-zero criterion (`projectiveLine_characterisation`) for §5.3; and "§2.6 (coherent cohomology, relative Serre vanishing)" should add `projectiveSpace_cohomology` for §5.3. In the Dependencies of Layer 5 (line 1269), §4.9 is listed although no `*Needs:*` line of §§5.1–5.3 now cites it; drop it there.

## Previous findings

- C01 — not repaired: the folder holds `README.md` and `metadata.toml`; the theorem of §8.3 is a block of the README. Written again as C01.
- N01 — repaired: the sentence with the unclosed code span is gone; the new text reads "`f : Y → C` satisfying `f ∘ a = p ∘ b`", every span closed.
- N02 — repaired: §4.2 and the contract write `TauCeti.Toric.Fan.finiteFanScheme`; the Mathlib contract names "`RatFunc.Luroth.eq_adjoin_generator` and `RatFunc.Luroth.transcendental_generator`", the second for transcendence when the field is not the constants.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §5.3 item 4, route: `f` exists with `f ∘ a = p ∘ b` | fibre of `a` over a point; `g(C) ≥ 1` | Fibre a point or a tree of `ℙ¹`; nonconstant `ℙ¹ → C` gives `k(C) = k(s)`, genus `0 ≠ g(C)`; graph finite birational over normal `Y`. | agrees | none |
| §5.3 item 4, route: `R¹f_*𝒪_Y ≅ R¹p_*𝒪 = 0` | `Y = C × ℙ¹`; `Y` its blow-up at a point; `E × ℙ¹` | `Ra_*𝒪_W = 𝒪_Y`, `Rb_*𝒪_W = 𝒪`, so `Rf_*𝒪_Y = Rp_*𝒪`; `H¹(ℙ¹_A, 𝒪) = 0`. Blow-up fibre: two `ℙ¹` at a point, `h¹ = 0`. | agrees | none |
| §5.3 item 4, route: `H¹(F, 𝒪_F) = 0` | top-degree base change, fibres of dimension one | `R¹f_*𝒪_Y ⊗ k(c) ≅ H¹(F, 𝒪_F)` since `R² = 0`; left side `0`. | agrees | none |
| §5.3 item 4, route: contradiction and conclusion | cycle `Z` in a fibre, `n = 1` and `n ≥ 2`; then `g(C) = 0` | `h¹(𝒪_Z) = 1`, `h¹(𝒪_F) = 0`, surjection `0 → k` impossible; `C ≅ ℙ¹` (rational point over `k = k̄`), `Y` rational, `h¹(𝒪_Y) = 0`. | agrees | none |
| §5.3 item 4, negative control | `E × ℙ¹`, `D = E × {0, ∞}` | `R¹p_*𝒪 = 0` and `h¹(𝒪_F) = 0` hold, but components map onto `E`, lie in no fibre: no contradiction, `h¹(𝒪) = 1`. | agrees | none |
| Mathlib contract, Lüroth | `E = ⊥`; `E = K(X²)` | `E = ⊥`: generator `0`, `K⟮0⟯ = ⊥`, not transcendental; `E ≠ ⊥`: transcendental generator. Matches "transcendental when the field differs from the constants". | agrees | none |

The rows for statements the change does not touch stand as in the previous review, of `78e9b88`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.4 | yes, added by this pull request | yes | vanishing plurigenera give a birational map to `C × ℙ¹`, `C` smooth projective connected, over an algebraically closed field of any characteristic; the route no longer uses `h¹ = g(C)`, which §6.4 no longer states |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | yes, on main | yes | common resolution with both projections composites of point blow-ups; `π_*𝒪 = 𝒪`, `Rⁱπ_*𝒪 = 0` for a point blow-up; `H¹(𝒪) = 0` for a geometrically rational surface |
| §5.3 | NeronModelsAndSemistableAbelianVarietiesPartII §6.1 | yes, on main | yes | Castelnuovo–Zariski, unchanged |
| §5.3 | SchemeAndStackFoundations §2.2 | yes, on main | yes | Leray for the composites `f ∘ a` and `p ∘ b` |
| §5.3 | SchemeAndStackFoundations §2.5 | yes, on main | yes | vanishing above the dimension, for `H²` on a fibre |
| §5.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | `projectiveSpace_cohomology` over every ring `A`: `H¹(ℙ¹_A, 𝒪) = 0`; higher direct images computed on affines |
| §5.3 | SchemeAndStackFoundations §3.2 | yes, on main | yes | `projectiveLine_characterisation`: genus `0`, `H⁰ = k`, a rational point give `ℙ¹_k` |
| §5.3 | SchemeAndStackFoundations §2.20, §5.10 | yes, on main | yes | unchanged |
| §5.3 | JacobianChallenge §C.2 | yes, on main | yes | unchanged: finite projective complex computing cohomology after base change |
| §5.3 | AlgebraicCurves §3.5, §12E | yes, on main | yes | unchanged: `g(k(X)) = 0`; `h¹(𝒪)` equals the function-field genus |
| §4.2 | ShimuraCompactifications §0.16 | yes, on main | yes | only the library name in the citation changed |
| §4.2 | AnalyticToricGeometryPartII §0.1 | yes, on main, revised by this pull request | yes | over a field `k`: the divisors `D_i` are the closures of the ray generic points, and the divisor of the character `u ∈ M` has coefficient `⟨u, vᵢ⟩` at ray `i`; this covers the use in §4.2 (prime invariant divisors, order of `z^m` along `D_ρ`); the citation itself is unchanged |

- Source locators checked against the text: 1 in the changed passages (Liedtke, Theorem 4.4, as cited for ruledness; read in the previous review, unchanged).
- Library declarations opened at the pin: `RatFunc.Luroth.eq_adjoin_generator`, `RatFunc.Luroth.transcendental_generator` (`Mathlib/FieldTheory/RatFunc/Luroth.lean`); `TauCeti.Toric.Fan.finiteFanScheme` (`TauCeti/Geometry/Toric/Algebraic/BaseChange/Fan.lean`).
- Cross-roadmap citations resolved: 12 rows above; §§4.0 and 6.4 of the supplier read in full at this head.
- Dependency check: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; the changes outside the folder are the three supplier folders the pull request names.
- Automatic checks: one failed, the folder lacks `Suggested.lean`; real, weighed in C01 as before. No gap token in the README.
- Elaboration: no `.lean` file in the folder; the embedded block elaborated at this head's pins, `sorry` the only warning.
- Pull request text: title and description read against this head; the description of §6.4 (ruledness, first étale Betti number, its two inputs and two users) matches; nothing to correct.

Overlap check: read K3Surfaces, LogPluricanonicalForms, EllipticSurfacesAndUniruledness; nothing new shared. Enriques' ruledness theorem has one owner, NeronModelsAndSemistableAbelianVarietiesPartII §6.4.

Source independence: changed passages only: 2 passages compared with 1 source (Liedtke), none shared; largest share Hacking–Keel, 22 of about 113 locators, as in the previous review; the change adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and the anticanonical pairs of Friedman (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); §8.4 the classification of Mizuno (2024); Layer 10 the families of Mérindol (1982). Rests on the README's sources and the texts read.

## Not verifiable

- Looijenga 1981, Chapter I, (5.2) and (5.3); Looijenga 1982, appendix to Naruki; Kollár–Mori; Demazure II–IV; Sakai §4: as in the previous reviews, no legal copy; none of these locators changed.
- Mumford 1969, Bombieri–Mumford 1977, Kleiman and Bosch–Lütkebohmert–Raynaud, cited by NeronModelsAndSemistableAbelianVarietiesPartII §6.4: not read here; that folder has a review of its own.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The folder has no `Suggested.lean`; one theorem is stated in a Lean block of `README.md` (under "Lean interfaces"), which the contributing guide permits. Whether that suffices here is yours to decide; C01 asks for the file.
- **Licence.** The tables of §8.4 restate fans and multiplicities from Mizuno, Selecta Math. 30 (2024), Theorem 3.31 and Appendix A; the pull request's author is that paper's author.
- **Scope.** §7.7 states the Torelli theorems over an algebraically closed field of any characteristic; Gross–Hacking–Keel, Theorem 1.8, is over `ℂ`. The README gives its own route.
