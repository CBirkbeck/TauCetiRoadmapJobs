# Review of ClassicalAdicEtaleCohomology (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `6f70bdc`. The one change is the `*Needs:*` line of the top-degree trace composition in Section 9.4, which now cites DiamondsAndVStacks §D0.19 for the Leray spectral sequence instead of the whole layer D0; the unit exists on main and states what is used. The previous review had no finding, and its one format note is applied. There is no finding, no small correction and no format note; nothing needs a human decision.

## Previous findings

- (The previous report, of `6f70bdc`, had no finding R01, R02, ….)
- N01 (format note) — repaired: "*Needs:* §8.3; §8.4; DiamondsAndVStacks §D0.19 (the Leray spectral sequence)." (Section 9.4, line 4922).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4, top-degree trace composition: `R^{2(d+e)}(g∘f)_!Λ(d+e) ≅ R^{2e}g_!(R^{2d}f_!Λ(d))(e)`, with its `*Needs:*` line after the change | Leray corner; `d=e=0`; `P¹×P¹→P¹→Spa(C,O_C)` | `E₂^{p,q}=0` for `p>2e` or `q>2d` (bound of 9.4): only `E₂^{2e,2d}` in total degree `2(d+e)`. `d=e=0`: `(gf)_!=g_!f_!` (8.3). `P¹×P¹`: `H⁴=H²(P¹,Λ(1))(…)=Λ`, rank 1 both sides. | consistent; inputs = §8.3 (composition of `f_!`), §8.4 (dimension, base change), D0.19 (Leray), bound of 9.4 (named in the route sentence) | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6f70bdc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 (top-degree trace composition) | DiamondsAndVStacks §D0.19 | yes, on main: `### D0.19 Čech-to-derived, Leray and the acyclic-basis comparison` (also unchanged at this head) | yes: the Leray spectral sequence `H^p(X, R^q f_* F) ⇒ H^{p+q}(Y, F)` of a morphism of topoi "with its bounded-below relative form", via SchemeAndStackFoundations §§2.1–2.2; the composite `R g_! ∘ R f_!` uses the relative form with §8.3 | the same unit is cited by Sections 1.5, 2.3 and 4.x of this README |
| 9.4 (top-degree bound; descent of traces along open covers; untouched lines) | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main, identical at this head: `### 0.1 Enhanced derived sheaf categories`, `### 0.2 Replacements on ringed sites`, `### 0.3 Tensor, internal Hom and derived limits`, `### 0.4 Coherent derived functors` | yes: §0.1 gives the enhanced derived category of an essentially small ringed site with its t-structure and proves presentability; §0.3 gives `⊗ᴸ_R` with unit, symmetry and colimit preservation in each variable | the two `*Needs:*` lines are unchanged since `6f70bdc`; the parentheticals ("the enhanced derived category", "presentability and the derived tensor product") match §§0.1 and 0.3 |
| 9.4 (trace for a general smooth morphism; untouched line) | EtaleCohomologyFoundations §§0.7–0.11 | yes, on main, identical at this head: `### 0.7` to `### 0.11`, the last `Algebraic smooth trace and curve duality` | yes: §0.11 constructs `Rf!Λ(d)[2d]→Λ` for separated smooth finitely presented compactifiable `f` of relative pure dimension `d` over a qcqs base, `n` invertible, from the `𝔸¹` trace normalised by `c₁(O(1)) ↦ 1` and étale-local coordinates; §§0.7–0.10 are its stated needs | unchanged since `6f70bdc`; EtaleCohomologyFoundations is on main and earlier in the merge order |

- Source locators checked against the text: 0. The change adds no locator and alters no statement; none of the fifteen sampled targets lies in the changed line or depends on it.
- Library declarations opened: 0 (the change names none). `Suggested.lean` is unchanged since `6f70bdc`.
- Cross-roadmap citations resolved: 3 (DiamondsAndVStacks §D0.19, on main, line 806 of its README; EnhancedDerivedSheaves §§0.1–0.4 and EtaleCohomologyFoundations §§0.7–0.11, on main, cited by untouched lines of 9.4); internal: Sections 8.3 and 8.4 and the opening bound of 9.4.
- Record comparison with the README at the merge base: 11 layers, none removed, retitled or added; 0 headings and 0 Lean declarations removed or added.
- Dependency check: `depcheck: 37 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. DiamondsAndVStacks is on main and earlier in the merge order.
- Elaboration of `TauCetiRoadmap/ClassicalAdicEtaleCohomology/Suggested.lean`: four `declaration uses sorry` warnings (lines 78, 96, 114, 125), nothing else.
- Pull request text against the head: "20 roadmaps" matches the 20 roadmap folders changed; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder (one route sentence and one `*Needs:*` line against main); "The generated GRH and LMFDB lists reflect the repairs" matches the changed `goals/` files. The three other open pull requests that change this folder merge cleanly with this one.
- Downstream use: not rerun (incremental re-review; no statement, hypothesis or supplier interface is altered).

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and GaloisActionOnEtaleCohomology scope sections as they bear on Section 9.4; nothing shared. Leray stays with DiamondsAndVStacks §D0.19 (through SchemeAndStackFoundations §§2.1–2.2); the bound and the trace composition stay targets of 9.4.

Source independence: changed passages only. 1 changed line compared with 0 sources: it is a list of section citations and cites no source, none shared. Locator shares not recounted and contents not compared: no layer added, removed or reordered.

Research link: the trace composition of Section 9.4 is the compatibility used to build the smooth trace and Poincaré duality for rigid and adic spaces, after Huber (1996), Zavyalov's mod-p Poincaré duality paper and Li–Reinecke–Zavyalov's relative Poincaré duality; rests on the README's Summary and the locators of Sections 9.4–9.6.

## Not verifiable

- Zavyalov, Mod-p Poincaré Duality in p-adic analytic geometry, §5.3 (the locators of the untouched statement whose needs line changed): not opened in this review; the change alters neither the statement nor its locators.
- Huber (1996): settled as uncertified; the change cites none of it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are the repository's generated lists of goal items, regenerated from the corrected READMEs, the description says so, and none of their changed lines concerns this roadmap.

## Source issues

- none

## For the human reviewers

- none
