# Review of PotentialAutomorphyInfrastructure (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7ae4c71` (0 lines), so this round read the pull request's title and description against the head. No sentence of them is contradicted by the head, and the folder's own change (the whole-layer citation of AL.3 replaced by §AL.3.7.1 in four places, and the five AG2 layers written as layers) is covered by the first bullet. Accepted, with two small corrections and no format note, neither blocking: one sentence of the description does not say which roadmap it is about, and one remark carried from the previous review on untouched text. Nothing is left for a human to decide.

## C01 — The description's sentence on the finite Euler correction does not say which section it changes

The third bullet of the description opens "Point `ModularSymbolsPadicLFunctions` to the ordinary GL₂ interpolation factor (§AL.5.4.1) and complex stabilization coefficient (§AL.5.2.2)" and goes on "Cite the finite Euler correction (§AL.5.1.1) and existing library APIs for stabilization." A reader takes the second sentence to be about ModularSymbolsPadicLFunctions as well, but that README does not cite §AL.5.1.1 at this head (no occurrence, on `main` or here). What the head shows is a new `*Needs:*` line in AutomorphicLFunctionsAndLocalFactors §AL.5.2.2 itself, citing §AL.5.1.1, Mathlib `LSeries` and `LSeriesSummable`, and four Tau Ceti declarations for level raising and the `U_p` coefficient criterion.

The text that would be right: "In `AutomorphicLFunctionsAndLocalFactors` §AL.5.2.2, add a `*Needs:*` line citing the finite Euler correction (§AL.5.1.1) and the existing library APIs for stabilization."

## C02 — Untouched text: README, `*Needs:*` lines of Layer 0 (lines 418 and 432): three supplier lists carry no section sign

Carried from the previous review; the pull request does not change these lines, so this is for a separate pull request. Three lists of another roadmap's sections follow the roadmap's name with no sign: "ReductiveGroups L7 and L9", "IgusaVarietiesAndTorsionConcentration IG.5.1, IG.6.6a–IG.6.6b, IG.7.4, IG.7.6 and IG.7.14" and "ArithmeticLocallySymmetricSpaces ALS.1, ALS.4 and ALS.5a". The repository's reader of these lines is sure only of the first id of such a list and would drop the later ones if this roadmap ever had a section of the same number. No section of this roadmap has such an id today (its sections are numbered 0.1–5.x), so no edge is lost at this head.

The repair is a sign in each: "ReductiveGroups Layers 7 and 9", "IgusaVarietiesAndTorsionConcentration §§IG.5.1, IG.6.6a–IG.6.6b, IG.7.4, IG.7.6 and IG.7.14", "ArithmeticLocallySymmetricSpaces §§ALS.1, ALS.4 and ALS.5a".

## Previous findings

The previous report had no finding; its one non-blocking remark:

- C01 (previous) — not repaired: "Tau Ceti ReductiveGroups L7 and L9 … IgusaVarietiesAndTorsionConcentration IG.5.1, IG.6.6a–IG.6.6b, IG.7.4, IG.7.6 and IG.7.14"; "ArithmeticLocallySymmetricSpaces ALS.1, ALS.4 and ALS.5a". Untouched text, written again as C02.

## Verified sound

Citations of the passages this pull request changes in the folder, each opened in the cited roadmap at this head and on `main`:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes, heading "AL.3.7.1 The analytic proof of strong multiplicity one", same heading on `main` | yes | cuspidal `π₁,π₂` of `GL_n(𝔸_K)`, K a number field, isomorphic at finite places outside a finite set ⇒ `π₁≅π₂`; the route of 2.3 uses exactly this for `Π^σ ≅ Π` |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes | same use as 2.3 |
| Layer 2 Dependencies | AutomorphicGaloisRepresentationsPartII Layers AG2.0, AG2.2, AG2.5, AG2.6 and AG2.7 | yes, five headings "## Layer AG2.0", "AG2.2", "AG2.5", "AG2.6", "AG2.7" | yes | same five ids as on `main`, now written as layers |

