# Review of GSp4NonregularModularityLifting (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of 41 changed lines since `05a3627`: the only files of the folder that changed are the generated `STATUS.md` and `PROGRESS.md`, which arrived with a merge of `main` and are identical to `main`'s; `README.md`, `Suggested.lean` and `metadata.toml` are byte-identical to the head the previous review accepted. The supplier sections the README cites survive that merge under the same ids, and the description's sentences on this roadmap are what the head shows. No finding; one small correction on untouched text is carried over (the 16 inherited contracts), not blocking, and there is no format note. Two earlier points stay deferred to AutomorphicGaloisRepresentationsPartII, and BCGP25's publication status is still for the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — Untouched text: the 16 remaining "What … must provide" paragraphs of Exact supplier contracts are inherited from `main` and still declared

Sections of this README rest on them: the monodromy clause of §2.9 cites "SmoothRepresentationsOfLocalGroups SR.4.5 (the pure-monodromy uniqueness contract)", which SR.4.5 does not state at this head, so that clause is as conditional as §2.6. In a separate change each contract would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited; for the pure-monodromy uniqueness of BCGP25 Remark 1.8.20, the end of ArithmeticGaloisRepresentations Layer 2, whose §2.6 defines purity of Weil–Deligne representations and which at this head also holds §§2.8–2.10 on ramification, is a natural place.

## Previous findings

- C01 (16 inherited contracts) — not repaired: `README.md` is unchanged; 16 paragraphs "What … must provide" remain in Exact supplier contracts (19 at the merge base); carried as C01 above (not blocking).
- The previous report had no finding (R-numbered); D01 and D02 are accounted for under Deferred findings.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §0.5 (cited by the new `STATUS.md` text): a pairing-compatible labelling with αδ=βγ=ν fails αβ≠γδ exactly as (α,β,−α,−β), and exchanging β and γ repairs it | General: γ=ν/β, δ=ν/α. README Check in 𝔽₁₃: (2,4,11,9). Characteristic 2 | αβ=γδ ⇔ (αβ)²=ν² ⇔ αβ=−ν (αβ=ν forces β=δ) ⇔ γ=−α, δ=−β. 𝔽₁₃: 2·9=4·11=5; 2·4=11·9=8; −2=11, −4=9. After exchange: αγ=−α², βδ=−β², equal only if α=±β, i.e. β=α or β=γ. Char 2: −α=α=γ, never fails | §0.5, its two Checks and the generated text agree | none |
| §0.5, third Check: x≡1 mod pᴺ at p=5, N=2 | x=11, x=101 | 10 mod 25 = 10 ≠ 0; 100 mod 25 = 0 | Check true | none |
| §1.2 selector as the generated text states it, 1−(T−c)^(n!) on a finite module | M=ℤ/4, T=3, c=1 and c=0 | c=1: T−c=2, 2²=0, selector 1 (all of M is the generalised 1-eigenspace). c=0: 3^(n!)=1 for n≥2, selector 0 | idempotent with the right image in both cases | none |
| Description: "three contracts become citations … Its other 16 contracts stay declared" | Count at merge base and at head | 19 and 16 "must provide" paragraphs; 19−3=16 | description true | none |
| Description: "changes 51 README files and thirteen Lean files" | Files against the merge base | 51 `README.md`, 13 `.lean`; none outside `TauCetiRoadmap/` | description true | none |

The rows for the untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §10.1 (unchanged this round; cited by the description) | ArithmeticGaloisRepresentations §7.13 | yes, heading "7.13 Integral enormousness for `GSp₄`" at this head | yes, as read in full by the review of `a3c0f35`; heading re-resolved only | the merge added §§1.18–1.19, 2.8–2.10 and 5.13a to that supplier and removed no heading |
| §2.9 (unchanged this round) | SmoothRepresentationsOfLocalGroups SR.2.2, SR.4.5 | yes, both headings at this head | SR.2.2 yes; SR.4.5 does not state the pure-monodromy uniqueness (C01, inherited contract) | the merge renumbered only SR.5.4–SR.5.5 to SR.5.5–SR.5.6 there; this README cites no SR.5 section |

- Folder since `05a3627`: `README.md`, `Suggested.lean`, `metadata.toml` identical; `STATUS.md` and `PROGRESS.md` equal to `main`'s, so they are no part of this pull request's change against `main` (still `README.md` alone, 99 insertions and 83 deletions, one heading added, §2.9).
- Source locators checked against the text this round: none new; no passage of the README changed. The seeded sample falls in no changed passage. CG20's first page read for its venue.
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged. The declarations the generated status links to are of a later Tau Ceti than the pin, and no README line names them.
- Cross-roadmap citations resolved this round: every id this README cites in ArithmeticGaloisRepresentations (§§6.4, 7.3–7.6, 7.11, 7.13) and SmoothRepresentationsOfLocalGroups (SR.1.4, SR.2.1–SR.2.3, SR.4.1, SR.4.5) against the two supplier READMEs the merge changed: all headings present. A tool lead that "IntegralHeckeAndGaloisDeterminants Layers 3" is missing is a misreading of "Layers 3a–3b".
- Record: 12 layers at the merge base, 12 at the head, none retitled; no heading removed; no Lean declaration added, removed or restated.
- Automatic checks: all passed at this head for this folder (16 supplier contracts inherited from `main`, C01). `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 41 roadmaps, 154 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, PadicFamiliesPartII, AutomorphicBundlesPartII, AbelianSurfacesModularity, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII (scopes as read by the earlier reviews; no change to this folder's README since); nothing shared. No id this README cites is dropped by an open pull request and this pull request drops none of this roadmap's; the ids two pull requests both add are in other folders and this README cites none of them. The other open pull request that changes this folder merges cleanly with this one.
- Source independence: changed passages only; 0 passages compared with 0 sources, since no line of the README or the Lean file changed since `05a3627`; largest share CG20, as in the earlier reviews; contents not compared again, since no layer is added, removed or reordered.
- Research link: §2.9 is the local–global compatibility at p for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remarks 1.8.15 and 1.8.20) use for modularity of abelian surfaces; the headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). Rests on the README Summary and BCGP25 §1.8.
- Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012) and BCGP (2021), read as author and arXiv versions, journals not verified; BCGP25 an arXiv preprint beside them. No cited author is the pull request's author.

## Not verifiable

- The journals of P12 and BCGP21: the copies read are an author's 2009 version and arXiv v3, which name no journal; the README's References give only the years.

## Source issues

- none

## For the human reviewers

- **Scope/licence.** §2.9 rests on BCGP25, as do the Layer 10–11 headlines; the README's References cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
