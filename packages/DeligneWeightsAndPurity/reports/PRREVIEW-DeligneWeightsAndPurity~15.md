# Review of DeligneWeightsAndPurity (pull request #7284 at 79dc593)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7bd4391`. The change is one citation in `## Downstream consumers` of the README (`§AL.3` narrowed to `§AL.3.11`); it adds no section, target, source or Lean declaration, and the 11 layers of the README on main are all kept. I checked the new citation against AutomorphicLFunctionsAndLocalFactors at this head, the statement it relies on (§7.15) against Weil II, the dependency and section checks, and the elaboration of `Suggested.lean`. Accepted with one small correction (the narrowed citation names the wrong sections for the subject of its sentence) and no format note; nothing is left for a human to decide.

## C01 — The consumer sentence now sends "unramified pure realizations and tensor cohomological determinants" to §AL.3.11, but those are §§AL.3.10.14–AL.3.10.15

A reader who follows the sentence in `## Downstream consumers` (README line 2913), "AutomorphicLFunctionsAndLocalFactors §AL.3.11 uses DWP.7 for its unramified pure realizations and tensor cohomological determinants", lands on "The weight-facing acceptance suite", which neither constructs the realization nor states the determinant formula. In AutomorphicLFunctionsAndLocalFactors at this head, the unramified pure realization theorem is §AL.3.10.14 (its prerequisites name DWP.0–DWP.1 and DWP.5–DWP.7) and the tensor cohomological determinant is §AL.3.10.15 (it names §§6.4 and 7.8). §AL.3.11 does use Layer DWP.7, but only through §7.15(i), applied to the curve factors of `ℱ₁⊗ℱ₂∨`; its `*Needs:*` line lists §§0.17, 1.7, 1.10, 6.4, 7.15 and 10.1–10.3. On main the sentence said `§AL.3`, which covered all three.

The smallest repair is to name the sections the sentence is about, for instance: "AutomorphicLFunctionsAndLocalFactors §§AL.3.10.14–AL.3.10.15 use DWP.7 for the unramified pure realization and the tensor cohomological determinant, and its §AL.3.11 uses §7.15 for the curve factors of its acceptance suite."

## Previous findings

- The earlier report on file for this folder reviewed another pull request (a citation of §5.13) and had no finding, small correction or format note; nothing carries over.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §7.15(i)–(ii), which the changed sentence's consumer §AL.3.11 applies | `ℙ¹` over `𝔽_q`; elliptic curve; `ℱ₀ = ℚ_ℓ(−1)` on `ℙ¹` | `ℙ¹`: `H⁰` eigenvalue 1 (weight 0), `H²` eigenvalue `q` (weight 2), factors `1−t`, `1−qt` integral; `E`: `1−at+qt²`, roots of modulus `q^(1/2)`; twist: `n=2`, `H⁰` weight `2 = n+0` | pass |
| §7.15(i) with pure lisse coefficients | upper bound (3.3.4) `≤ n+i`, lower bound (3.3.5) `≥ n+i`, proper so `H_c = H` | both bounds meet at `n+i`; real `ι`-weights by (3.3.10), which keeps (3.3.4)–(3.3.6) apart from integrality | pass |
| Changed sentence, line 2913: "§AL.3.11 uses DWP.7" | `*Needs:*` of §AL.3.11 at this head | lists §7.15, a section of Layer DWP.7: true; "its unramified pure realizations and tensor cohomological determinants" are §§AL.3.10.14–AL.3.10.15 | C01 |
| Description: citations to whole layers replaced by specific sections (this folder) | diff of the folder | 1 line: `§AL.3` → `§AL.3.11`; 0 headings, 0 Lean declarations changed | pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers (not a `*Needs:*` line) | AutomorphicLFunctionsAndLocalFactors §AL.3.11 | yes, at this head (`### AL.3.11 The weight-facing acceptance suite`) | partly: it uses §7.15 of DWP.7; the realization and determinant are §§AL.3.10.14–AL.3.10.15 | C01; a consumer note, no supplier edge |

- Source locators checked against the text: 2 (WII Corollaire (3.3.9) and (3.3.11), both on printed p. 207; WII lines 2676–2692), plus (3.3.4)–(3.3.6) and (3.3.10) for the route of §7.15(i). Of the seeded sample only §7.15 bears on the change; the other 14 targets lie in untouched, unaffected text.
- Library declarations opened: 0 (no Lean declaration or library citation is changed).
- Cross-roadmap citations resolved: 1 (the table above), against AutomorphicLFunctionsAndLocalFactors as this pull request leaves it; that roadmap's own citations of DeligneWeightsAndPurity (§§0.17, 1.7, 1.10, 6.4, 7.8, 7.15, 8.1–8.2, 8.9, 8.11–8.12, 10.1–10.3) all name existing headings here.
- Record: 11 layers at the merge base and at the head, none removed or retitled; no item, id or Lean declaration removed. `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 52 roadmaps, 185 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7bd439154ab7`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DeligneWeightsAndPurity/Suggested.lean`: 5 `sorry` warnings (lines 83, 97, 112, 155, 180), no error; the file is unchanged against main, so the `#check` comparison and the one-tactic probe were not repeated.
- Changes outside the folder: 25 other README files, each in a roadmap folder that is this pull request's own; nothing outside `TauCetiRoadmap/`.
- Pull request text: the title and the first bullet ("Replace whole-layer and multi-layer citations … with the specific results each roadmap uses") cover this folder's one-line change; no sentence of the description is contradicted by this folder.

Overlap check: read LefschetzPencilsAndVanishingCycles, FourierDeligneTransform, EtaleDualityAndPerverseSheaves; nothing shared. Each names DeligneWeightsAndPurity as the owner of weights and purity and cites it; the change moves no ownership.

Source independence: changed passages only; 1 passage compared with 1 source (the changed sentence is a cross-roadmap pointer with no source wording; §7.15 beside WII (3.3.9)–(3.3.11): own words, statement restructured into three parts), none shared; arrangement not compared (no layer added, removed or reordered); largest share WII as on main.

Research link: the roadmap states Deligne's Weil I and Weil II (1974, 1980) with Laumon's Fourier-transform route; §7.15 is Weil II (3.3.9), which Lafforgue's function-field Langlands realization and its Rankin–Selberg determinants use. Rests on the README's references and the WII text read here.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are in P. Deligne, La conjecture de Weil II, Publ. Math. IHÉS 52 (1980), venue read from the cached text's running head and pagination (p. 207); the pull request's author is not an author of any source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
