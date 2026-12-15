# Review of LocallyAnalyticDistributions (pull request #6292 at 068d180)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `c50442c`. The change adds AdicSpacesPartIV F1.17–F1.18 (weak formal schemes and their dagger generic fibres) to the two *Needs:* lines of §0.CR.6.6; both sections exist at this head, are stated over every complete discrete valuation ring, and state what §0.CR.6.6 uses (weak formal spectra, étale maps, weak formal opens, dagger generic fibres and tubes). The supply direction is clean and `Suggested.lean` elaborates. Accepted with two small corrections, neither blocking: the one of the previous review, which this head does not repair (Layer 0's Dependencies and the supplier contracts do not name the new sections), and a remark on untouched text. There are no format notes and nothing is left for a human to decide.

## C01 — Layer 0's Dependencies and the AdicSpacesPartIV row of the supplier contracts still name only F1.5, F1.7 and F1.11

A reader of the dependency list or of the supplier contracts does not learn that §0.CR.6.6 now consumes AdicSpacesPartIV F1.17–F1.18; only the two *Needs:* lines say so. The Dependencies of Layer 0 (line 681) read "AdicSpacesPartIV F1.5, F1.7 and F1.11 (weak completions, dagger spaces and tube finiteness)", and the first row of the table under "From TauCetiRoadmap.AdicSpacesPartIV and TauCetiRoadmap.CrystallineCohomology" (line 2596) names the same three sections. The pull request's description says under Bookkeeping that "Dependencies, Scope sections and supplier contracts name the new sections", which does not hold for this roadmap. This was C01 of the previous review; the folder is unchanged since, so it is not repaired.

The smallest change: add "F1.17–F1.18 (weak formal schemes and their dagger generic fibres)" to the Dependencies of Layer 0, and in the table row add F1.17 and F1.18 to "Supplied by" with their titles (*Weak formal schemes, their reductions and their completions*; *The dagger generic fibre of a weak formal scheme*) under "Named supplier targets".

## C02 — Untouched text: README.md, §0.CR.6.6, nonproper finite-piece comparison (line 353): "separated" is used of a weak formal scheme and defined nowhere

The hypothesis reads "a quasi-compact separated strictly semistable weak formal O_K-scheme". AdicSpacesPartIV F1.17, which the *Needs:* line now cites for weak formal schemes, defines flat, equidimensional, étale, open subschemes and closed immersions, but not separated morphisms or fibre products, and no other cited section does. The intended meaning is clear and the two natural readings agree (the special fibre `𝔘_k` is a separated `k`-scheme; equivalently every reduction `𝔘_m` is separated, since `𝔘_m` and `𝔘_k` have the same underlying space and a nilpotent thickening does not change separatedness). A clause "that is, with separated special fibre" would settle it. This is for a separate pull request; it does not affect this change.

## Verified sound

