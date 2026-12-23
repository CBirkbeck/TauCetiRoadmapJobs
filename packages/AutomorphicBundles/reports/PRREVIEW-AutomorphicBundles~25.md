# Review of AutomorphicBundles (pull request #6376 at 46f2fb3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed in the folder since `7263ed5`. All of them come from a merge of `main` (the generated `STATUS.md`, a new entry of `PROGRESS.md`, and the line `core = true` of `metadata.toml`); `README.md` and `Suggested.lean` are unchanged, so the pull request's own change is still the one added section, §0.11, which the previous review accepted. The previous report had no finding; no finding and no small correction arises here, so the folder is accepted. Three format notes are carried, none blocking, and nothing is left for the human reviewers.

## N01 — The supplier-contract row for SchemeAndStackFoundations does not name §1.1a, which 0.11 uses

The `*Needs:*` line of 0.11 cites SchemeAndStackFoundations §§1.1, 1.1a and 1.16; the row of that roadmap in `## Exact supplier contracts` (line 6039) lists §§1.1, 1.15–1.16, 1.22–1.23, 2.6, 2.18, 4.8–4.9. A sentence at the end of that row naming §1.1a (effective descent of affine morphisms, used by 0.11) would complete it.

## N02 — Untouched text: the page range of the Diamond locator in 12.20 runs one page long

In 12.20, line 5202 gives "pp.27–29" for Proposition 6.5.1, equation (6.1) and Remark 6.5.2 of [Diamond22]. The proposition is on p.27 and the remark ends on p.28; p.29 opens §6.6, which 12.20 does not use. The range is pp.27–28.

## N03 — Untouched text: AlgebraicModularFormsAndSerreWeights is cited in two forms

Some `*Needs:*` lines (for example lines 1765 and 3909) say "Layer 1" and "Layer 2" of that roadmap; others say "R15.1" and "R15.2" (seven lines). One form throughout would serve the reader better.

## What was checked

The automatic checks all passed on this head. My run of the dependency check printed `depcheck: 99 roadmaps, 442 edges, 0 problem(s)`, with no UPWARD or CYCLE line; my run of the section check printed `sections: 0 finding(s) against aa5f008f26c8 (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` is unchanged and elaborates with one warning, `sorry` at line 79.

Since `7263ed5` the folder changed in three files, none of them the pull request's own text: `STATUS.md` (generated), `PROGRESS.md` (one dated entry) and `metadata.toml` (the line `core = true`), all brought in by the merge of `main`. Against the merge base the folder's change is still 53 inserted lines of `README.md` and nothing else: one heading added (0.11), no heading removed, all 13 layers with their ids and titles, no Lean declaration changed. HigherTeichmullerTheoryDictionary, which cites §0.11, is unchanged since `7263ed5` as well.

The title and description were read against this head. The sentence on this folder ("a new section, §0.11, at the end of its Layer 0, cited from this roadmap; nothing else in that folder changes") and the validation line ("outside the roadmap folder the diff changes only `TauCetiRoadmap/AutomorphicBundles/README.md`, where it adds §0.11") are true at this head: beyond the two roadmap folders the pull request changes nothing.

The supplier citations of 0.11 were resolved again, since `main` has moved:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.11 | SchemeAndStackFoundations §1.1 | yes (main) | yes | descent of quasi-coherent modules and of morphisms along a faithfully flat cover |
| 0.11 | SchemeAndStackFoundations §1.1a | yes (main) | yes | effective descent of affine morphisms, used for `P′` affine over `S` |
| 0.11 | SchemeAndStackFoundations §1.16 | yes (main) | yes | `pushforwardTorsor φ P := P ×^G H` along a homomorphism |
| 0.11, first Check | SchemeAndStackFoundations §1.15, *Torsor.hom_isIso* | yes (main) | yes | "equivariant maps of torsors are isomorphisms"; a README-only name there, set in italics as that roadmap's conventions say |

## Previous findings

The previous report had no finding (R) and no small correction. Its format notes:

