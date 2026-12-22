# Review of LocalAnabelianGeometry (pull request #6684 at 81f52af)
**Verdict:** accepted

**Summary.** An incremental re-review of the 35 lines changed since `cc8988c`: accepted, with no finding, no small correction and no format note. The Frobenius paragraph of §2.2 now cites Hoshi 2021, Def. 3.8 and Prop. 3.9, for the criterion, and the citation was read at its locator and supports the sentence; the over-strong clause "All `ℓ ≠ p` are needed" is gone, which settles the one small correction of the previous review. The remaining changed lines (the outer-automorphism example of Layer 6 and its references) are `main`'s own text, brought in by a merge. Nothing is left for a human to decide.

## Previous findings

- The previous report (of `cc8988c`) had no finding.
- C01 — repaired: the sentence now opens "No finite set `S` of primes `ℓ ≠ p` suffices: for a prime `r ∉ S ∪ {p}` …", which is what the argument after it proves.
- Its question for the author (a locator for the criterion) is answered: §2.2 cites Hoshi 2021, Def. 3.8 and Prop. 3.9, and the reference entry lists both.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.2, "this is the condition that `σ` acts on `I_K/P_K` by `q`" | `K = ℚ_5`, tame generator `τ` with `τ(π^{1/n}) = ζ π^{1/n}`, `φ` a Frobenius lift fixing `π^{1/n}` | `φ τ φ⁻¹ (π^{1/n}) = φ(ζ) π^{1/n} = ζ^5 π^{1/n}`: conjugation is `χ^{(ℓ)}` on each `ℤ_ℓ(1)`, so "acts by `q`" is `χ^{(ℓ)}(σ) = q` for all `ℓ ≠ p` | holds | none |
| §2.2, "which is how Hoshi 2021, Def. 3.8 and Prop. 3.9, recover the Frobenius element of `G_K/I_K`" | the article at its locators, printed p. 21 | Def. 3.8: `Frob(G)` is the unique element of `G/I(G)` acting on `I(G)/P(G)` by `p(G)^{f(G)}`; Prop. 3.9: `Frob_k = Frob(G_k)`; both rest on Lem. 1.5(iii) | the source says what is cited | none |
| §2.2, "No finite set `S` of primes `ℓ ≠ p` suffices" | `S = {2}`, `q = 5`, `r = 3` | closure of `5^ℤ` in `ℤ_2^×` is `1 + 4ℤ_2`, pro-`2`, `3`-part trivial; the factor `ℤ_3` of `Ẑ` maps to `1`; `Frob^{1+n}`, `0 ≠ n ∈ ℤ_3`, passes the test on `S` | holds, and agrees with the Check | none |
| Lean `isArithFrobeniusLift_iff_forall_localCyclotomicCharacter` (untouched, cited by the changed paragraph) | elaborated at this head | binders `p`, `K`, `hK` present; `ℓ ≠ p`; conclusion `(χ_ℓ σ : ℤ_[ℓ]) = Nat.card 𝓀[K]` | same generality as the README | none |

The rows for the untouched statements stand as in the previous review, of `cc8988c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ClassFieldTheory Layer 7 (`artinMap_congr`) | yes, on main: "Layer 7: the absolute local Artin map, its normalizations, and conductors" | yes: naturality of the Artin map; `artinMap_congr` is in the pinned Tau Ceti (`TauCeti/NumberTheory/ClassFieldTheory/Local/ArtinMap.lean`) | line unchanged since `cc8988c` |
| 2.2 | FilteredLocalGaloisGroups Layer 0 | yes, on main: "Layer 0: the closed derived series and solvable quotients" | yes: solvable quotients and `G^1 = G^ab` | line unchanged since `cc8988c` |

- Source locators checked against the text: 3. Hoshi 2021, Def. 3.8 and Prop. 3.9 (with Lem. 1.5(iii) and Lem. 3.7 behind them), read in the published article, Publ. Math. Besançon 2021, p. 21, from the publisher's open archive (CC BY 4.0); and, for the seeded sample's §2.2, `hyeon2025` line 407 (Prop. 3.2) and `mochizuki1997` line 88 (Prop. 1.1), both the statements cited. The other sampled sections lie in no changed passage.
- Library declarations opened at the pin: `TauCeti.IsArithFrobeniusLift` and `isArithFrobeniusLift_iff` (`TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`), `artinMap_congr` (`TauCeti/NumberTheory/ClassFieldTheory/Local/ArtinMap.lean`); `IsArithFrobeniusLift.coe_localCyclotomicCharacter` is used at the pin under that name.
- Cross-roadmap citations resolved: 2 (table above).
- Record against the merge base `784cd2c`: 7 layers, none removed, retitled or added; no heading and no declaration removed. The Layer 6 example and the reference entries for Hoshi–Nishio, the NSW errata and Ishii are identical to `main` and are not this pull request's change.
- Fingerprint changes: §2.2 recorded `strengthened` (a new target: right); the References unit recorded `editorial` (two locators added to an existing entry, no statement changed: right). The check reads both as recorded.
- Dependency check: `depcheck: 73 roadmaps, 262 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. Supplier-citation signs: 0 problems. All automatic checks passed; no change outside the folders the pull request owns.
- Elaboration of `TauCetiRoadmap/LocalAnabelianGeometry/Suggested.lean`: 11 warnings, all `declaration uses sorry`; no error. The file is unchanged since `cc8988c`.
- Pull request text: the description states the §2.2 criterion, its Lean name, the Check and the fingerprint record; all agree with this head.
- Filed text: none found.

Overlap check: read FilteredLocalGaloisGroups, LocalAnabelianGeometryPartII, FieldOfNorms, DecompositionGroupsOfNumberFields; nothing shared. The Frobenius criterion is stated only here, and DecompositionGroupsOfNumberFields §4.2 cites it as LocalAnabelianGeometry §2.2. The one other open pull request that changes this roadmap merges cleanly with this head.

Source independence: 2 passages compared with 1 source (changed passages only: the tame-inertia sentence of §2.2 and the reference entry, against Hoshi 2021, Lem. 1.5, Lem. 3.7, Def. 3.8, Prop. 3.9), none shared; largest share of the README's locators is `hyeon2025`; contents not compared, since the change adds, removes and reorders no layer.

Research link: Mochizuki's theorem on `p`-adic local fields (Mochizuki, 1997) and its `m`-step solvable form (Hyeon, 2025), which the README states as its headline theorems; the added criterion is the local input of the Neukirch–Uchida correspondence of primes in DecompositionGroupsOfNumberFields §4.2. Rests on the README and both cached sources.

Scope: mainstream mathematics — the change adds one target, the characterisation of Frobenius lifts by the cyclotomic characters away from `p`, the converse of a theorem of the pinned library, derived in the text from two pinned declarations; headline sources Mochizuki, Internat. J. Math. 8 (1997), and Hyeon, J. London Math. Soc. 112 (2025), venues as the README gives them, texts read from the author's page and arXiv v4.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
