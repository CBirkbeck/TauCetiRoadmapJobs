# Review of SurfaceGroupCharacterVarieties (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `8a065db`, so this round read the pull request's title and description against this head and resolved again the supplier sections the folder cites. The description's sentences about this folder hold: both supplier requests are closed, §6.3 and Layer 6's Example cite ReductiveGroups §3.6, which this pull request adds and which states what is used, and the Borel–Tits request is gone. Accepted, with no finding, no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

The previous review of this folder (at head `8a065db`) had no finding (no R01), no small correction and no format note, so there is nothing to account for. The folder's text is the text that review accepted, line for line.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.3, `Z⁰` reductive iff `𝔤` a semisimple `Z`-module, with `R_u(Z⁰) ⊆ ker(Ad) = Z(G)` cited to ReductiveGroups §3.6 (the statement the description names) | `G = GL₂`: `Z = T` diagonal; `Z = B` upper triangular; `Z = G` | `T`: weights `0, 0, α, −α`, semisimple; `T` reductive. `B`: `Ad([[1,1],[0,1]])f = f + e₁₁ − e₂₂ − e₁₂`, unipotent and not `1`, so not semisimple; `R_u(B) ≠ 1`. `G`: `𝔤𝔩₂ = 𝔷 ⊕ 𝔰𝔩₂`. | iff holds on all three; `ker(Ad) = ` scalars `= Z(GL₂)`, no unipotent element | none |

The rows for untouched statements stand as in the previous review, of `8a065db`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 (sketch and *Needs:*) | ReductiveGroups §3.6 | yes, heading "3.6 The kernel of the adjoint representation", last unit of Layer 3 at this head | yes: connected affine group of finite type over a field of characteristic zero, `ker(Ad) = Z(G)` | `main` has no §3.6 of ReductiveGroups, so the id is free there |
| §6.3 sketch | ReductiveGroups §5.1 | yes, heading "5.1 Unipotent groups" | yes: fixed vectors of unipotent groups | unchanged since `8a065db` |
| §6.4 sketch | ReductiveGroups §5.3 | yes, heading "5.3 Solvable groups" | yes: `B = B_u ⋊ T` | unchanged since `8a065db` |
| §6.4 sketch | ArithmeticGaloisRepresentations §1.17 | yes, heading "1.17 Complete reducibility and reductive identity components" | yes, as in the previous review | unchanged since `8a065db` |
| Layer 6 Examples and Dependencies | ReductiveGroups §§3A.5c and 3.6; ArithmeticGaloisRepresentations §§1.7, 1.11, 1.17 | yes: the bold label 3A.5c and the four headings | yes, as in the previous review | unchanged since `8a065db` |

- Change since `8a065db`: 0 lines in the folder; ReductiveGroups and ArithmeticGaloisRepresentations, the suppliers the pull request's passages cite, are also unchanged since that head. No section, target, source, layer or declaration added or removed; the seeded sample falls in no changed passage.
- Pull request's text, read against this head and against the folder's change from the merge base (34 README lines, no heading, layer or declaration removed or added): "SurfaceGroupCharacterVarieties: both. §6.3 and Layer 6's Example cite ReductiveGroups §3.6; the Borel–Tits request served only a remark on another route and is removed" holds (the README has no `gap:` token and no "must provide" paragraph; the theorem is named once, in words, in the contract remark on §1.17); "ReductiveGroups: 5 → 3" and "§3.6 … for SurfaceGroupCharacterVarieties" hold (§§5.1, 5.3 and 3.6 are there, and ReductiveGroups lists this roadmap with §6.3 as a consumer); the two layer citations narrowed to §§5.1 and 5.3 are covered by the description's sentence on citations of a single section; "91 READMEs and 15 `Suggested.lean` files and … the classification file" is the count at this head (91, 15, one file under `goals/fingerprint-changes/`). The title describes the pull request and says nothing about this folder that the head contradicts.
- Outside the folders the pull request owns: only its fingerprint-change record.
- Overlap leads: one other open pull request changes this folder and merges cleanly with this one; no cited id is dropped or defined only by an open revision; the two adders of ReductiveGroups §3A.8 are stated in the description, and this folder does not cite §3A.8.
- Automatic checks: all passed (one note of form, the bare `import Mathlib`). Dependency check, rerun: `depcheck: 169 roadmaps, 1176 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, rerun: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean`: 32 warnings, all ``declaration uses `sorry` ``, no error.
- `metadata.toml`: `topic = "math.GT"`, `core = true`, correct for a roadmap in topology.
- Filed text: none found.

Overlap check: read MappingClassGroupsAndCanonicalRepresentations, SurfaceBundlesAndMappingClassGroupsOfSpheres, BirmanHildenTheory (on `main`), TeichmullerGeometry, GeometricTopologyPartII (open) as in the previous review; nothing shared; the folder gained no object since, and the adjoint kernel has one owner, ReductiveGroups §3.6.

Source independence: changed passages only; none changed since `8a065db`, so 0 passages compared; largest share BCGGO2024 and Sikora2012, 14 of 83 source mentions each as counted in an earlier review; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 6 characterises reductive surface-group representations (closed orbits, complete reducibility, reductive Zariski closure), the basis of the character varieties in Bradlow–Collier–García-Prada–Gothen–Oliveira 2021, resting on Richardson 1988, Bate–Martin–Röhrle 2005 and Sikora 2009; Layers 1–3 and 7 give the mapping class action Landesman–Litt 2022 study. Rests on the README and its sources.

Scope: mainstream mathematics — character varieties of surface groups: Sikora, Trans. Amer. Math. Soc. 364 (2012); Bate–Martin–Röhrle, Invent. Math. 161 (2005); Richardson, Duke Math. J. 57 (1988); Landesman–Litt, Ann. of Math. 199 (2024). Venues as the README's references and the recorded DOIs give them, not opened on publishers' pages; no source author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, because the head conflicts with the branch it merges into (in four READMEs of other folders, ReductiveGroups among them), so the kinds the pull request's record file gives for this folder's units were not checked.
- RichardsonSlodowy1990 (waived) and Richardson1988 (uncertified), cited in §§6.5–6.7 by locator alone; nothing changed there.

## Source issues

- none

## For the human reviewers

- none
