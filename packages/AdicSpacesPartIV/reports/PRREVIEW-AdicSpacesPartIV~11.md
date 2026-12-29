# Review of AdicSpacesPartIV (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 88 changed lines since `c622521`. I checked the supplier addition §F1.19 (clauses (a)–(c), their routes and Checks), the nine Tau Ceti and two Mathlib declarations it cites (elaborated at the pins), the record against the merge base, overlap with other open pull requests, and the description. Accepted with no finding: each clause of (a)–(c) is true as stated and proved by its route, tested at `p = 0`, at `p = 1` and with a negative control for each hypothesis. There are three small corrections and three format notes, none blocking; the main correction is that the CrystalsAndSyntomicWindowsPartIII pull request adds a different §F1.19 here, defining the same notions for `C = ℤ`, and nothing is left for a human to decide.

## C01 — The CrystalsAndSyntomicWindowsPartIII pull request (#9802) adds another §F1.19 here, which defines the same notions for `C = ℤ`; the second to merge renumbers its addition and its citations

The second pull request to merge has to renumber its section and every citation of it. Unless it then takes the notions from the other section, the README defines them twice. At its head, #9802 appends `### F1.19 algebraic and weakly complete Čech cochains on projective schemes over dagger-finite rings` after §F1.18, at line 6444 of `TauCetiRoadmap/AdicSpacesPartIV/README.md`, and the two heads conflict there. Its statement paragraph defines linear growth with `ℤ`-combinations, sums, weak completeness at `p`, the dagger ring `A†` inside `∏ₙ A/pⁿA` and rings dagger-finite at `p`. Those are the case `C = ℤ` of the definitions here, and its route proves that case of most of (a) and (b).

The merge order puts AbelianDualityAndLiftingPartII before CrystalsAndSyntomicWindowsPartIII. At #9802's head, CrystalsAndSyntomicWindowsPartIII also cites this section as the one "on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1" (its README, lines 65–67). So this pull request goes first, and #9802 renumbers its section to F1.20 and can take the notions from this one. On that order nothing in this folder changes. However, the description's merge-order paragraph lists #9802 among the pull requests whose AdicSpacesPartIV numbering this one needs first. Every citation of AdicSpacesPartIV §F1.19 in this pull request means its own section, so that entry has the order backwards.

## C02 — The description's Validation paragraph says the diff has no path outside the roadmap folder; it changes five files in the four supplier folders, this README among them

A reader of that paragraph alone concludes that the pull request touches only AbelianDualityAndLiftingPartII. Its clause reports that the check of changes outside the new roadmap's folder (the rule that a pull request edits no other folder except to add a section to a supplier it cites) found no changed path at all. Outside `TauCetiRoadmap/AbelianDualityAndLiftingPartII/`, the diff against `main` changes five files: `README.md` and `Suggested.lean` of AbelianSchemesAndArithmeticModuli, and the READMEs of AdicSpacesPartIV, PadicDifferentialEquationsAndRigidCohomology and SchemeAndStackFoundations. The "Supplier additions" paragraph just above says so. Correct wording would be: "outside the roadmap's folder the diff changes only the supplier folders named above (five files)". Everything else the description says of this folder agrees with the head: one new section at the end of a layer, cited from the new roadmap, and nothing else in the folder changed.

## C03 — Untouched text: three lists of PerfectoidSpaces sections in `README.md` give a section sign only to the first id or to none (lines 1590, 2652 and 2654)

Carried over from the earlier report; this pull request does not touch these lines. The lists are "PerfectoidSpaces P1.10 and P2.10" on the *Needs:* line at line 1590, and "PerfectoidSpaces P1.10, P2.9–P2.10 and P3.17a.1–P3.17b" and "PerfectoidSpaces P1.1, P1.30–P1.31 and P3.17a.1–P3.17a.4" in Layer R5's Dependencies. They leave the tools that build the merge order unsure whose the later ids are. No section of this roadmap has such a number today, so no edge is lost yet. For a separate pull request: "PerfectoidSpaces §§P1.10 and P2.10", and likewise for the other two.