Adversarial table (the change since `7ae4c71` alters no statement; rows for the statement the pull request's changed text cites):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| AL.3.7.1 as cited by 2.3 | n = 1; cyclic prime degree with generator σ; function field | n = 1: two Hecke characters equal on almost all `K_v^×` agree on a dense subgroup of the idele class group, hence are equal. Prime degree: `Π^σ_w ≅ Π_w` at all w unramified over F, a cofinite set of finite places, so the hypothesis holds over E. Function field: excluded by the supplier; E is CM or totally real, a number field | hypotheses cover the use | none |
| 2.3 soluble base change, E = F | identity extension | composition series empty; both `π_E = π` and `π_F = Π`; weights `λ_{E,τ} = λ_τ`; local identity is `rec(π_v) = rec(π_v)` | consistent | none |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

- Folder since `7ae4c71`: 0 changed lines. Against the merge base: 10 lines of the README (6 insertions, 4 deletions), 0 headings, 0 layers and 0 Lean declarations removed, added or retitled.
- Cross-roadmap citations resolved: 3 (table above), at this head and on `main`.
- Dependency check: `depcheck: 169 roadmaps, 977 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/PotentialAutomorphyInfrastructure/Suggested.lean`: no output, exit 0; the file (36 lines, unchanged) states no declaration, has no `sorry` and no `set_option`. `metadata.toml` has `core = true`.
- Changes outside the folder: 34 README files, all in the roadmap folders the pull request lists as its own, and its fingerprint-change record; nothing else.
- Pull-request text: title and nine bullets read against the head. Checked at the head: §AL.3.7.1, §AL.5.1.1, §AL.5.2.2 and §AL.5.4.1 are headings of AutomorphicLFunctionsAndLocalFactors; ModularSymbolsPadicLFunctions cites §§AL.5.2.2 and AL.5.4.1; AutomorphicGaloisRepresentations §0.7 has the §3.10 need and §3.14 cites §§AL.3.6.1 and AL.3.6.3; ModularityAndLanglandsExtensions gains the heading 3.17a (the only numbered section the pull request adds, and the description states it); PeriodsAndSpecialValues §PS.1.1 cites AnalyticNumberTheoryPartI §2.3a; SmoothRepresentationsOfLocalGroupsPartII §3.8 points to its supplier contracts. One sentence is unclear (C01); none is contradicted. The merge-order paragraph names the open pull request whose head conflicts with this one (in PeriodsAndSpecialValues) and gives an order.
- Seeded sample: none of its fifteen targets lies in a changed or affected passage; no source locator changed, so none was opened.
- Filed text: none found.

Overlap check: read PotentialAutomorphyInfrastructurePartII, CrystallineLocalGlobalCompatibilityCM, AutomorphicGaloisRepresentationsPartII, PotentialModularityAndCompatibleSystems; the change adds no object, and strong multiplicity one stays with AutomorphicLFunctionsAndLocalFactors, soluble base change and descent with this roadmap (2.3).

Source independence: changed passages only; 0 passages compared with 0 sources (nothing in the folder changed since `7ae4c71`, and the pull request's own text there is citations of other roadmaps, no source wording); largest share of locators not recounted and contents not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap supplies the inputs to the two automorphy lifting theorems of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023) for `GLₙ` over CM fields, and the soluble base change and compatible-system lemmas of potential automorphy; from the README's summary and its reference list.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are those of Allen et al., Potential automorphy over CM fields, Annals of Mathematics 197 (2023), 897–1113, the venue as the README's reference list gives it (cited pages 1070–1072 lie in that range); not opened at the publisher.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds of the fingerprint changes in the pull request's record file under `goals/fingerprint-changes/`: no fingerprint report could be made for this head, so the kinds were not checked and are not guessed.

## Source issues

- none

## For the human reviewers

- none
