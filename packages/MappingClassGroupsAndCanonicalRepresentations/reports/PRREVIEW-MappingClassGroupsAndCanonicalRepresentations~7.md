# Review of MappingClassGroupsAndCanonicalRepresentations (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of 9 changed lines since `2defaf5`: accepted, with no finding. The change repairs the previous small correction on the two rewritten Klevdal–Patrikis locators and updates one library file path; but the branch now carries newer library pins, and against them one cited Tau Ceti declaration no longer exists under the name the README gives, and the sentence saying Nielsen's generation theorem is not in the library has become untrue. There are four small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The commuting-elements theorem is cited under a name and a file that no longer hold it

The README cites `IsFreeGroup.commute_iff_exists_common_zpow` three times (in the Check of §0.2, line 234; in the Layer 0 Dependencies, line 369; in the Tau Ceti contract, line 3108, with the file `TauCeti/GroupTheory/FreeGroup/Commuting.lean`). At the pins this branch now carries, no declaration of that name exists: that file holds only `IsFreeGroup.exists_eq_sq_of_commute` and `IsFreeGroup.isMulCommutative_of_forall_isMulCommutative_range`, and the statement used (two elements of a free group commute exactly when both are integer powers of one element) is Mathlib's `IsFreeGroup.commute_iff_exists_zpow` in `Mathlib/GroupTheory/FreeGroup/Center.lean`. A reader who searches for the cited name finds nothing. The fact is still supplied, so no statement is affected: replace the name in the three places, and move the bullet's first half from the Tau Ceti contract to the Mathlib contract. (The same change corrected the neighbouring path of `TauCeti.FreeGroup.nielsenMul` to `TauCeti/GroupTheory/FreeGroup/Nielsen/Basic.lean`, which is right.)

## C02 — "The generation theorem itself is not at the pin" is no longer true: the pinned Tau Ceti proves Nielsen generation of `Aut(F_N)`

The Tau Ceti contract bullet that the change edits ends (lines 3114–3115) "The generation theorem itself is not at the pin." At this head's pin, `TauCeti/GroupTheory/FreeGroup/Nielsen/Theorem.lean` proves `TauCeti.FreeGroup.closure_nielsenGenerators_eq_top` (the cyclic shift, the transposition of the first two basis elements, the inversion of the first and the transvection `x₀ ↦ x₀x₁` generate `Aut(F_{n+2})`) and `TauCeti.FreeGroup.closure_invertAut_fin_one_eq_top` (rank one), which together are the first statement of §9.6 for every `N ≥ 1`, with the same four generators. The item of §9.6 stays, as the roadmap's record; the repair is to delete the sentence and to name the two declarations after the statement in §9.6 on an `*In Tau Ceti:*` line. The tuple-operation half of §9.6 and the Nielsen-tuple criterion were not compared with the library.

## C03 — Untouched text: sixty-two lines of the README still cite sources by a line number of a text extraction

The two rewritten passages are repaired, but, for example, "KP20 line 62" in the statement of §5.10 (line 1571), "EG18 line 410" in its step 4 (line 1612) and "KP20 lines 694–725" in the supplier contracts (line 3367) remain. In each, the theorem, section or page beside it is the locator a reader can use; dropping the line numbers leaves it.

## C04 — The description does not say what the pull request changes in this roadmap beyond the gap citation

Since the description was written, this folder also drops three extraction line numbers from Klevdal–Patrikis locators (§5.10 step 5 and the InverseGaloisAndArithmeticFundamentalGroups contract) and corrects the file of `TauCeti.FreeGroup.nielsenMul`. One sentence beside the corresponding one for QSeriesPartitionsAndMockModularForms would cover it: "In MappingClassGroupsAndCanonicalRepresentations, the locators of the two passages that cite §IG.1.5 drop extraction line numbers, and the Tau Ceti contract names the file that now holds `TauCeti.FreeGroup.nielsenMul`."

## N01 — The `*Needs:*` line of §5.10 (lines 1621–1622) names InverseGaloisAndArithmeticFundamentalGroups twice ("§IG.1.5; … §IG.1.3")

The Layer 5 Dependencies already writes "§§IG.1.3 and IG.1.5"; the Needs line could read the same way.

## Questions for the author

- Untouched text, §5.10 step 5: which input carries `G`-cohomological rigidity of the companions from the special fibre to the complex fibre? The surjection of §IG.1.5 preserves the image, hence the Zariski closure, `G`-irreducibility and non-conjugacy; membership of `S(G, h)` also needs `H¹(X, j_{!*} ad) = 0` on the generic side, which Klevdal–Patrikis (§6.2) attribute to the Betti–étale comparison together with the specialization of that cohomology group. The `*Needs:*` line names ComplexComparisonPartII §C6.3 but no section stating that specialization for a tame lisse sheaf along a relative strict normal crossings boundary. What stopped me: I did not search every supplier for such a statement, and the passage is outside the change.

## Previous findings

The previous review (of `2defaf5`) had no finding. Its other remarks:

- C01 (previous) — repaired: "so every member is integral at `λ′` (Klevdal–Patrikis, §6.2)" and "(Klevdal–Patrikis, §5.2, footnote 3, and its use in §6.2)"; both passages still locate the footnote and the proof.
- C02 (previous) — not repaired: sixty-two lines still carry extraction line numbers; written again as C03.
- N01 (previous) — not repaired: the Needs line of §5.10 is unchanged; written again as N01.
- Question on §5.10 step 5 — open, carried above. The earlier question on the sign in Farb–Margalit, Proposition 6.3 (§0.3), concerns untouched text and stays open.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.10 step 5 and the IG contract (locators changed): `π₁^ét(U_η̄) → π₁^t(U_s̄)` surjective | ordinary elliptic curve over `ℤ_p^{ur}`, `U = X`; residue characteristic 0 | pro-`p` quotients `ℤ_p² → ℤ_p`, surjective, kernel `ℤ_p`; char 0: every cover tame, map is the §IG.1.3 isomorphism | true; KP20 lines 549–550 (footnote 3) and 761–767 state and use it | none |
| Free-group commuting criterion cited in §0.2 (name stale after the pin change) | `F₁ = ℤ`; `a = 1`; basis pair `x, y` of `F₂` | Mathlib: `Commute a b ↔ ∃ c n m, a = cⁿ ∧ b = cᵐ`; ℤ: `c` = generator; `a = 1`: `c = b, n = 0, m = 1`; `x, y`: abelianized `(1,0), (0,1)` not on one line, and `xy ≠ yx` | statement as the README uses it; declaration is Mathlib's, under another name | C01 |
| §9.6 Nielsen generation (bullet edited; library claim) | `N = 1`, `N = 2` | `N = 1`: `Aut(ℤ) = {±1}`, library `closure {invertAut 0} = ⊤`; `N = 2`: abelianized `[[0,1],[1,0]]`, `diag(−1,1)`, `[[1,0],[1,1]]`, dets −1, −1, 1; swap-conjugate gives the other transvection, so `SL₂(ℤ)` and then `GL₂(ℤ)` | true; proved at the pin for every `N ≥ 1` (`n + 2` and rank one) | C02 |
| `TauCeti.FreeGroup.nielsenMul` (path changed) | `a ≠ b`, exponent `n` | library: `nielsenMul a b hab n (of a) = of a * of b ^ n`, other generators fixed; defined in `Nielsen/Basic.lean`; README: `a ↦ a bⁿ` fixing the others | agrees; new path correct | none |

The rows for the untouched statements stand as in the previous review, of `2defaf5`.

- Source locators checked against the text: 2 (KP20 §5.2 footnote 3, KP20 line 549, printed p. 13; KP20 §6.2, proof of Theorem 1.2, KP20 lines 760–768). The fifteen sampled targets lie in text the change does not touch.
- Library declarations opened at the pin: `IsFreeGroup.commute_iff_exists_zpow` (`Mathlib/GroupTheory/FreeGroup/Center.lean`); `TauCeti/GroupTheory/FreeGroup/Commuting.lean` (whole namespace); `TauCeti.FreeGroup.nielsenMul` (`Nielsen/Basic.lean`); `nielsenGenerators` (`Nielsen/Generators.lean`); `closure_nielsenGenerators_eq_top`, `closure_invertAut_fin_one_eq_top`, `elementaryNielsenSubgroup_eq_top` (`Nielsen/Theorem.lean`). All 22 library file paths the README names exist at the pins; of the 36 names in its Tau Ceti contract, only the one of C01 has no declaration.
- Cross-roadmap citations resolved: InverseGaloisAndArithmeticFundamentalGroups §IG.1.5 at this head (heading "The tame specialization surjection", bold label *Tame specialization onto the tame group*; since `2defaf5` only its page range and its layer introduction changed, not its statement); ComplexComparisonPartII §C6.3 (one module name changed elsewhere in that README).
- Record: no heading or Lean declaration added or removed against the merge base; 13 layers, none missing or retitled. `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the new pins: six `declaration uses sorry` warnings (lines 202, 219, 234, 250, 259, 272), nothing else; no `set_option`.
- Automatic checks: all passed. Changes outside the pull request's own roadmap folders: none.
- Pull request text against this head: no sentence contradicted; one change unstated (C04).

Overlap check: read SurfaceGroupCharacterVarieties, MordellLawrenceVenkatesh, TeichmullerGeometry (main) and SurfaceBundlesAndMappingClassGroupsOfSpheres (open), as in the previous rounds; the change adds no object; the tame specialization surjection keeps its single owner InverseGaloisAndArithmeticFundamentalGroups §IG.1.5. The two other open pull requests that touch this pull request conflict only in other folders. Nothing shared.

Source independence: changed passages only; 2 passages (§5.10 step 5, the IG contract paragraph) compared with 1 source (KP20 footnote 3 and §6.2), none shared beyond the standard phrase "tame specialization"; largest share LL24, roughly 106 of 190 locators; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are the main theorems of Landesman–Litt, *Canonical representations of surface groups* (LL24), with Putman–Wieland consequences; §5.10, whose locators changed, is Klevdal–Patrikis 2020, Theorem 1.2, extending Esnault–Groechenig 2018. Rests on the README's references and on KP20 as read.

## Not verifiable

- SGA 1, Exposé XIII, and Lieblich–Olsson, Corollary A.12 (the sources of §IG.1.5, a section of another roadmap with its own review): not opened.
- Magnus–Karrass–Solitar, Theorem 3.2, p. 131, and Nielsen 1924 (§9.6): cited by locator only, text not read; the statement was compared with the pinned library instead.
- Farb–Margalit, Proposition 6.3 (§0.3, untouched): cited by locator only, text not read.

## Source issues

- none

## For the human reviewers

- none