## N01 — Two Mathlib names on the *Needs:* line (line 6518): one is deprecated at the pin, and the route uses a third result it does not name

At the pinned Mathlib, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` is deprecated in favour of `Submodule.eq_bot_of_le_smul_of_le_jacobson` (Mathlib/RingTheory/Nakayama.lean). The route also uses Krull's intersection theorem without naming it, in "Ideals of `B†` are closed" (line 6498). Mathlib's `IsHausdorff.of_le_jacobson` (Mathlib/RingTheory/AdicCompletion/Noetherian.lean) states it, and could go on the line.

## N02 — `## Downstream consumers` does not name the roadmaps that use §F1.19

AbelianDualityAndLiftingPartII uses §F1.19 in this pull request, and so do CrystalsAndSyntomicWindows and CrystalsAndSyntomicWindowsPartIII at their open heads. A sentence there would tell a reader of this roadmap who relies on the section, for example: "AbelianDualityAndLiftingPartII §1.1 uses §F1.19 (a) and (b)."

## N03 — The route lists "functoriality" among the clauses of (a) that Tau Ceti covers (line 6489), and (a) states no such clause

Functoriality follows from the extension property of (a) in one line, and AbelianDualityAndLiftingPartII §1.1(ii) cites "§F1.19(a)" for it. The clause "in particular `W` is functorial in `(A, C)`" in (a) would match the route and the citation. Alternatively, drop the word from the route.

## Questions for the author

- Is the relative notion Monsky and Washnitzer's weak completeness of an algebra over a ring with respect to an ideal, taken at the ideal `pA` (MW68 §1)? If so, a locator would tie the definitions of §F1.19 to the literature the README already cites. I could not read MW68. Van der Put states only the simplified notion of a weakly complete finitely generated algebra over a complete discrete valuation ring (vdP (2.1), p. 35), so his paper does not settle the question.

## Previous findings

