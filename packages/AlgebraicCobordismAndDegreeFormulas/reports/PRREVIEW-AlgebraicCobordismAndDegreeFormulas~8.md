# Review of AlgebraicCobordismAndDegreeFormulas (pull request #7211 at 8cfbaaa)
**Verdict:** accepted

**Summary.** Accepted: the rewritten route for the equality `I(X') ⊗ ℤ_{(ℓ)} = I(X) ⊗ ℤ_{(ℓ)}` in §3.1 is correct, and so is its counterexample to the earlier choice of a component. There is no finding; one small correction asks the *Needs:* line of §3.1 to list the Chow-group sections the new route uses, and there are no format notes. `metadata.toml` now carries `core = true`, which settles the deferred point. The limitation on checking Levine–Morel remains for the human reviewers.

## C01 — The *Needs:* line of §3.1 does not list the Chow groups that the new route for degrees prime to `ℓ` uses

The route now produces the subvariety `Z'` from a 0-cycle: the pull-back of the class of a `k(Z)`-point along a morphism of smooth projective varieties over `k(Z)`, its degree `deg(f)`, and its support on the fibre. These are the pull-back between smooth schemes and the projection formula `f_*(f^* x · y) = x · f_* y` of SchemeAndStackFoundations §5.6, and the proper push-forward and localization sequence of its §5.2 (the class restricts to zero off the fibre). The *Needs:* line of §3.1 (line 658) reads "§§1.1, 2.1, 2.4; ResolutionOfSingularitiesCharacteristicZero §7.5", so an implementer scheduled from it would not see that this item waits on Chow groups over the function field `k(Z)`.

Adding `SchemeAndStackFoundations §§5.2 and 5.6` to that line, and to the Layer 3 Dependencies paragraph (which names §5.6 only for the items of §3.2), would make it complete. Both sections are on main and the supplier is already in the contracts, so no edge between roadmaps changes.

## Deferred findings

- D01 — resolved: `TauCetiRoadmap/AlgebraicCobordismAndDegreeFormulas/metadata.toml` at this head has `core = true` as its second line, after the topic.

## Questions for the author

- The earlier question remains: does the higher degree formula cited in §3.3 carry number 4.4.24 in the cited Levine–Morel edition? Haesemeyer and Weibel refer to 4.4.23 before their Theorem 8.12; Levine–Morel remains unread.

## Previous findings

- none: the previous report (of 9b45194) had no finding, small correction or format note; its R01 of an earlier round stays repaired (§4.1 is unchanged in this diff).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.1 degrees prime to `ℓ`: existence of `Z'` (changed route) | general `f`, `K = k(Z)`, `x` the `K`-point of `X_K` | `f_{K*}[X'_K] = deg(f)[X_K]` by flat base change; `deg f_K^*[x] = deg(f_{K*} f_K^*[x]) = deg(f)`; class is zero off `f_K⁻¹(x)` | a point of degree prime to `ℓ` exists on the generic fibre | none |
| §3.1 negative control (new sentence) | `X = ℙ²`, `X' = Bl_p ℙ²`, `Z = p`, `deg(f) = 1` | `Z ×_X X'` = exceptional line, one component of dimension 1 over `dim Z = 0`; a rational point of it gives `Z'` of degree 1 | no component is generically finite; a subvariety is | none |
| §3.1 degrees prime to `ℓ`: the equality | `ℓ = 2`, `X` pointless conic, `X' = X_L`, `[L:k] = 3`, `Z` a point of degree 2 | `I(X) = 2𝕃`; `I(X') = 6𝕃`; after `⊗ ℤ_{(2)}` both `2𝕃_{(2)}`; `Z' = Spec FL`, `[Z'] = 6 = 3·[Z]` | holds; with `ℓ = 3` (degree not prime to `ℓ`) `𝕃_{(3)} ≠ 3𝕃_{(3)}`, as the hypothesis requires | none |
| §3.1 induction step (changed route) | `Z̃' → Z` of degree `d` prime to `ℓ`; base `dim Z = 0` | `[Z̃'] − d[Z] ∈ I(Z)`, generated in dimension `< dim Z` by varieties mapping to `X`; `[Z̃'] ∈ I(X')`; `I(point) = 0` | `[Z] ∈ I(X') ⊗ ℤ_{(ℓ)}` | none |