- N01 — not repaired: the contracts row still lists "§§1.1, 1.15–1.16, 1.22–1.23, 2.6, 2.18, 4.8–4.9"; N01 above.
- N02 — not repaired: line 5202 still reads "pp.27–29"; N02 above.
- N03 — not repaired: both forms of citation remain; N03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.11, `c_f` well defined (cited by the unchanged consumer; no statement changed) | `G = G′ = 𝔾_m`, `f(g) = g²`, `V′` of weight one | `[tg, v] = [t, g²v] ↦ [[tg,1], v] = [[t, g²], v] = [[t,1], g²v]`: both sides `L^{⊗2}` for the line `L` of `P` | holds |
| 0.11, inverse of `c_f` | same data, representative `[[t, g′], v]` | `[[t,g′],v] = [[t,1], g′v] ↦ [t, g′v]`, the stated formula `[t, ρ′(g′)v]`; composite with `c_f` is `[t,v]` | holds |
| 0.11, exactness | `G` trivial, `P = S`; `S₀ = Spec ℤ`, `0 → ℤ → ℤ → ℤ/2 → 0` | trivial group: the sequence itself; the second is excluded, `ℤ/2` not locally free (after `⊗ 𝔽₂` the first map is 0) | hypothesis "finite locally free" is the one needed |

The rows for the untouched statements stand as in the previous review, of `7263ed5`.

- Source locators checked against the text: Milne90, Chapter III, Lemma 3.1, p.58 (Milne90 line 2833), read for the scope check: the equivalence between `G`-equivariant vector bundles on a torsor and vector bundles on its base, from which the associated-bundle functor of 0.4 and 0.11 is derived. The fifteen seeded targets lie in text unchanged since `7263ed5`.
- Venues read from the sources: Milne90 line 33–36 (Perspectives in Mathematics 10, Academic Press, 1990); Mumford77 cover sheet (Inventiones Mathematicae, vol. 42, Springer, 1977); Diamond22 is an arXiv preprint (2211.06922v2).
- Library declarations opened at the pins: none needed; no Lean statement changed.
- Cross-roadmap citations resolved: 4 (the table above), on `main` at `c99ab60`; the nine citations of §0.11 in HigherTeichmullerTheoryDictionary at this head name a section that exists.
- Automatic checks: all passed; dependency check 0 problems; section check 0 findings; elaboration: one `sorry` warning (line 79). The file is unchanged, so the signature comparison and the one-tactic probe were not repeated.
- `metadata.toml` reads `topic = "math.NT"`, `core = true`, as a number-theory roadmap should.
- Filed text: none found.

Overlap check: read ShimuraCompactifications, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties; nothing shared (as in the review of `7263ed5`; no README text changed). Of the two other open pull requests that change this folder, the pin bump merges cleanly with this one; neither adds an id to Layer 0, and the description's merge-order paragraph names both.

Source independence: changed passages only; the lines changed since `7263ed5` are generated status text and a progress entry from `main`, with no source locator, so 0 passages were compared. Largest share of the locators: Milne90. Arrangement not compared: no layer added, removed or reordered.

Research link: 0.11 extends the associated-bundle functor behind Milne's automorphic vector bundles (Milne 1990, III), which the README uses for Mumford's proportionality (1977) and Diamond's Hilbert Hecke formulas (2022); HigherTeichmullerTheoryDictionary uses it for degrees and stability of twisted pairs. Rests on the README's summary and references, and on Milne90 and Diamond22 as read.

Scope: mainstream mathematics — §0.11 is functoriality of associated bundles, derived from the torsor descent of Milne, Perspectives in Mathematics 10 (Academic Press, 1990), III Lemma 3.1; Mumford, Invent. Math. 42 (Springer, 1977). Venues read from the sources' front matter; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen targets of the seeded sample (0.1, 0.2, 0.4, 0.9, 1.1, 1.4, 2.6, 3.2, 3.7, 7.3, 8.3, 11.11, 11.15, 11.18, 12.3) are unchanged since `7263ed5` and are not the pull request's text; they were not read at their locators in this incremental re-review.
- That a refereed text states change of structure group and exactness of associated bundles in the form of 0.11 was not checked beyond Milne90, III Lemma 3.1, which gives the descent equivalence they follow from; 0.11 itself cites no source and derives its statements from the supplier sections in the table above.

## Source issues

- none

## For the human reviewers

- none