- The earlier report reviewed another pull request, #9802, at 5628443, and had no finding. Its C01 (on #9802's description) and its N01–N03 concern #9802's own §F1.19, which this head does not contain. Its C02 (the PerfectoidSpaces lists in untouched text) is not repaired: it is C03 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Definitions of linear growth over `C`, sums, weak completeness and `W` | `A = C = ℤ`, `p = 2`, sequence `0,1,0,1,…`; `p = 0`; `p = 1` | sum `2+8+32+⋯ = −2/3 ∈ ℤ_2∖ℤ`; `p = 0`: sum `x_0`, `W ≅ A`; `p = 1`: `⋂1ⁿA = A`, so only `A = 0` | determine the intended objects | none |
| `W` is a subring of `∏ₙ A/pⁿA` | Cauchy product of sequences with sets `s`, `t` | term `k` is a product of ≤ `k+2` elements; with `s′ = s ∪ t ∪` pairwise products, ≤ `k+1` | holds | none |
| (a) `W/pⁿW ≅ A/pⁿA` | `A = ℤ`, `p = 2`; `p = 0` with `n = 0, 1` | `ℤ_2/2ⁿ = ℤ/2ⁿ`; `p = 0`: `W/W = 0 = A/A`, and `W = A` for `n ≥ 1`; the kernel is `pⁿW` by shifting the sequence | holds | none |
| (a) `W` is weakly complete over the image of `C` | sequence in `W` with set `s`, each element a sum over a set `tᵢ` | a product of ≤ `N+1` sums has `p^m`-coefficient using ≤ `m+N+1` elements of `∪tᵢ`, hence ≤ `M+1` at `p^M` | holds | none |
| (a) unique extension to `W` | `ℤ → ℤ_p`; the target `ℤ_(5)` | extension is the identity of `ℤ† = ℤ_p`; no ring map `ℤ_5 → ℤ_(5)`: `6` is a square in `ℤ_5`, not in `ℚ` | holds; hypothesis on the target needed | none |
| (a) `p` regular on `W` if regular on `A` | `A = ℤ`, `p = 2`; `A = ℤ/4` | `ℤ_2` has no `2`-torsion; `ℤ/4`: `W = ℤ/4`, `2` a zero divisor on both, consistent with the stated direction | holds | none |
| (a) `1 − pa` is a unit | `ℤ_p`; `ℤ_(p)` | `(1−pa)(1+⋯+p^(n−1)a^(n−1)) = 1−pⁿaⁿ`; `ℤ_(p)` has these units but is not weakly complete; the converse is not claimed | holds | none |
| (a) integral clause | `ℤ_p[√p]`, `ℤ_p[ε]`; `ℤ_p[T]`; `ℚ_p` | finite ones weakly complete; `ℤ_p[T]` separated but `1−pT` not a unit (integrality needed); `ℚ_p` excluded, `⋂pⁿB = B` | holds | none |
| (b) `B† = (B⊗ℤ_p)†`, Noetherian, `B̂` faithfully flat over it | `B = ℤ`, `ℤ[t]`; `p = 6` | `ℤ† = ℤ_p`; `ℤ[t]† = ℤ_p⟨t⟩†`, digit parts of degree ≤ `c(n+1)`; `ℤ_6 = ℤ_2×ℤ_3` is no DVR, so "prime" needed | holds | none |
| (b) quotients are weakly complete; `R′†` dagger-finite | `ℤ/p²`; `ℤ[t]†/(t−p)`; `R = ℤ_p` with `R′ = ℤ_p[t]` or `ℚ_p` | `ℤ/p²`: `p²=0`, sums exist; `ℤ_p`; `R′† = ℤ_p⟨t⟩†`; `ℚ_p† = 0`, a quotient of `ℤ†` | holds | none |
| (c) `k` a domain implies `R` a domain | `ℤ_p`; `ℤ/p²` at `p` | `ℤ_p` over `𝔽_p` holds; `ℤ/p²`: `k = 𝔽_p` a domain, `R` not, but `p` is a zero divisor there: regularity needed | holds | none |
| (c) free flat modules lift | `R = ℤ_p⟨t⟩†`, `k = 𝔽_p[t]`, a PID | finite flat ⇒ projective (Noetherian); a basis mod `p` lifts, onto by Nakayama; split kernel `K = pK` ⇒ `K = 0` | holds | none |
| Checks of §F1.19 | `Σ p^(k²)` in `ℤ_(p)`; `p = 2` with `a = 2`; `p = 0, 1` | digits non-periodic, so not rational; `1−2·2 = −3`, not a unit; `2/(1−4) = −2/3` | all four true | none |
| Comparison with `TauCeti.Dagger.weakCompletion` (`O = C`, `π = p`) | `A` generated over `C` by `x`, `s` the monomials of degree ≤ `c` | degree ≤ `c(j+1)` ⇔ product of ≤ `j+1` elements of `s`; conversely degree ≤ `D(n+1)`; Tau Ceti uses `c : ℕ` | holds | none |
| C01: #9802's §F1.19 definitions against these at `C = ℤ` | the head of #9802, its README line 6444 | same linear growth (`ℤ`-combinations, ≤ `n+1` factors), same sums, same `A†` in `∏ₙA/pⁿA`, same dagger-finite rings | identical notions, stated twice | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F1.19 | (no other roadmap on its *Needs:* line) | — | — | it cites §F1.5 of this roadmap, and Tau Ceti and Mathlib, all opened at the pins |