The rows for untouched statements stand as in the previous review, of 9b45194.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes, on main | yes: projective birational resolution of generically reduced quasi-excellent ℚ-schemes, covering the integral `Z'` of finite type over `k` | the Chow-group sections the route also uses are C01 |

- Change: 11 folder lines since 9b45194: the route of "Degrees prime to `ℓ`" in §3.1 (README lines 649–656) and `core = true` in `metadata.toml`. No statement, target, source, layer or Lean declaration changed.
- Source locators newly checked: 0 (the changed passage adds none). Library declarations newly opened: 0. Supplier sections opened: ResolutionOfSingularitiesCharacteristicZero §7.5 and SchemeAndStackFoundations §§5.2, 5.6 on main (the graph pull-back and `projection_formula` of §5.6 read).
- Pull request text: the description's paragraph on this roadmap and its supplier agrees with the head; the change is a proof route and needs no mention. The diff outside the pull request's own folders is empty.
- All worker automatic checks passed, including the targeted build, the dependency check, the section check and the supplier-gap check. Independent `lake env lean` elaboration: five `sorry` warnings and nothing else.
- Dependency rerun: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section rerun: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; MotivicHomotopyAndCobordismDictionary read at #6633, head 40a30eb.
- Fingerprints: no unit of this folder changes fingerprint against the base; nothing to classify.
- Filed text: none found.

Overlap check: read MotivicHomotopyAndCobordismDictionary, BordismFormalGroups, StringOrientation and TangentialBordism; the previous ownership assessment stands (oriented theories and the construction of `Ω_*` with the dictionary, the Lazard ring and height ideals with Tau Ceti and BordismFormalGroups); the diff adds no object and creates no overlap.

Source independence: changed passages only: 1 changed passage, 0 compared with its source (Haesemeyer–Weibel's proof of Corollary 8.8 could not be reread this round); largest share remains Levine–Morel, about 75 of about 141 locators, whose text and table of contents were not read. No layer was added, removed or reordered; the earlier arrangement assessment stands.

Research link: Layers 3–4 are the degree formulas and the fixed-point theorem that Haesemeyer–Weibel (2019, Chapter 8) use in their Theorem 10.12 and Proposition 10.14 to show that norm varieties are `ν_{n−1}`-varieties, in the proof of the norm residue theorem of Rost and Voevodsky; this rests on the opening of their Chapter 8 and on the README.

Scope: mainstream mathematics — headline targets in Levine–Morel (Springer Monographs in Mathematics, 2007), Haesemeyer–Weibel (Annals of Mathematics Studies 200, Princeton, 2019), Levine–Pandharipande (Invent. Math. 176, 2009), Merkurjev (Contemp. Math. 300, 2002), tom Dieck (Topology 9, 1970), as verified earlier; the diff adds only Miller's lecture notes, a locator for a repair.

The Scope line is written again from the previous report; this diff adds no section, target or source.

## Not verifiable

- Haesemeyer–Weibel, proof of Corollary 8.8: the text is not in the sources cache and the one authors' address tried returned not found, so the new route was not compared with the source's proof. It was checked by direct argument instead (table above); the statement and its locator are unchanged.
- Levine–Morel, *Algebraic Cobordism* (Springer, 2007): only paywalled access was found in earlier rounds; its locators remain unchecked. No changed passage depends on one.
- The sources unread in earlier rounds remain unread: tom Dieck's two 1970 papers, Floyd 1971, Quillen 1971, Milnor–Stasheff, Ravenel and Landweber 1970; none occurs in changed text.

## Source issues

- none

## For the human reviewers

- Not tested: Levine–Morel, *Algebraic Cobordism* (about 75 of about 141 locators, the largest share) could not be read legally; wording and arrangement were not checked against its text or its table of contents.
