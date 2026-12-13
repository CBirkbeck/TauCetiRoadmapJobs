# Review of PadicDifferentialEquationsAndRigidCohomologyPartII (pull request #5289 at 770c4ff)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `e8a2a56`, together with the pull request's title and description. The one changed sentence, in the docile contract, now names the Frobenius hypothesis of §RD.5.119 and says that MS.5.8 does not use that section; it agrees with §RD.5.119 as the supplier states it at this head. There is no finding. Three small corrections and one format note, none blocking: two concern the description, which leaves the Frobenius hypothesis out of its bullet on this contract and does not account for two of the eight contracts the roadmap keeps. Two points are left for the human reviewers.

## C01 — The description's bullet on the docile contract leaves out the Frobenius hypothesis that the README's sentence now names

Under "The contract that stays declared, with one appended sentence" the description says: "§RD.5.119 assumes that every partial intersection is smooth and meets the boundary in a strict normal crossings divisor; the consumer's MS.5.8 assumes transversality to the strata." That gives one of the two differences. §RD.5.119 at this head also assumes that every constituent of `E` admits an isomorphism `(F^n)^*N ≅ N` for some `n ≥ 1`, and the sentence in the README (Exact supplier contracts, line 2850) now says so and adds that the contract is also "for every `E` with a constituent that admits none". A reader of the description alone would take the contract to be about the geometry of the curve only; for `d = 2` that part is empty, and the whole remainder is the coefficient condition.

Text that would be right: "§RD.5.119 assumes that every constituent of the isocrystal admits a Frobenius structure for some power of Frobenius, and that every partial intersection is smooth and meets the boundary in a strict normal crossings divisor; the consumer's MS.5.8 is stated for every docile isocrystal and assumes only transversality to the strata. MS.5.8 does not use §RD.5.119."

## C02 — The description does not account for two of the eight contracts this roadmap keeps

The head keeps eight contracts against PadicDifferentialEquationsAndRigidCohomology (Exact supplier contracts, lines 2840–2854). The description's table "Declarations that are not closed" has five of them (`coefficient-linear-weil-ii`, `dejong-generic-affine-line-comparison`, `irreducible-iota-purity`, `lefschetz-curves-irreducibility`, `legendre-kummer-extension`) and its section on the kept contract a sixth (`docile-curve-restriction`). The words `extended-log-robba-growth` and `unit-root-correspondence-perfect-base` occur nowhere in the description, and its paragraph on requests left for a later pass names only PadicHodgeTheory and ModpRepresentationsOfGL2OverLocalFields. A row for each with its reason, or one sentence saying that these two were not examined, completes the account.

## C03 — Eight supplier contracts inherited from `main` remain declared

Already on `main`, not blocking: `gap:extended-log-robba-growth`, `gap:unit-root-correspondence-perfect-base`, `gap:legendre-kummer-extension`, `gap:irreducible-iota-purity`, `gap:lefschetz-curves-irreducibility`, `gap:docile-curve-restriction`, `gap:coefficient-linear-weil-ii`, `gap:dejong-generic-affine-line-comparison`. The repair is the usual one: state each in PadicDifferentialEquationsAndRigidCohomology as a new section at the end of its layer and cite it, or state here those special to this roadmap. The description itself places `legendre-kummer-extension` in MS.2.8 and `coefficient-linear-weil-ii` in Layer MS.6 of this roadmap, which is the second repair.

## N01 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, by #3027 and by #4856

The second to merge renumbers its addition and its citations. This folder does not cite that section.

## Previous findings

The review of `e8a2a56` had no finding (no R-numbered point). Its small corrections and its format note, for the record:

- C01 — repaired: "§RD.5.119 states this isomorphism for `E` each of whose constituents admits a Frobenius structure for some power of Frobenius, when …; … and for every `E` with a constituent that admits none". The description's bullet was not brought along: C01 above.
- C02 — repaired: "MS.5.8, stated for every docile isocrystal, rests on this contract alone and does not use §RD.5.119"; the supplier's list of consumers at this head names this roadmap for §RD.5.118 only.
- C03 — not repaired: the eight contracts stand as on `main`; C03 above.
- C04 — not repaired: the description still names neither `extended-log-robba-growth` nor `unit-root-correspondence-perfect-base`; C02 above.
- N01 — stands, now with three adders; N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Changed sentence, "§RD.5.119 states this isomorphism for `E` each of whose constituents admits a Frobenius structure …" | §RD.5.119 at this head, statement and Hypotheses | supplier: every constituent `N` has `(F^n)^*N ≅ N`, some `n ≥ 1`; `Y_j` smooth of dimension `d − j`, `Z ∩ Y_j` normal crossings, `1 ≤ j ≤ d − 1`; README: the same | agrees | none |
| same, "`1 ≤ j < d − 1` (there are none when `d = 2`)" | `d = 2`; `d = 3` | `d = 2`: index set `{1 ≤ j < 1}` empty, `Y_1 = C̄`, normal crossings on a curve ⇔ `Z ∩ C̄` reduced ⇔ transverse, off `Z_1 ∩ Z_2` (multiplicity 2 there); `d = 3`: `j = 1` only | correct | none |
| same, "this contract is for the rest" | `P³`, `Z` a plane, `C̄ = {xy = z²} ∩ {w = x}` | `Y_1` the cone, singular at `[0:0:0:1]`, which is off `{w = x}`; `C̄` a smooth conic: §RD.5.119 does not apply to this presentation, the contract does | a real remainder | none |
| same, "for every `E` with a constituent that admits none" | `Z = ∅`, any `d` | every `E` is docile; §RD.5.119 excludes `E` by its third hypothesis; MS.5.8 ("with and without Frobenius structures") includes it; the contract covers it | consistent with MS.5.8 | human reviewers |
| same, "MS.5.8 … does not use §RD.5.119" | MS.5.8 *Needs:*, Layer MS.5 Dependencies, supplier list, supplier's consumers | §RD.5.119 in none of the first three; the supplier's consumer entry for this roadmap names §RD.5.118 only | true of both READMEs | none |
| Docility hypothesis (MS.5.8 Check, §RD.5.119 Check) | `P²`, `Z` the line at infinity, `C̄ = {x = 0}`, pullback of Dwork | `H⁰(A², E) = 0` (`exp(−πx)` not overconvergent); `H⁰(C, E|_C) = K`: dimensions 0 and 1 | same in both | none |
| Sample "PBQ": MS.1.5 | TSU Theorem 3.23(1) | TSU line 923, under the marker of page 17, quoting Chiarellotto–Tsuzuki Theorem 5.6 for a `φ`-`∇`-module over `K[[x]]₀` | locator correct | none |
| Sample "Lefschetz condition": MS.6.1 | TSU §6.3 (LC) | TSU lines 1456–1463, page 28: smooth curve, morphism to `X`, `k_α`-rational point over `α`, irreducible pullback; MS.6.1 adds "connected", automatic for an irreducible pullback of positive rank | equivalent; p. 28 correct | none |

