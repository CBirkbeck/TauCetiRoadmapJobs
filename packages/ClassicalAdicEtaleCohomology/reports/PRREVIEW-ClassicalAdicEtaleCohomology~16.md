# Review of ClassicalAdicEtaleCohomology (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `36dba3e`. The change is in Section 9.4 only: the item "the relative 2d bound above" leaves the `*Needs:*` line of the top-degree trace composition and becomes a sentence naming the top-degree bound of the same section; that sentence is true, the bound covers the use, and the three remaining citations of the line resolve. No statement, heading or Lean declaration changes. There is no finding and no small correction; one format note, not blocking. Nothing needs a human decision.

## N01 — The rewritten `*Needs:*` line of Section 9.4 cites `DiamondsAndVStacks` by layer, where the unit it uses is §D0.19

The top-degree trace composition (line 4922) uses the Leray spectral sequence of a composite, which `DiamondsAndVStacks` states in §D0.19 (Čech-to-derived, Leray and the acyclic-basis comparison); other sections of this README (1.5, 2.3) cite that unit by its number. Since the line is being rewritten, "`DiamondsAndVStacks`, §D0.19" would give the implementer one unit instead of a layer of more than twenty.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.4, new sentence: the composition uses "the relative top-degree bound proved above in this section" | the opening target of 9.4 (line 4888) against the hypotheses of the composition target (line 4908) | bound: `f` partially proper rigid of relative pure dimension `d`, every `ℤ/n`-sheaf, every `n`; use: smooth partially proper taut, `n` invertible in `K`. Covered for `f` and for `g`. | true | none |
| 9.4, top-degree trace composition: `R^{2(d+e)}(g∘f)_!Λ(d+e) ≅ R^{2e}g_!(R^{2d}f_!Λ(d))(e)` | Leray corner; `d=e=0`; `P¹×P¹→P¹→Spa(C,O_C)` | `E₂^{p,q}=0` for `p>2e` (bound for `g` on the sheaf `R^q f_!Λ`) or `q>2d`: corner `E₂^{2e,2d}` survives alone. `d=e=0`: `(gf)_!=g_!f_!` (8.3). `P¹×P¹`: `H⁴=H²(P¹,R²f_*Λ(1))(1)=H²(P¹,Λ(1))=Λ`, both sides rank 1. | consistent | none |
| 9.4, `*Needs:*` of the composition after the change | each remaining item opened | Section 8.3: composition `(g∘f)_! = g_! ∘ f_!` for partially proper taut maps and `R⁺f_!`; Section 8.4: dimension and base change; D0: Leray. The dropped item is a target of 9.4 itself. | complete | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 (top-degree trace composition) | `DiamondsAndVStacks`, layer D0 | yes, on main: `## Layer D0: spectral, categorical and size foundations` | yes: §D0.19 gives the Leray spectral sequence with its bounded-below relative form | cited by layer; N01 |
| 9.4 (top-degree factorization and descent of traces along covers; untouched text) | `EnhancedDerivedSheaves`, §§0.1–0.4 | yes, on main: `### 0.1 Enhanced derived sheaf categories` to `### 0.4 Coherent derived functors` | yes: §0.1 gives the enhanced derived category of a ringed site with its t-structure and presentability, §0.3 the derived tensor product | the diff does not touch these two needs lines |
| 9.4 (affine-space trace; untouched text) | `EtaleCohomologyFoundations`, §§0.7–0.11 | yes, on main: `### 0.7` to `### 0.11 Algebraic smooth trace and curve duality` | yes: §0.11 gives the trace of a separated smooth compactifiable map of relative pure dimension `d`, built from `𝔸¹`, étale-local coordinates and the `ℙ¹` normalization | the diff does not touch this needs line |

- Source locators checked against the text: 0. The change adds no locator and alters no cited statement; the fifteen sampled targets lie outside Section 9.4's changed passage and outside what it affects.
- Library declarations opened: 0 (the change names none). `Suggested.lean` is unchanged; its five elaborated signatures were compared with the README at the earlier acceptance and nothing they state is touched.
- Cross-roadmap citations resolved: 3 (`DiamondsAndVStacks` D0, `EnhancedDerivedSheaves` §§0.1–0.4, `EtaleCohomologyFoundations` §§0.7–0.11, all on main); internal citations resolved: Sections 8.3 and 8.4 and the opening target of 9.4.
- Record comparison with the README at the merge base: 11 layers, none removed, retitled or added; 0 headings and 0 Lean declarations removed or added.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ClassicalAdicEtaleCohomology/Suggested.lean`: four `declaration uses sorry` warnings (lines 78, 96, 114, 125), nothing else.
- Pull request text against the head: "20 roadmaps" matches the 20 roadmap folders changed; "adds no roadmap targets and introduces no new mathematical statements" holds for this folder (one route sentence, one `*Needs:*` item moved into it). The three other open pull requests that change this folder merge cleanly with this one.
- Downstream use: not rerun (a review of a change; no statement, hypothesis or supplier interface is altered).

Overlap check: read AdicEtaleGeometry, EtaleCohomologyFoundations and GaloisActionOnEtaleCohomology scope sections as they bear on Section 9.4; nothing shared. The change moves no ownership: the top-degree bound and the trace composition stay targets of 9.4, and Leray stays with DiamondsAndVStacks §D0.19.

Source independence: changed passages only. 1 added sentence compared with 0 sources: it refers to a target of the same section and cites no source, none shared. Locator shares not recounted and contents not compared: no layer added, removed or reordered.

Research link: the trace composition of Section 9.4 is the compatibility used to build the smooth trace and Poincaré duality for rigid and adic spaces, after Huber (1996), Zavyalov's mod-p Poincaré duality paper and Li–Reinecke–Zavyalov's relative Poincaré duality; rests on the README's Summary and the locators of Sections 9.4–9.6.

## Not verifiable

- Zavyalov, Mod-p Poincaré Duality in p-adic analytic geometry, Lemma 5.3.2 and §5.3 (the locators of the untouched statements the new sentence points to): not opened in this review; the change alters neither the statements nor their locators.
- Huber (1996): settled as uncertified; the change cites none of it.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`; these are the repository's generated lists of goal items, regenerated from the corrected READMEs (held items cleared, fingerprints and needs updated), the description says so, and none of their changed lines concerns this roadmap.

## Source issues

- none

## For the human reviewers

- none