- Downstream use: AbelianDualityAndLiftingPartII §1.1(ii)–(iii), 3 clauses: the functoriality of `W` and the bijectivity of `A → W` for weakly complete `A` → §F1.19(a), extension property; `W` over `C = A` is the completion → the definition (`s = {1}`); dagger-finite rings are Noetherian and weakly complete, and `R′†` is dagger-finite (`p` prime) → §F1.19(b).
- Downstream use: CrystalsAndSyntomicWindows at #9840 ("From TauCetiRoadmap.AdicSpacesPartIV") and CrystalsAndSyntomicWindowsPartIII at #9802 (clauses (a)–(c)): every clause they list → §F1.19 (a), (b) or (c) as stated.
- Library declarations opened and elaborated with `#check` at the pins, 12: Tau Ceti `TauCeti.Dagger.weakCompletion`, `.quotientPowEquiv`, `.isHausdorff`, `.algHom_ext` (WeakCompletion/Basic.lean, Quotient.lean), `.map` (Map.lean), `.isUnit_one_sub_algebraMap_mul`, `.algebraMap_mem_jacobson` (Jacobson.lean), `.isNoetherianRing` (Noetherian.lean, unit ball of a complete ultrametric field with Noetherian unit ball), `.faithfullyFlat_piAdicCompletion` (FaithfullyFlat.lean); Mathlib `Module.Flat.projective_of_finitePresentation`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` (deprecated, N01), `IsHausdorff.of_le_jacobson`.
- Record kept: against the merge base `c622521`, the folder has 88 insertions in one hunk and no deletions. No heading, layer, item or Lean declaration is removed or renumbered, and no fingerprint of an existing unit changes. §F1.19 is the next free id after §F1.18, at the end of Layer F1 before its Examples. `metadata.toml` is unchanged, with `core = true`.
- Automatic checks at this head: the dependency check gives `depcheck: 170 roadmaps, 1174 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The section check gives `sections: 0 finding(s) against c6225219a4ac`. The supplier-gap check finds no gap. My run of the gate also lists the files of AbelianDualityAndLiftingPartII as outside the folder; that folder is this pull request's own.
- Elaboration: `lake env lean` of `TauCetiRoadmap/AdicSpacesPartIV/Suggested.lean` exits 0 with 43 warnings, each `declaration uses sorry`. The pull request does not change the file, and §F1.19 adds no declaration, as is usual for the recent sections of Layer F1.
- Seeded sample: none of its fourteen targets lies in §F1.19 or depends on it. They are untouched, unaffected text and were not re-checked against their sources. §F1.19 has no source locator.
- Overlap check: read AdicSpacesPartII, AdicEtaleGeometry and AdicSpacesPartIII, the closest roadmaps: none treats weak completeness. Read #9802's AdicSpacesPartIV §F1.19, which shares the definitions (C01; owner AdicSpacesPartIV either way). CrystalsAndSyntomicWindows at #9840, CrystalsAndSyntomicWindowsPartIII at #9802 and PadicDifferentialEquationsAndRigidCohomologyPartII on main cite this section or Tau Ceti and own nothing shared.
- Filed text: none found.

Source independence: changed passages only. I compared 3 passages (the definitions paragraph, the route of (a), the Checks) with 2 sources: vdP §§1–2 (vdP lines 105–135) and the docstrings of the Tau Ceti WeakCompletion files cited. Nothing is shared beyond standard names. The change adds no locator. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer F1 is Grosse-Klönne's dagger geometry (J. reine angew. Math. 519 (2000); Duke Math. J. 113 (2002)) with Monsky–Washnitzer weak completion (Ann. of Math. 88 (1968)). §F1.19 serves AbelianDualityAndLiftingPartII §1.1 and the CrystalsAndSyntomicWindows roadmaps, toward function-field Birch–Swinnerton-Dyer (DivisorClassesOnSurfacesOverFiniteFields). This rests on the README and the consumer READMEs.

Scope: mainstream mathematics — §F1.19 extends §F1.5's Monsky–Washnitzer weak completion (van der Put, Mém. Soc. Math. France 23 (1986), venue read on Numdam) to subrings, its clauses derived in its route. The headline sources are unchanged: Grosse-Klönne, J. reine angew. Math. 519 (2000), verified on arXiv. A maintainer ruled the pull request in scope.

## Not verifiable

- MW68, Monsky–Washnitzer, Formal cohomology I: not in the sources cache, and not looked for elsewhere, since §F1.19 cites no locator in it. Only the question to the author rests on it.

Automatic checks set aside as false positives: the check that every backticked name the README presents as this roadmap's own is declared in `Suggested.lean` flagged four names in §F1.19. They are `TauCeti.Dagger.weakCompletion.algHom_ext`, `.algebraMap_mem_jacobson`, `.faithfullyFlat_piAdicCompletion` and `.isUnit_one_sub_algebraMap_mul`: Tau Ceti declarations at the pin (WeakCompletion/Quotient.lean, Jacobson.lean, FaithfullyFlat.lean), which elaborate with `#check`, not names of this roadmap.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