Adversarial table. The diff changes no statement, so the rows cover the statements the changed text cites (F1.17, F1.18), the two §0.CR.6.6 targets whose *Needs:* lines changed (through their Checks), and the four headline theorems of `Suggested.lean`.

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| AdicSpacesPartIV F1.17, weakly complete localisation | `A = O_K⟨X⟩†`, `f = X` | `X(1 − πT) = X − πXT = X − π` in `A_X^†`, `1 − πT` a unit (π in Jacobson radical); under `A[1/X] → K`, `X ↦ π`, image `0` | Check true; tells `A_f^†` from `A[1/f]` | none |
| F1.17, degenerate and closed immersion | `Spwf(O_K)`; `Spwf(k) → Spwf(O_K)` | `Spec(O_K/π)` one point, ring `O_K`; one-point homeomorphism, `O_K → k` has kernel `(π) ≠ 0` | true | none |
| F1.17, generality against the use | §0.CR.6.6: `K` mixed characteristic, discretely valued | F1.17 is over every complete DVR; the chart `O_K⟨x_1,…,x_n⟩†/(x_1⋯x_r − π)` is weakly complete finitely generated | covers the use | none |
| AdicSpacesPartIV F1.18, dagger generic fibre | `O_K⟨X,Y⟩†/(XY − π)`; `Spwf(k)`; `Spwf(O_K⟨X⟩†)` | `|X| ≤ 1`, `|Y| = |π|/|X| ≤ 1` gives `|π| ≤ |X| ≤ 1`; `k ⊗ K = 0`, empty; closed disc, tube of 0 is `{|X| < 1}` | true | none |
| §0.CR.6.6 nonproper finite-piece comparison, good reduction | `𝔘 = Spwf(O_K⟨x⟩†)`, `Y = A¹_k` | `H¹_rig(A¹_k) = 0`; dagger disc `H¹_dR = 0` (primitive of `Σ a_n x^n` has `|a_n/(n+1)| ≤ (n+1)|a_n|`, still overconvergent) | 0 = 0 | none |
| same, chart `xy = π` | `Y = {xy = 0}`, generic fibre `{|π| ≤ |x| ≤ 1}` (F1.18 Check) | log rigid side `K₀·dlog x`, so dimension 1 after `⊗K`; dagger annulus `H¹ = K·dx/x`, dimension 1 | 1 = 1 | none |
| same, restriction to `x` invertible | `D(x̄) ⊂ Spwf(O_K⟨x⟩†)` | F1.17 (d): open is `Spwf(A_x^†)`; F1.18 (c): generic fibre `{|x| = 1}`, `H¹ = K·dlog x`; source `H¹ = 0` | map `0 → K·dlog x`, not surjective, as the Check says | none |
| §0.CR.6.6 HK of Stein curves, `A¹_K` | `U_m = {|T| ≤ |π|^(−m)}`, `z_m = π^m T` | `z_(m+1) = π^(m+1) T = π z_m`; on `U_m`, `|z_(m+1)| ≤ |π| < 1`; `lim` of zero groups is 0 | true; models are F1.17 spectra | none |
| `naHahnBanach` | `U = 0`; `U = V` | `ℓ = 0` extends by `0`, norms `0 = 0`; `ℓ' = ℓ` | true | none |
| `naFrechet_openMapping` | `f = id`; `V = W = 0` | identity is open; a map of zero spaces is open | true | none |
| `tendsto_spectral_fixed_polynomial_gauss` | `n = 0`, `P = 1` | resultant of `1` with any polynomial is `1` on both sides; difference `0` | limit 0 | none |
| `tateAlgebra_isCompactOperator` | `d = 0`; `d = 1`, `X ↦ p` into `B = K = ℚ_p` | source `K`, finite rank; image of unit ball `{Σ a_n p^n}` lies in `ℤ_p`, compact | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.CR.6.6 Nonproper finite-piece HK comparison | CrystallineCohomology §CR.6.5 (*Log rigid Hyodo–Kato cohomology*; *Proper log rigid and crystalline Hyodo–Kato cohomology*) | yes | yes | unchanged citation |
| §0.CR.6.6 Nonproper finite-piece HK comparison | CrystallineCohomology §CR.6.2 (*Uniformizer-dependent Hyodo–Kato maps*) | yes | yes, proper case only, as cited | unchanged citation |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.5 (*The Monsky–Washnitzer weak completion*) | yes | yes | unchanged, rewrapped |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.7 (*Dagger spaces*) | yes | yes | unchanged, rewrapped |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.11 (*Finiteness of de Rham cohomology of tubes …*) | yes | yes | unchanged, rewrapped |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.17 | yes (added by this pull request) | yes: `Spwf`, étale maps, open subschemes, completion, any complete DVR; "separated" not defined there (C02) | new |
| §0.CR.6.6 Nonproper finite-piece HK comparison | AdicSpacesPartIV F1.18 | yes (added by this pull request) | yes: dagger generic fibre, specialisation, tubes, opens | new |
| §0.CR.6.6 HK cohomology of Stein curves | CrystallineCohomology §CR.6.5 (both labels) | yes | yes | unchanged citation |
| §0.CR.6.6 HK cohomology of Stein curves | AdicSpacesPartIV F1.5, F1.7, F1.11 | yes | yes | unchanged, rewrapped |
| §0.CR.6.6 HK cohomology of Stein curves | AdicSpacesPartIV F1.17–F1.18 | yes | yes: weak formal schemes need not be quasi-compact; `Spwf(O_K⟨z_m⟩†)` and its generic fibre | new |

- Previous review: C01 not repaired (the folder's text is identical to the head it read; AdicSpacesPartIV is also unchanged since that head).
- Source locators: the change adds none. The seeded sample's fifteen targets all lie outside the changed and affected text and were not re-checked in this review of the change; the Grosse-Klönne locators of the two targets were not reopened this round.
- Cross-roadmap citations resolved at this head: 10 rows above; F1.17 and F1.18 read in full in `TauCetiRoadmap/AdicSpacesPartIV/README.md`.
- Record: 0 headings removed, added or retitled; no layer or item removed; `Suggested.lean` unchanged, so the module docstring's notes on what is not statable stand.
- Dependency check: `depcheck: 27 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIV and CrystallineCohomology are on main.
- Elaboration of `Suggested.lean`: exit 0, four `declaration uses sorry` warnings (lines 61, 72, 116, 130), nothing else; the elaborated types of its 8 declarations show no dropped binder.
- Automatic checks: all passed. Nothing changes outside the folders the pull request owns. The one other open pull request that changes this roadmap merges cleanly with this head.
- Pull request text: the description's sentence that LocallyAnalyticDistributions §0.CR.6.6 now cites AdicSpacesPartIV F1.17–F1.18 agrees with the head; the Bookkeeping sentence is the subject of C01.

Downstream use: not repeated (a review of the change; the change alters no statement).

Overlap check: read CompactOperators, PadicFunctionalAnalysis, RestrictedPowerSeries; nothing shared with the change. Weak formal schemes and dagger generic fibres, which the change consumes, are owned by AdicSpacesPartIV (F1.17–F1.18).

Source independence: changed passages only; 2 passages compared (the two added clauses, a citation with a seven-word gloss), with 0 sources: they carry no source wording. Largest share of the README's source mentions: Amice and Colmez (69 and 58 name occurrences among 152 "Source" lines). Contents not compared: no layer added, removed or reordered.

Research link: by the README, Layers 1–4 (Amice transform, Amice–Vélu–Vishik, Mellin transform, Coleman's finite-slope theory in families) serve non-ordinary p-adic L-functions and eigenvarieties; §0.CR.6.6 gives the Hyodo–Kato comparisons for Stein curves that Colmez–Dospinescu–Nizioł (arXiv:1801.06686) use, after Grosse-Klönne (arXiv:1408.3346). Rests on the README.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
