# Review of RefinedTraceMethods (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of 48 changed lines since `84083f4`: the change is the merge of `main`, which in this folder brings only the generated `STATUS.md` and `PROGRESS.md`; `README.md` and `Suggested.lean` are unchanged, and the folder still differs from `main` by the same four re-pointed citations of EnhancedDerivedSheaves §§E5:spectra-comparison.1–.2. Accepted with no finding: the two cited sections still stand at this head with the statements the citations use, the negative cyclic sequence the new status text reports agrees with §1.4, the dependency check and the elaboration pass. The previous review had no finding to repair. Two small corrections (both about untouched text) and one format note remain, none blocking; nothing new is left for a human to decide.

## C01 — Untouched text: README, citations of AInfCohomology §AI.7.2 (lines 539 to 4146): four Lean names are attributed to AInfCohomology, which declares none of them

`AInf.Trace.tate`, `AInf.Trace.tateFinite`, `AInf.Trace.tateOrbit` and `AInf.Trace.completedTateComparison` appear at README lines 539, 821, 825, 1193, 1197, 1258, 1380, 1418, 2102, 2331 and 4146. A reader who searches for them to find the supplier's statement finds nothing: AInfCohomology's README and `Suggested.lean` at this head contain no `AInf.Trace` name, and the pinned Tau Ceti has none either. §AI.7.2 does state the objects, in its unit *Circle actions, homotopy fixed points and Tate constructions*.

A separate pull request could cite that unit by its title, as line 4146 already does, or write the names in prose as proposed names. The change under review does not touch these lines.

## C02 — Untouched text: README §2.11, *Needs:* line of the genuine G-spectra unit (line 930): BordismFormalGroups §F6.5 states no free contractible G-CW space

The line cites "BordismFormalGroups §F6.5 (the free contractible bar G-CW space for the Check)". A reader who opens F6.5 to find the space EG that the C₂ Check uses finds none: F6.5 builds Borel actions as projective BG-diagrams of spectra, and the BordismFormalGroups README at this head mentions a free contractible G-CW space nowhere. No stated result is touched, since only the Check uses the space.

A separate pull request could name the space in the Check itself (for C₂, the infinite sphere with the antipodal action, which needs no supplier) and drop the clause, or cite a section that states EG. The change under review does not touch this line.

## N01 — The *Needs:* lines beside three of the re-pointed citations still cite the whole layer E5:spectra-comparison

The prose of §2.1 (line 444), the relative THH unit of §2.6 (line 666) and §2.11 (line 885) cite §E5:spectra-comparison.2, .1 and .2, while their *Needs:* lines (468, 684 and 903) cite the layer. That is true, and the description says such citations stay layer citations; but it makes the relative THH unit wait on the concrete-spectra comparison of .2. The three lines could name .2, .1 and .2.

## Previous findings

- none: the previous report (of `84083f4`, accepted) had no finding. Its two small corrections and its format note concern text this change does not touch; they are written again above as C01, C02 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result/change |
|---|---|---|---|
| §1.4, the long exact sequence for HC⁻ (cited by the changed status text as `HH_{n−1} → HC⁻_n → HC⁻_{n−2} → HH_{n−2}`) | Reindexing against §1.4; M = k; n = 0, 1, 2 | §1.4: `HC⁻_{n+2} → HC⁻_n → HH_n → HC⁻_{n+1}`; shift n by −2 and use `HH_{n−1} → HC⁻_n`: same sequence. k: `HC⁻_*` = k[u], HH = k in degree 0. | Pass. |
| Same, the criterion "u is an isomorphism `HC⁻_n → HC⁻_{n−2}` when `HH_{n−1}` = `HH_{n−2}` = 0" | k at n = 0, 2, 1 | n=0: k → k, both HH vanish, iso. n=2: 0 → k not iso, `HH_0` = k ≠ 0. n=1: 0 → 0 iso although `HH_0` ≠ 0 (criterion sufficient only). | Pass; agrees with §1.4's Checks `HC⁻_2(k/k)` = 0, `HC⁻_n(k/k)` = k for n ≤ 0 even. |
| EnhancedDerivedSheaves §E5:spectra-comparison.1, `Mod_{HR}(Sp) ≃ D(R)` (cited at lines 666, 4137; its *Needs:* line changed since `84083f4`) | R = ℤ, M = N = ℤ/p; R = 0 | `Hℤ/p ∧_{Hℤ} Hℤ/p`: π₀ = π₁ = ℤ/p; `ℤ/p ⊗ᴸ ℤ/p`: H⁰ = H⁻¹ = ℤ/p. R = 0: both sides zero. | Pass; statement unchanged, stated for every commutative R. |

