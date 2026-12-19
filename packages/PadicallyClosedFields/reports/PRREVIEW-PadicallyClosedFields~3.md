# Review of PadicallyClosedFields (pull request #7234 at 2644f16)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 11 changed lines since `328cbd6`. Accepted: the change rewrites two passages of consumer bookkeeping (the overview sentence and the Downstream consumers entry for CiFieldsAndArtinsConjecture), adds no section, target, source or Lean declaration, and the one mathematical sentence it adds is true and matches both 3.3 and the consumer's §2.4. There are four small corrections (two on the change, two on untouched text) and one format note on untouched text, none blocking. No cited source could be read legally, so the locators of 3.3 remain for the human reviewers.

## C01 — This change and the open pull request that adds GaloisCharacterizationOfPadicallyClosedFields edit the same lines of Downstream consumers, and the description states no order

Pull request #7245 rewrites the GaloisCharacterizationOfPadicallyClosedFields bullet of `TauCetiRoadmap/PadicallyClosedFields/README.md` (lines 504–506 of the README on main) while keeping the sentence "GaloisCharacterizationOfPadicallyClosedFields and CiFieldsAndArtinsConjecture are planned roadmaps" above it and the old CiFieldsAndArtinsConjecture bullet below it; this head rewrites exactly those two neighbours (lines 501–502 and 507–508 on main). The hunks touch, so the two do not merge cleanly, and the second to merge must also reconcile the word "planned": after both, neither roadmap is planned. A sentence in the description saying which of the two is rebased on the other would settle it.

## C02 — "Outside the exceptional set" in the new consumer bullet refers to a set this README never introduces

In Downstream consumers (line 507) the bullet says Artin's conjecture holds in a p-adically closed field of p-rank `1` "outside the exceptional set". The set depends on the degrees: CiFieldsAndArtinsConjecture §2.4 states the property for `p ∉ A(d)`, one finite set of primes for each degree vector `d`, and `2 ∈ A(4)` by Terjanian's quartic. A reader of this README alone cannot tell that the exception is a condition on `p` for each degree. Would read exactly: "so for each degree vector `d` and each `p` outside the finite exceptional set `A(d)` it has Artin's property (CiFieldsAndArtinsConjecture §2.4)".

## C03 — Untouched text: `README.md`, 1.3, second step of Lem. 3.5 (line 186): "an Eisenstein polynomial for `L` with coefficients in `K`" has a false reading

Carried over from the previous review, not repaired, and not affected by this change; for a separate pull request. The polynomial is Eisenstein for the valuation of `K`. Read with the valuation of `L`, its constant term would be an element of `K` with the value of a prime element of `L`, and for `K = ℚ_p ⊆ L = ℚ_p(√p)` there is none; with the valuation of `K` the step holds there (`X² − p`, root `√p`). "An Eisenstein polynomial over `K`, for the valuation of `K`, of degree `e_L/e_K`" removes the doubt.

## C04 — Untouched text: `README.md`, 1.5, second Check (line 222): the pair `ℚ_p(√p)`, `ℚ_p(√(up))` does not show that the p-rank hypothesis of Cor. 3.11 is needed

Carried over from the previous review, not repaired, not affected by this change. For that pair the equivalence of Cor. 3.11 holds anyway (`p` is a square in the first only, and the fields are not isomorphic), so the Check shows the corollary silent, not its hypothesis necessary. An instance where the equivalence fails: `K = L = ℚ_3`, `L' = ℚ_27` (p-rank `3`): for `a = 3^k·ζ·w` in `ℚ_3`, `a` is an `n`-th power in `ℚ_27` exactly when `n ∣ k`, `ζ` is an `n`-th power in `μ_26` (for `ζ = −1`: `n` odd, as in `μ_2`) and `log w ∈ 3^{v_3(n)+1}ℤ_3`, the conditions in `ℚ_3`; so `K ∩ Lⁿ = K ∩ L'ⁿ` for all `n` and `L ≇ L'`.

## N01 — Untouched text: `README.md`, Layer 2, paragraph on Rem. 4.12 (line 250): "the p-adic closure of `L'`" means that `L'` is p-adically closed

Carried over from the previous review, not repaired, not affected by this change. `L'` is the p-adically closed target of Thm. 4.3 and a p-adic closure is another object (1.2); "the proof uses that `L'` is p-adically closed only through its value group" says what is meant.

## Previous findings

The previous review (of the pull request that added the roadmap, since merged) had no finding. Its remarks, against this head:

- C01 (Eisenstein polynomial "for `L`", 1.3): not repaired; line 186 still reads "an Eisenstein polynomial for `L` with coefficients in `K`". Untouched text: C03 above.
- C02 (second Check of 1.5): not repaired; line 222 still reads "The hypothesis on the p-rank is needed: `ℚ_p(√p)` and `ℚ_p(√(up))` have p-rank `2`". Untouched text: C04 above.
- N01 ("the p-adic closure of `L'`", Layer 2): not repaired; line 250 still reads "The proof uses the p-adic closure of `L'` only through its value group". Untouched text: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumer bullet: p-adically closed of p-rank `1` ⇒ `≡ ℚ_p` (cites 3.3) | `d = 1`; `L₀` for `L` of p-rank `1`; `ℚʰ` | `e = f = 1`; degree-1 extension of `ℚ_p` is `ℚ_p`; `ℚʰ` henselian with `Γ = ℤ`, so `L₀ = ℚʰ ≼ ℚ_p` | agrees with 3.3 fifth bullet, 3.4 Check, AxKochenErshov §6.1 | none |
| Same bullet, restriction to p-rank `1` | `ℚ_p(√p)`, p-rank `2` | `e = 2`; p-rank is a sentence, so `≢ ℚ_p` (3.4 Check) | restriction needed and present | none |
| Same bullet: "so Artin's conjecture holds … outside the exceptional set" | `p = 2`, degree `4`; language | Terjanian: `18 > 16` variables, anisotropic over `ℚ₂`, so `2 ∈ A(4)`; `valLang` = ring language plus `∣`, so `≡` transfers ring sentences | true for `p ∉ A(d)`; false without the exception | C02 |
| Overview: "feeds CiFieldsAndArtinsConjecture, and GaloisCharacterization…, a planned roadmap" | folder at this head; open pull requests; main | CiFieldsAndArtinsConjecture §2.4 cites §3.3 (statement and Needs line); GaloisCharacterization… only in open #7245, not on main | both clauses true at this head | C01 |
| Overview: "which proves the converse of Layer 7" (kept wording, moved) | #7245 at its head | its scope: Main Theorem `G_K ≅ G_{ℚ_p} ⇒ K ≡ ℚ_p`; Layer 7 here is the easy direction | consistent with base text; unchanged in substance | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (CiFieldsAndArtinsConjecture bullet) | CiFieldsAndArtinsConjecture, as consumer of 3.3 | yes, §2.4 and "From PadicallyClosedFields" in the same pull request | yes: "elementarily equivalent to `ℚ_p` (PadicallyClosedFields §3.3, with `d = 1`)" | a consumer entry, no `*Needs:*` line changed |

- Source locators checked against the text: 0 (see Not verifiable).
- Library declarations opened at the pin: none needed; the change touches no Lean name. The name `Theory.henselianValuedField` (3.1, untouched) is a proposed name of AxKochenErshov §0.1, not a pinned declaration.
- Cross-roadmap citations resolved: CiFieldsAndArtinsConjecture §§2.2, 2.4 and its supplier contract at this head; AxKochenErshov §§0.1 (language), 5.8, 6.1 at this head; GaloisCharacterizationOfPadicallyClosedFields and its edit of this README at the head of #7245.
- Record: 8 layers at the merge base, 8 at the head; no heading, id, item or Lean declaration removed, retitled or added.
- Dependency check: `depcheck: 47 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change adds no supplier: both roadmaps it names are consumers.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, thirteen `sorry` warnings, nothing else. Files changed outside the folder: only `TauCetiRoadmap/AxKochenErshov/` and `TauCetiRoadmap/CiFieldsAndArtinsConjecture/`, the pull request's own.
- Pull request text against the head: "the overview and Downstream consumers no longer call this roadmap 'planned'" and "GaloisCharacterizationOfPadicallyClosedFields is still called planned there" both hold; the order with #7245 is missing (C01).

Overlap check: read AxKochenErshov, SaturationAndQuantifierElimination, DefectOfValuedFields (scope lines), GaloisCharacterizationOfPadicallyClosedFields (#7245), LogicAndDefinabilityInNumberTheoryPartII, LocalFieldsRamificationPartII, CiFieldsAndArtinsConjecture; nothing shared: the change adds no object, CiFieldsAndArtinsConjecture's scope gives p-adically closed fields and their elementary classification to this roadmap, and #7245's scope gives it the same and Layer 7.

Source independence: changed passages only; 2 passages compared with 0 sources (the changed passages carry no source locator and no source text was readable); largest share Prestel–Roquette, about 66 of about 72 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared, and the contents page could not be read.

Research link: Layers 1–5 are Prestel–Roquette 1984 and Macintyre 1976; Layer 6 is Jarden–Roquette 1980 and Kochen 1969; Layer 7 is the direction Efrat 1995 and Jarden–Ritter 1979 study in reverse; 3.3 feeds Ax–Kochen's theorem on Artin's conjecture for p-adically closed fields. Rests on the README's references and on CiFieldsAndArtinsConjecture §2.4, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Prestel–Roquette, *Formally p-adic fields*, Lecture Notes in Mathematics 1050, Springer 1984 (verified by its DOI record: Springer, 1984); Macintyre, J. Symbolic Logic 41 (1976), as the README gives it, not verified.

## Not verifiable

- Prestel–Roquette, *Formally p-adic fields* (LNM 1050): every locator of the sampled sections 0.1–0.3, 1.1–1.5 and 3.1–3.4, among them Thm. 5.5 (p.90), Thm. 5.2 (pp.87–89) and Cor. 5.4 (p.89) that the changed bullet rests on; the DOI resolves only to the publisher's paywalled page, and no open copy was looked for elsewhere.
- Macintyre 1976, Efrat 1995, Jarden–Ritter 1979, Jarden–Roquette 1980, Kochen 1969: not read; none is cited by the changed passages.

## Source issues

- none

## For the human reviewers

- Not tested: Prestel–Roquette carries about 66 of about 72 locators and could not be read; wording, locators and arrangement were not compared with it, in this review or the previous one.
- Merge order: #7234 and #7245 (same author) both edit Downstream consumers of `TauCetiRoadmap/PadicallyClosedFields/README.md` and conflict; the second to merge must be rebased and drop "planned" for the first.
