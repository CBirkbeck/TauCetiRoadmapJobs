# Review of ThompsonGroupF (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `61292a5`, read for the pull request's title and description: accepted, with no findings, one small correction and no format notes. The folder is byte for byte as the previous review read it, the file still elaborates, and the dependency and section checks report nothing. The description's account of this folder agrees with the head, except that it places the name of the sequence `xₙ` in an item when the README gives it under Conventions. The source locators and the suppliers of AsymptoticDimension §4.3 stay with the human reviewers, as before.

## C01 — The description says the README names the new definitions "in their items", and one of the five is named under Conventions instead

The description's paragraph on the Lean files ends its account of this folder with "Its README names these definitions in their items." Four of the five are named in their items: `infiniteRelators` in 3.1, `twoRelators` in 3.2, `restrictedWreathIntInt` in 4.3 and `IsHyperbolicGroup` in 4.5. The fifth, `thompsonSeq`, occurs once in `TauCetiRoadmap/ThompsonGroupF/README.md`, in the Conventions (line 53), and §1.2 does not name it, so a reader who looks for it in §1.2 does not find it.

The sentence would be right as: "Its README names the sequence in its Conventions and the other four definitions in their items." Nothing in the folder needs to change.

## Previous findings

- none to account for: the previous report, of `61292a5`, made no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.3, disjoint supports of `x 0 ^ n * b * x 0 ^ (-n)`, `supp b ⊆ [1/4, 1/2]` (the description's "disjoint conjugates of 4.3") | `n = 0, 1, 2, −1`; product as composition, `x0Fun` of `Suggested.lean` | `x₀[1/4,1/2] = [1/8,1/4]`; `x₀²` gives `[1/16,1/8]`; `x₀⁻¹(s) = s + 1/4` there, giving `[1/2,3/4]` | interiors pairwise disjoint; agrees with the Check of 4.3 | none |
| §4.5 exponential growth, README ("at most `n` factors" from four letters) against `exists_one_lt_pow_le_ncard` (`{1, x₀, x₀⁻¹, x₁, x₁⁻¹} ^ n`) | `n = 0`, `n = 1`; route's count with `m` lamps | `n = 0`: set `{1}`, `1 ≥ c⁰`; `n = 1`: 5 elements, so `c ≤ 5`; route gives `2^m` elements of length `≤ m(1+ℓ)`, `c = 2^(1/(1+ℓ)) > 1` | the two forms describe one set; statement consistent | none |
| §4.5 `not_isHyperbolicGroup` against CoarseGeometryOfGroupsDictionary §4.1 (the description's new supplier) | four-point display of §4.5 against `IsHyperbolicGroup`; `ℤ²` square of side `n` | both `d(x,z) + d(w,y) ≤ max(…) + 2δ` over `∃ n, P, δ`; square gives `4n ≤ 2n + 2δ`, false for `n > δ` | agree; non-vacuous | none |

The rows for the untouched statements stand as in the previous review, of `61292a5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | AsymptoticDimension §4.1 | on `main` | yes: the asymptotic dimension of a finitely generated group | supplier README unchanged since `61292a5` |
| 4.5 | AsymptoticDimension §4.2 | on `main` | yes: `ℤⁿ` embedded for every `n` gives infinite asymptotic dimension | unchanged |
| 4.5 | AsymptoticDimension §4.3 | on `main` | yes: a hyperbolic group has finite asymptotic dimension | unchanged |
| 4.5 | CoarseGeometryOfGroupsDictionary §4.1 | on `main` | yes: hyperbolic when the word metric of some finite generating set is Gromov hyperbolic | unchanged |

- Changed passages: none; the folder's diff against `61292a5` is empty. Outside the folder, the pull request's only file beyond its roadmap folders is its own fingerprint-change record, as its description says.
- Pull request's text against the head, for this folder: LamplighterGroups, GrowthOfGroups and HyperbolicGroups cited nowhere in the README (searched; "lamplighter group" occurs once, in a Check, as an example); 4.3 defines `restrictedWreathIntInt` as a closure in `Multiplicative ℤ ≀ᵣ Multiplicative ℤ`; 4.5 as described; CoarseGeometryOfGroupsDictionary §4.1 on the *Needs:* line of 4.5, in the Dependencies of Layer 4 and in the supplier contracts; 7 theorems and 5 definitions added to `Suggested.lean` (12 declarations, 0 removed); six Lean files change in the pull request; 0 headings removed or added. One sentence inexact (C01).
- Source locators checked against the text: 0; the change adds none (see Not verifiable).
- Declarations opened: `x0Fun`, `thompsonSeq`, `infiniteRelators`, `twoRelators`, `restrictedWreathIntInt`, `exists_one_lt_pow_le_ncard`, `IsHyperbolicGroup`, `not_isHyperbolicGroup` in `TauCetiRoadmap/ThompsonGroupF/Suggested.lean`.
- Cross-roadmap citations resolved: 4 of 4 on `main`.
- Dependency check: `depcheck: 168 roadmaps, 1148 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed at this head.
- Elaboration: 15 `sorry` warnings and nothing else; no `set_option`, no sorried data. `metadata.toml` has `topic = "math.GR"` and `core = true`.
- Fingerprints: 19 units of this folder classified, 0 unclassified, read as recorded; Layer 4, §4.3 and §4.5 `strengthened`, the 16 `editorial` ones as at `61292a5` (their text is unchanged since). Filed text: none found.

Overlap check: read LamplighterGroups, RightAngledArtinGroups, DehnFunctions, GrowthOfGroups, HyperbolicGroups, EndsOfGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary. Nothing changed in what is shared: restricted wreath products in general stay with LamplighterGroups and growth with GrowthOfGroups (open); hyperbolic groups are owned by CoarseGeometryOfGroupsDictionary §4.1, which §4.5 cites. The one other open pull request that changes this roadmap merges cleanly with this head.

Source independence: changed passages only. 0 passages compared with 0 sources: the roadmap's text did not change, and none of the 3 sources could be read. Largest share: clayMargalit17, 12 of 22 locators. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: Thompson's group `F` is the standard test case for the amenability of finitely presented groups without free subgroups of rank two (README, Downstream consumers). Its presentations, normal form and simple commutator subgroup are those of Cannon, Floyd and Parry (1996), and its lack of free subgroups is due to Brin and Squier (1985), as the README cites them.

Scope: mainstream mathematics — geometric group theory; the change adds no section, target or source. Headlines: Cannon–Floyd–Parry, Enseign. Math. 42 (1996) (journal archive's record reached, text behind a login); Brin–Squier, Invent. Math. 79 (1985); Clay–Margalit (eds.), Princeton University Press (2017), as cited.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17, every locator: no legal copy of the book was found.
- cannonFloydParry96, every locator, among them Theorem 3.4 in the docstring of the two-relator presentation: the journal archive's copy of volume 42 (1996) requires a login, and no other legal copy was found.
- brinSquier85, Theorem 3.1: the publisher's copy is paywalled.
- The description's table row for this roadmap (2 blocking and 7 small findings, "review asked for changes; merged unchanged") and its totals: they describe earlier reviews, which the head neither confirms nor contradicts.
- The description past the point where its quotation is cut (inside the paragraph on shared folders): not read.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries 12 of 22 locators and could not be read, so neither the wording nor the arrangement was compared with it. No locator of cannonFloydParry96 or brinSquier85 was checked.
- §4.5 rests on AsymptoticDimension §§4.1–4.3, on `main`. Those sections in turn need QuasiIsometries, EndsOfGroups and HyperbolicGroups (`TauCetiRoadmap/AsymptoticDimension/README.md`, *Needs:* lines of §§4.1 and 4.3), none of which is on `main`.
- `TauCetiRoadmap/ThompsonGroupF/STATUS.md` (from `main`) records Layer 1 and parts of Layers 2 and 4 as done in Tau Ceti beyond the pin; the pinned Tau Ceti has no `ThompsonF`, so the README carries no `*In Tau Ceti:*` lines and `Suggested.lean` still defines the group itself.
