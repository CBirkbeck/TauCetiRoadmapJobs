# Review of PivotalSpherical (pull request #6759 at 72d815f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `fe5cf37`: accepted. The small correction and the format note of the previous review are both repaired (the parenthesis on the first *Needs:* line of 6.4 is gone, and the ownership sentence now stands in `## Scope and ownership`); the pull request changed no statement of 6.4, and the rest of the change is `main`'s own (the progress report, the status page, the `core` key). No finding, no small correction and no format note; one point of process is left for a human.

## Previous findings

- C01 — repaired: the first *Needs:* line of 6.4 now ends "Tau Ceti `TauCeti.PivotalCategory`, `TauCeti.BalancedCategory`, `TauCeti.RibbonCategory`." with no parenthesis; no reading as a need for Layer 10 remains.
- N01 — repaired: 6.4 keeps the mathematics only; `## Scope and ownership` opens with "Section 6.4 owns the braiding on the split semisimple model. Consumers construct their centralizing-image functors and transport this structure."

The previous review had no finding (R).

## Verified sound

| Statement | Instances | One side | Other side | Result | Change |
|---|---|---|---|---|---|
| 6.4 braiding on the split semisimple model, single owner (the moved Scope bullet) | Fib ⊠ Fib at `V = X ⊠ X`, `θ_X = e^(4πi/5)`; BraidedFusionAndModularData §0.2 and CubicBraidAlgebrasAndPathRigidity §5.2 at this head | `θ_V = θ_X·θ_X = e^(8πi/5)`; `dim V = φ·φ = φ+1`; squared norm `φ²·φ² = 3φ+2` | §0.2 "Consume the braiding … from PivotalSpherical §6.4, transport it"; §5.2 "the braiding is part of the constructed category"; neither constructs it | Bullet true; one owner | None |
| 6.4 first *Needs:* line after the parenthesis is dropped | section graph; the three classes at the pin | 6.4 → Layer 3, 6.1, 6.2; Layer 10 no longer named | `PivotalCategory` needs `RigidCategory`; `BalancedCategory`, `RibbonCategory` need `BraidedCategory`: all listed or in Layer 3 | No cycle, nothing missing | None |

The rows for the untouched statements stand as in the previous review, of `fe5cf37`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | no other roadmap (Mathlib `Mat_`, `BraidedCategory`; Tau Ceti `TauCeti.PivotalCategory`, `TauCeti.BalancedCategory`, `TauCeti.RibbonCategory`; own Layer 3, 6.1, 6.2) | yes, at the pins | yes | the changed *Needs:* line cites libraries and own sections only |

- Source locators checked against the text: none changed; the diff since `fe5cf37` adds or alters no locator, and none of the fifteen sampled targets lies in a changed passage.
- Library declarations opened at the pin: `TauCeti.PivotalCategory` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Basic.lean`), `TauCeti.BalancedCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean`), `TauCeti.RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`); `TauCeti/CategoryTheory/Linear/DeligneProduct/` has no braided, pivotal or ribbon structure, so 6.4 restates nothing.
- Cross-roadmap: BraidedFusionAndModularData §0.2 and its `From PivotalSpherical` contract, CubicBraidAlgebrasAndPathRigidity §5.2 (*Needs:* "PivotalSpherical §§6.1, 6.2, 6.4") at this head; both consume 6.4 as the Scope bullet says.
- Dependency check: `depcheck: 148 roadmaps, 756 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PivotalSpherical/Suggested.lean`: 20 `sorry` warnings, nothing else; the file is unchanged since `fe5cf37`, no `set_option`. No change outside the pull request's three folders and its fingerprint record.
- Record against the README at the merge base: no layer, heading or declaration removed, retitled or added; 6.4 keeps its id and subject. Fingerprints: `PivotalSpherical.6.4` recorded `strengthened` and read so by the check, which is right (new braided, ribbon and squared-norm targets); `metadata.toml` has `core = true`, as on `main`.
- Pull-request text: "The PivotalSpherical and BraidedFusionAndModularData edits supply the split-model braiding, componentwise pivotal/ribbon structure and Deligne-product comparison" agrees with the head; the change since `fe5cf37` in this folder alters nothing the text describes.
- Filed text: none found.

Overlap check: read BraidedFusionAndModularData, OcneanuRigidity, PresentationsOfMonoidalCategories, DistinguishedObjectsAndQuasiHopfIntegrals; the braiding of the split semisimple Deligne product is owned by 6.4 here and consumed by BraidedFusionAndModularData §0.2 (single owner); the finite product stays with FiniteTensorAndExactModuleCategories §0.4. The four other open pull requests that change this roadmap merge cleanly with this head.

Source independence: changed passages only; 2 passages compared (the shortened *Needs:* line and the Scope bullet), neither taken from a source; largest share egno; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 6 is Etingof–Nikshych–Ostrik (2005, Theorem 2.3, Proposition 8.23) and Layer 10 Henriques–Penneys–Tener (2015, Proposition A.4); the product structures added to 6.4 feed the factorizability functor `C ⊠ C^rev → Z(C)` of Drinfeld–Gelaki–Nikshych–Ostrik (2010) planned in BraidedFusionAndModularData. README summary and `eno`, `hpt`, `egno`.

Scope: mainstream mathematics — tensor categories; headlines in Etingof–Nikshych–Ostrik, Ann. of Math. 162 (2005) 581–642 (journal page), Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys and Monographs 205 (2015, title page), Henriques–Penneys–Tener, Doc. Math. 21 (2016, arXiv journal reference); no source by the pull request's author; the change repairs a review.

## Filed text

Filed text: none found.

## Not verifiable

- `freyd-yetter`: settled as uncertified; no changed passage cites it.
- The venue of [DGNO] (Selecta Math. 16, 2010, as the README gives it): the publisher's page asks for a sign-in; it carries no headline target and no changed passage.

## Source issues

- none

## For the human reviewers

- The pull request extends the existing unit 6.4 of a roadmap on `main` (README lines 246–268) with new targets for another roadmap's use, instead of adding a new unit at the end of Layer 6. Whether that form is acceptable is yours to decide.
