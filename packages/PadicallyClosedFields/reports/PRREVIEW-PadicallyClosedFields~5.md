# Review of PadicallyClosedFields (pull request #7234 at 041b2c1)
**Verdict:** accepted

**Summary.** An incremental re-review of the 3 lines changed since `2644f16`. Accepted: the one changed sentence (the CiFieldsAndArtinsConjecture bullet of Downstream consumers) now names the exceptional set `A(d)` and the section that defines it, and it is true and agrees with 3.3 and with CiFieldsAndArtinsConjecture §§2.2 and 2.4; the description now states the order with the pull request that adds GaloisCharacterizationOfPadicallyClosedFields. There are two small corrections and two format notes, three of them on untouched text, none blocking. No cited source could be read legally, so the locators remain for the human reviewers.

## C01 — Untouched text: 1.3, second step of Lem. 3.5 (line 186): "an Eisenstein polynomial for `L` with coefficients in `K`" has a false reading

Carried over, not affected by this change; for a separate pull request. The polynomial is Eisenstein for the valuation of `K`. Read with the valuation of `L`, its constant term would be an element of `K` with the value of a prime element of `L`, and for `K = ℚ_p ⊆ L = ℚ_p(√p)` there is none; with the valuation of `K` the step holds there (`X² − p`, root `√p`). "An Eisenstein polynomial over `K`, for the valuation of `K`, of degree `e_L/e_K`" removes the doubt.

## C02 — Untouched text: 1.5, second Check (line 222): the pair `ℚ_p(√p)`, `ℚ_p(√(up))` does not show that the p-rank hypothesis of Cor. 3.11 is needed

Carried over, not affected by this change. For that pair the equivalence of Cor. 3.11 holds anyway (`p` is a square in the first only, and the fields are not isomorphic), so the Check shows the corollary silent, not its hypothesis necessary. An instance where the equivalence fails: `K = L = ℚ_3`, `L' = ℚ_27` (p-rank `3`): for `a = 3^k·ζ·w` in `ℚ_3`, `a` is an `n`-th power in `ℚ_27` exactly when `n ∣ k`, `ζ` is an `n`-th power in `μ_26` (for `ζ = −1`: `n` odd, as in `μ_2`) and `log w ∈ 3^{v_3(n)+1}ℤ_3`, the conditions in `ℚ_3`; so `K ∩ Lⁿ = K ∩ L'ⁿ` for all `n` and `L ≇ L'`.

## N01 — Untouched text: Layer 2, paragraph on Rem. 4.12 (line 250): "the p-adic closure of `L'`" means that `L'` is p-adically closed

Carried over, not affected by this change. `L'` is the p-adically closed target of Thm. 4.3 and a p-adic closure is another object (1.2); "the proof uses that `L'` is p-adically closed only through its value group" says what is meant.

## N02 — "Artin's property" in the changed consumer bullet (line 508) is a name neither README defines

CiFieldsAndArtinsConjecture §2.4, which the bullet cites, says "is `C_2` for systems of degrees `d`" and never uses the phrase. The citation makes the meaning recoverable; the bullet would read exactly with §2.4's own words: "it is `C_2` for systems of degrees `d`".

## Previous findings

The previous review, of `2644f16`, had no finding. Its remarks, against this head:

- C01 (order with the pull request adding GaloisCharacterizationOfPadicallyClosedFields unstated) — repaired: the description now has "Merge order with #7245 … Whichever of the two merges second will be rebased on the first, and will then drop 'planned' for the first."
- C02 ("outside the exceptional set" undefined) — repaired: line 507–508 reads "for each degree vector `d` and each `p` outside the finite exceptional set `A(d)` it has Artin's property (CiFieldsAndArtinsConjecture §2.4)". The repair's one new point is N02.
- C03 (Eisenstein polynomial "for `L`", 1.3) — not repaired: line 186 still reads "an Eisenstein polynomial for `L` with coefficients in `K`". Untouched text: C01 above.
- C04 (second Check of 1.5) — not repaired: line 222 still reads "The hypothesis on the p-rank is needed: `ℚ_p(√p)` and `ℚ_p(√(up))` have p-rank `2`". Untouched text: C02 above.
- N01 ("the p-adic closure of `L'`", Layer 2) — not repaired: line 250 still reads "The proof uses the p-adic closure of `L'` only through its value group". Untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumer bullet: p-adically closed of p-rank `1` ⇒ `≡ ℚ_p`, so `C_2` for systems of degrees `d` when `p ∉ A(d)` | `d = (4)`, `p = 2`; `d = (2)`, any `p`; `ℚ_p ∩ ℚᵃˡᵍ`; p-rank `2` field `ℚ_p(√p)` | Terjanian: `18 > 16` variables, anisotropic over `ℚ₂`, so `2 ∈ A((4))`, exception needed; quadratic forms in `5 > 4` variables isotropic over every `ℚ_p`, `A((2)) = ∅` admissible; `ℚ_p ∩ ℚᵃˡᵍ` has `e = f = 1`, `≼ ℚ_p`; `e = 2` gives `≢ ℚ_p`, bullet rightly restricted to p-rank `1` | true; agrees with 3.3 and CiFieldsAndArtinsConjecture §§2.2, 2.4 ("finite set `A(d)` of primes", "for `p ∉ A(d)`") | N02 |
| Same bullet: quantifier order | `A` depending on `d` only | §2.2: for every `d` there is one finite `A(d)`, then all `p ∉ A(d)`; the bullet has "for each `d` and each `p` outside `A(d)`" | same order | none |