The rows of the previous review for untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 Spectra with an action of a group (line 444) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes (EnhancedDerivedSheaves README line 1947) | yes | Symmetric monoidal `DK(SpΣ, W_st) ≃ Sp`, sphere unit, shifts, mapping spectra; text unchanged since `84083f4`. |
| §2.6 THH relative to an `E_∞-ring` (line 666) | EnhancedDerivedSheaves §E5:spectra-comparison.1 | yes (line 1931) | yes | Stated for every commutative R; only its *Needs:* line grew since `84083f4`. |
| §2.11 Orthogonal spectra (line 885) | EnhancedDerivedSheaves §E5:spectra-comparison.2 | yes (line 1947) | yes | As for §2.1. |
| Supplier contract, EnhancedDerivedSheaves bullet (line 4137) | §E5:spectra-comparison.1 | yes (line 1931) | yes | Symmetric monoidal clause present. |

- The change: `README.md` and `Suggested.lean` are byte-identical to `84083f4`; `STATUS.md` and `PROGRESS.md` are those of `main` (the folder differs from `main` in `README.md` only, 4 insertions and 4 deletions). No statement, heading, layer, declaration or supplier changed.
- Supplier at this head: EnhancedDerivedSheaves changed since `84083f4` (a new §E5:abstract.6, list lines, the *Needs:* line of §E5:spectra-comparison.1); the statements of §§E5:spectra-comparison.1 and .2 were read again and are unchanged.
- Source locators checked against the text: none new (the diff adds no locator); the three of the previous review stand.
- Library: the pinned Tau Ceti (`f98bd9c`) has `TauCeti/Algebra/Homology/MixedComplex/NegativeCyclic.lean` and `SBI.lean`; the generated status is keyed to a later Tau Ceti revision (`2e5ce2b`) and is `main`'s file, so its declaration links were not compared with the pin.
- Automatic checks: all passed on this head, with a note on the bare `import Mathlib` (never a finding). Dependency check output: `depcheck: 24 roadmaps, 117 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. No `gap:` token and no "must provide".
- Elaboration: `lake env lean` on `TauCetiRoadmap/RefinedTraceMethods/Suggested.lean` exits 0 with no output. The file (33 lines, unchanged) declares nothing and its docstring names the headlines as not statable, so no binder comparison or one-tactic probe applies.
- Record and pull request text: 9 layers at the merge base and 9 here; nothing removed. The description's entry "EnhancedDerivedSheaves: E5:spectra-comparison → 2", its sentence on single-section citations and "against `main` it changes 87 READMEs" match this head (87 READMEs, plus five `Suggested.lean` files the description names, all in folders the pull request owns). The other open pull request that changes this folder merges cleanly with this head.
- Seeded sample: none of the 15 targets lies in a changed or affected passage (no README passage changed).

Overlap check: read RefinedTraceMethodsPartII, HabiroCohomologyFoundationsPartII, HabiroCohomologyFoundations; nothing shared. The change adds no object.

Source independence: changed passages only. The diff changes no passage of the README or of `Suggested.lean` (the two changed files are generated status text with no source locator), so 0 passages were compared; largest share w, 66 of 318 locators. Contents not compared: the diff adds, removes or reorders no layer.

Research link: the layers state the trace theorems of Dundas–Goodwillie–McCarthy (1997) and Clausen–Mathew–Morrow (2018), the Cartier description of Antieau–Nikolaus (2018), Wagner's q-Hodge comparison over ku (2025) and the Beilinson square of Antieau–Mathew–Morrow–Nikolaus (2020). The line rests on the README's overview and the sources cmm, an, ammn and w.

## Not verifiable

- The page of bms Lemma 2.5 cited in §2.6 (p. 15) is a page of the arXiv version; the cached text is the published version, where the lemma has the same number. The page of that untouched locator was not compared.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the 91 other files of this pull request, all in the folders the pull request owns and each with a review of its own; the worker's run passed it.

## Source issues

- none

## For the human reviewers

- **Scope/Licence (unchanged by this pull request).** The source with the largest share of locators, `w` (66 of 318), is a 2025 arXiv preprint (Wagner); `d-thesis` is a 2025 Ph.D. thesis.
