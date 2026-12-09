# Review of EulerSystemsAndKolyvaginSystems (pull request #4800 at 9e9b31c)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `7de5ab8` (0 lines), so this round read the pull request's title and description against this head and checked the one change made elsewhere, in IntegralIwasawaTheory §0.2a, which §8.1 here cites. The description's account of this folder is correct: §8.1 now consumes the multivariate tower and finite-layer interface of IntegralIwasawaTheory §§0.2a–0.2b, the dependencies and a supplier contract are updated, and no section is removed or renumbered. Accepted, with no finding, no small correction and no format note; one licence point and one untested source remain for the human reviewers.

## Previous findings

The previous review (of `7de5ab8`) had no finding (no R01), no small correction and no format note; nothing was left to repair, and the folder is byte-identical to the one it read.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| IntegralIwasawaTheory §0.2a (changed; cited by §8.1 and its supplier contract): the Pontryagin dual of the discrete Prüfer group `ℚ_p/ℤ_p` is `ℤ_p` | `p=2`, levels `n=1,2`; wrong model "Prüfer group is self-dual" | dual of `½ℤ_2/ℤ_2` has 2 characters; of `¼ℤ_2/ℤ_2`, 4, `χ_a(x)=e^{2πi a x}`; restriction depends on `a mod 2`; limit `ℤ_2`. Self-dual model fails: dual of discrete is compact | true; the directed-union duality it uses is LocallyCompactAbelianGroups §1.7 on `main` | none |
| §8.1 contract: uniform layers `K_n` have Galois groups `(ℤ/pⁿℤ)^d`, compatible with restriction; finite intermediate fields lie in some `K_n` | `d=1,n=1`; `d=2,n=1`; `n=0`; degree `p^a` | orders `p`, `p²`, 1; a quotient of order `p^a` is killed by `p^a`, so the field lies in `K_a` | true; IntegralIwasawaTheory §0.2b at this head still states both (unchanged since `7de5ab8`) | none |
| Description: "No existing section of either roadmap is removed or renumbered" (this folder) | headings and layers of the README at the merge base against this head | 0 headings removed, 1 added (the supplier contract "From IntegralIwasawaTheory §§0.2a–0.2b"); 9 layers before, 9 after, none retitled; 0 Lean declarations changed | true | none |
| Description: §8.1 "now consumes the general multivariate tower and finite-layer API"; dependencies and supplier contracts updated | the folder's change against the base (10 insertions, 6 deletions) | §8.1 gains the `MvZpExtension p I K K∞` sentence and two suppliers in its `*Needs:*` line; Layer 8 dependencies gain the same two; one contract added; three reference entries gain links | true | none |

The rows for the untouched statements stand as in the previous review, of `7de5ab8`.

- Source locators checked against the text: 0. The folder did not change; none of the fifteen seeded targets lies in a changed passage.
- Cross-roadmap citations resolved: IntegralIwasawaTheory §§0.2a, 0.2b, 0.3, 0.4 and 2.7a exist at this head under those numbers; ModularIwasawaMainConjecturesPartII §0.1 at this head cites §§0.2a–0.2b and 2.7a as the description says; LocallyCompactAbelianGroups §§1.4, 1.7 and 3.2 on `main` (1.7 covers directed unions and projective limits).
- Library at the pin: no file of the pinned Tau Ceti declares `ZpExtension`, which agrees with the description's sentence that it is not available at the current pins; the pins are unchanged by the pull request.
- Record: against the merge base no layer, section or item of this roadmap is removed, retitled or renumbered.
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Outside this folder the pull request changes only IntegralIwasawaTheory and ModularIwasawaMainConjecturesPartII, which are its own.
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean` (unchanged): two warnings, both `declaration uses sorry` (102:8, 120:8). No headline statement is added, removed or restated.
- The title and description read against this head: no sentence contradicted. The title names IntegralIwasawaTheory, the roadmap the pull request mainly extends; the description states the change to this folder and that nothing in it is removed or renumbered. Its bullets on §§0.2a, 0.2b, 0.3–0.4 and 2.7a match the sections at this head, including the Prüfer-group duality now stated as a target of §0.2a.

Overlap check: read SelmerIwasawaCohomology (§3.0), HeegnerPointEulerSystems and ModularIwasawaMainConjecturesPartII (§0.1 at this head), with IntegralIwasawaTheory §§0.2a–0.2b; the `Z_p^d`-tower carrier and its layers are owned by IntegralIwasawaTheory §0.2b and cited here; the multivariable completed group algebra and its quotient ideals by SelmerIwasawaCohomology §3.0; admissibility (no finite prime splits completely) stays with §8.1 here. EulerSystemsCyclotomicMainConjecture was not reread: nothing it names changed. Eight other open pull requests change this roadmap and all merge cleanly with this one; no cited id is dropped by an open pull request, and this one drops none.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources. Largest share of locators: Rubin, Euler Systems, not legally readable here. Arrangement not compared (no layer added, removed or reordered).

Research link: The roadmap formalises the Euler-system and Kolyvagin-system bounds on Selmer groups of Rubin (2000), Mazur–Rubin (2004, 2016) and Howard (2004), with the higher-rank theory of Burns–Sano and Burns–Sakamoto–Sano (2018); Layer 8 gives Rubin's Iwasawa divisibilities (Theorems II.3.2–II.3.8) over `Z_p^d`-towers. Rests on the README's layers and References.

## Not verifiable

- Rubin, Euler Systems, Definition II.1.1(ii), cited in §8.1: no copy on an author's or publisher's page could be read. Nothing in the folder changed.
- The description's sentence that this pull request and #3027 add a reference at the same place of the IntegralIwasawaTheory README: the head of #3027 was not read; it concerns that folder, not this one.

## Source issues

- none

## For the human reviewers

- **Licence.** `README.md`, References: the Rubin "Euler Systems" links point to the Arizona Winter School note archive (which lists the draft under Rubin's name) and to W. Stein's page, the Mazur–Rubin link to C. Cornut's page; publisher records are linked beside them.
- **Not tested.** Rubin's "Euler Systems", the source with the largest share of locators and the one §8.1 cites, could not be read legally; §8.1 was checked by computation and against the supplier sections only.