The rows of the previous review for untouched statements stand as in that review, of `2644f16`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (CiFieldsAndArtinsConjecture bullet) | CiFieldsAndArtinsConjecture §2.4 | yes, at this head, in the same pull request | yes: "For `p ∉ A(d)` of §2.2, every `p`-adically closed field of `p`-rank `1` is `C_2` for systems of degrees `d`", by PadicallyClosedFields §3.3 | a consumer entry; no `*Needs:*` line changed |

- Source locators checked against the text: 0 (see Not verifiable); the changed passage carries none.
- Library declarations opened at the pin: none needed; the change touches no Lean name.
- Cross-roadmap citations resolved: CiFieldsAndArtinsConjecture §§2.2 and 2.4 at this head (`A(d)` is defined in §2.2, used in §2.4, whose Needs line names PadicallyClosedFields §3.3).
- Record: 8 layers at the merge base, 8 at the head; no heading, id, item or Lean declaration removed, retitled or added.
- Dependency check: `depcheck: 50 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 328cbd6e9868`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, thirteen `sorry` warnings, nothing else. Changes outside the folder: only `TauCetiRoadmap/AxKochenErshov/` and `TauCetiRoadmap/CiFieldsAndArtinsConjecture/`, the pull request's own.
- Pull request text against the head: "no longer call this roadmap 'planned', and they name the sections it uses" holds (line 506 names 3.3); "GaloisCharacterizationOfPadicallyClosedFields is still called planned there" holds (lines 32 and 501); the merge-order paragraph is present.

Overlap check: read AxKochenErshov, SaturationAndQuantifierElimination, DefectOfValuedFields, GaloisCharacterizationOfPadicallyClosedFields, LogicAndDefinabilityInNumberTheoryPartII, LocalFieldsRamificationPartII (as in the previous review; the lists are unchanged) and CiFieldsAndArtinsConjecture at this head; nothing shared: the change adds no object.

Source independence: changed passages only; 1 passage compared with 0 sources (it carries no source locator and no source text was readable); largest share Prestel–Roquette, about 66 of about 72 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared, and the contents page could not be read.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction Efrat 1995 and Jarden–Ritter 1979 study in reverse; 3.3 feeds Ax–Kochen's theorem on Artin's conjecture for p-adically closed fields. Rests on the README's references and on CiFieldsAndArtinsConjecture §2.4, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (verified by its DOI record: Springer, 1984); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Not verifiable

- Prestel–Roquette, *Formally p-adic fields* (LNM 1050): every locator of the sampled sections 0.1–0.3, 1.1–1.5 and 3.1–3.4, among them Thm. 5.5 (p.90), Thm. 5.2 (pp.87–89) and Cor. 5.4 (p.89) that the changed bullet rests on through 3.3; the DOI resolves only to the publisher's paywalled page, and no open copy was looked for elsewhere.
- Macintyre 1976, Efrat 1995, Jarden–Ritter 1979, Jarden–Roquette 1980, Kochen 1969: not read; none is cited by the changed passage.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the earlier ones.
- Merge order: #7234 and #7245 (same author) both edit Downstream consumers of `TauCetiRoadmap/PadicallyClosedFields/README.md` and still conflict; the description now says the second to merge is rebased and drops "planned" for the first.
