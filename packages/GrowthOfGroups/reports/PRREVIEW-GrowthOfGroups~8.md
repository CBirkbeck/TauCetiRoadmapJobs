# Review of GrowthOfGroups (pull request #6804 at 78d08c8)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is correct. §1.3 now takes the limit defining the growth rate from EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 and states the comparison `Real.log P.growthRate = v` as its own target, which was recomputed and holds; `Suggested.lean` elaborates with `sorry` as its only warning. Both earlier small corrections are repaired; one format note is carried, not blocking. One point stays with the human reviewers: the main source could not be read.

## N01 — cannon84 is still cited without a place in the paper

§3.4 has "Cannon" in its first item (line 382) and "cannon84" in the sketch (line 396); the reference gives the pages of the whole article. A theorem or section number would let a reader find the finiteness of cones.

## Previous findings

- R01 — repaired: "The limit is that of EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 in exponential form … Prove the comparison `Real.log P.growthRate = v` (`log_growthRate`)"; the section is on the needs line, in the Dependencies, the scope and the supplier contracts.
- C01 — repaired: "A statement that would build on §1.3 and is not made here: a group of subexponential growth is amenable. It belongs with Følner sets." No roadmap is named for it.
- C02 — repaired: the description now says the section check reports the citations of CoarseGeometryOfGroupsDictionary and EntropySpeedAndLiouvillePropertyOfRandomWalks, "on `main` but not on the branch", and its "Depends on" paragraph names the latter's §3.2.
- N01 — not repaired: cannon84 has no locator; N01 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | EntropySpeedAndLiouvillePropertyOfRandomWalks §3.2 | main | yes: for a finite generating family `log |B(n)| / n → v`, with `v` the infimum over `n ≥ 1`; first clause of `avezEntropy_le_walkSpeed_mul_growthExponent` under `[Finite ι]` | its `growth` is `{g | P.wordLength g ≤ n}.ncard`, the same function; the clause is free of the step law, and the point mass at `1` meets the theorem's hypotheses (probability measure, word length integrable with integral `0`) |
| 1.3 | CoarseGeometryOfGroupsDictionary §1.4 | main | yes: change of generators, quasi-isometry of groups independent of the family | unchanged since the previous review |

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.3 `log_growthRate` | trivial group; `ℤ` with `(1)`; `F_2` with its basis; `n = 0` term; junk values | trivial: `log 1 = 0`, infimum of `0` is `0`. `ℤ`: `ω = 1`, `log(2n+3)/(n+1) → 0`, infimum `0`. `F_2`: `β(n) = 2·3ⁿ − 1`, quotients `1.609, 1.417, 1.323, … ↓ log 3`, `ω = 3`. Index `n + 1 ≥ 1`, no division by `0`; quotients `≥ 0`, so `⨅` is not junk; `ω ≥ 1`, so `log` is not junk | true; same right-hand side as the supplier's `growthExponent` | none |
| 1.3 `tendsto_growthRate` from the comparison | supplier clause `log β(n)/n → v` | `β(n)^{1/n} = exp(log β(n)/n) → exp v` for `n ≥ 1`, `β(n) ≥ 1`; limit is `ω`, so `log ω = v` | follows from §3.2 by continuity of `exp` | none |
| 1.3 `1 ≤ ω` and `ω ^ n ≤ β(n)` "both from the comparison" | `n = 0`; `n ≥ 1`; finite group | `v ≥ 0` since `β ≥ 1`, so `ω = exp v ≥ 1`; `v ≤ log β(n)/n` gives `ωⁿ ≤ β(n)`; `n = 0`: `1 ≤ 1`; finite group: `1 ≤ |G|` | true | none |
| supplier contract, "counts the elements of word length at most `n`, as `P.growth` does" | the two definitions | supplier: `Set.ncard` of `{g | P.wordLength g ≤ n}`; here the same set; both under `[Finite ι]` | same function | none |

The rows for the untouched statements stand as in the previous review, of `0ab177e`.

- Library and supplier declarations opened: `growth`, `growthExponent`, `avezEntropy_le_walkSpeed_mul_growthExponent` in `TauCetiRoadmap/EntropySpeedAndLiouvillePropertyOfRandomWalks/Suggested.lean` on main, with §3.2 and "Scope and ownership" of its README; no Mathlib name is newly cited (the three `Submultiplicative` names are dropped from the needs line, the Dependencies and the contracts together).
- Cross-roadmap citations resolved: 2 in the changed section (table above); the Dependencies of Layer 1 and the scope bullet name the same section.
- Elaborated signature of `log_growthRate` compared with §1.3: `[Group G] [Finite ι] (P : Group.Generators G ι)`, no binder lost; the README's sentence on its right-hand side agrees with it.
- One-tactic probe on a copy (`rfl`, `simp [growthRate]`, `exact?`): `log_growthRate` closes with none.
- Elaboration: 27 `sorry` warnings and nothing else.
- Dependency check: `depcheck: 55 roadmaps, 187 edges, 0 problem(s)`. Section check: eleven citations reported as unresolved, no cycle, no held need, no section without a needs line.
- Nothing outside the roadmap folder changes. The title and description were read against this head: no sentence contradicts it.
- Source locators: the diff adds none; the sample of the previous review stands.

Overlap check: read EntropySpeedAndLiouvillePropertyOfRandomWalks, CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF, and the open HyperbolicGroups, RightAngledArtinGroups, EndsOfGroups, DehnFunctions, QuasiIsometries, LamplighterGroups; the volume growth exponent and its limit are owned by EntropySpeedAndLiouvillePropertyOfRandomWalks and now cited, with the exponential growth rate and its comparison stated here; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 text (§3.2 of the EntropySpeedAndLiouvillePropertyOfRandomWalks README, a roadmap and not a source), none shared; largest share clayMargalit17, 9 of 14 locators; its text and contents could not be read, and no layer was added, removed or reordered.

Research link: Cannon (1984) proved that hyperbolic groups have finitely many cone types and rational growth; Neumann–Shapiro (1995) extend regular geodesics and rational growth to geometrically finite hyperbolic groups; growth type is the invariant of Gromov's polynomial growth theorem. From the README's references and the arXiv text of Neumann–Shapiro, §4.

Scope: mainstream mathematics — geometric group theory. Headline sources: Clay–Margalit (eds.), Princeton University Press 2017; Cannon, Geom. Dedicata 16 (1984); Neumann–Shapiro, Invent. Math. 120 (1995); Bridson–Haefliger, Springer 1999. Verified: the Neumann–Shapiro arXiv text read; the others not readable, venues as their DOIs give them.

## Not verifiable

- clayMargalit17, Office Hour 12; bridsonHaefliger99, Chapter III.Γ, Theorem 2.18; cannon84; epsteinEtAl92: not readable, as in the previous review; the change touches none of their locators.

Automatic checks set aside as false positives: the section check's nine unresolved citations of CoarseGeometryOfGroupsDictionary and EntropySpeedAndLiouvillePropertyOfRandomWalks, both on main but absent at the branch's merge base; and its unresolved citations of QuasiIsometries §5.2 and HyperbolicGroups §4.1, which exist at the heads of the open pull requests that add those roadmaps, named in the description as dependencies.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators, clayMargalit17 (9 of 14), could not be read, nor its table of contents; wording and arrangement were not compared with Office Hour 12.
- Licence: EntropySpeedAndLiouvillePropertyOfRandomWalks/README.md on main reports `Group.Generators.growth` (facebookresearch/atlas-lean) and `Group.growthRate` (google-deepmind/formal-papers) as the same functions as `growth` and `growthRate` here; those repositories were not opened.