The rows of the previous review for statements the change does not touch stand as in the review of `e8a2a56`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, docile contract (changed sentence) | PadicDifferentialEquationsAndRigidCohomology §RD.5.119 | yes, last unit of Layer RD.5 at this head | yes: the isomorphism of `H⁰_rig` for docile `E` with Frobenius-admitting constituents, smooth `Y_j` with normal-crossings boundary; the sentence describes it and declares that MS.5.8 does not use it | Abe–Esnault §1.1 (AE lines 179–183) has the constituent condition |

- Source locators read against the text: 5 (TSU 2; AE Corollary 2.4 and Remark 2.5 at lines 509–514 and 523–524, §1.1 at lines 179–183; DAD Theorem 4.4.2 at lines 757–764, printed pp. 19–20).
- Library declarations: none opened; the change names none and `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved: 1 row (§RD.5.119), plus §RD.5.118 confirmed present with this roadmap in the supplier's list of consumers.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed. The diff against the base outside the pull request's own folders is empty.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file is unchanged, has no declaration, `sorry` or `set_option`, so the `#check` comparison and the one-tactic probe have no instance. Its module docstring still names every headline as not statable.
- Record: against the README at the merge base no heading, layer or item is removed or retitled (17 changed lines, all citations and contracts).
- Description against the head: the title's count (46 = 32 + 2 + 2 + 5 + 4 + 1) and the table's 17 rows agree with its own bullets; for this folder it states the citation of §RD.5.118 and the sentence added to the kept contract; what it leaves out is C01 and C02.
- The other open pull request that changes this folder (#5417) merges cleanly with this head; no id this README cites is dropped by an open pull request.

Overlap check: read PadicDifferentialEquationsAndRigidCohomology (this head), KloostermanSheavesAndBesselIsocrystals and CrystallineCohomologyPartII; nothing shared.

Source independence: changed passages only. 1 passage (the docile sentence) compared with 2 sources (AE lines 179–183, 509–514, 523–524; DAD lines 752–764); none shared beyond "complete intersection of ample divisors"; largest share TSU, about 114 of 166 author-and-locator mentions, as in the review of `e8a2a56`. The diff adds, removes or reorders no layer, so the contents were not compared again.

Research link: the roadmap proves Tsuzuki's minimal slope theorem for curves (Tsuzuki 2019) with Ohkubo's log-growth comparison (Ohkubo 2018) and D'Addezio's dagger hulls and Lefschetz reduction (D'Addezio 2020), towards Kedlaya's minimal slope conjecture and the parabolicity theorem; this rests on the README's Summary and on TSU §6 and DAD §4.4.

## Not verifiable

- DEJONG98 Proposition 6.4, on which §RD.5.118 rests: recorded as uncertified and cited by locator only.
- Whether the restriction isomorphism holds for a docile isocrystal with a constituent admitting no Frobenius structure: Abe–Esnault work in the category with that condition (§1.1), and D'Addezio's Theorem 4.4.2 states the result without it, giving their Corollary 2.4 as its proof; no text read settles it.

## Source issues

- **Gap** in DAD at Theorem 4.4.2, pp. 19–20: the source says restriction to the curve is fully faithful on all docile overconvergent isocrystals, attributing it to Abe–Esnault's Corollary 2.4; it should say how to pass from their category, whose constituents admit Frobenius structures, to all isocrystals; affects a stated result.
- **Gap** in AE at Corollary 2.4, p. 12: the source assumes the curve is in "good position" with respect to `Z` and defines the term nowhere; it should say whether transversality is asked of the curve alone or of every partial intersection; affects a stated result.

## For the human reviewers

- **Not tested.** MS.1.5 rests on §RD.5.118, taken from de Jong 1998, Proposition 6.4, alone; that source is uncertified (paywalled) and no review has read it. CT11 (proof of Lemma 5.7) and OHK (Theorem 12.7) cite it for the same statement.
- **Scope.** MS.5.8 is stated for every docile isocrystal; for one with a constituent admitting no Frobenius structure its only support is the kept contract (README line 2850) and D'Addezio's Theorem 4.4.2, whose cited proof (Abe–Esnault) assumes the Frobenius condition.
