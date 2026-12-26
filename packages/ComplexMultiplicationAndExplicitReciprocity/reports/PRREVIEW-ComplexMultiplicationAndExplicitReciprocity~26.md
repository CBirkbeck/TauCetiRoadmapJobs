# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed in the folder since `ff00df2`: on the *Needs:* line of "One-dimensional CM components of the Tate module" in §4.1, the citation of ArithmeticGaloisRepresentations is now written `ArithmeticGaloisRepresentations §§6.1, 6.2 and 6.4`, the same three sections as before, each of which exists on `main` and states what the target uses. Accepted: no finding, no small correction, two format notes carried on untouched text; nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "which we call the CM Serre tensor", or the name without code font, would fix it.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158–175 (§1.2): target titles are used as lower-case noun phrases

"a non-galois quartic CM type and its reflex supplies …", a sentence opening "the conductor-three Gaussian order is …", and several times "serre tensoring by a CM ideal". Each would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous review had no finding and no small correction. Its other remarks at this head:

- N01 — not repaired: `cmSerreTensor M A` stands in code font at line 154. Untouched text, carried as N01.
- N02 — not repaired: the lower-case title phrases stand at lines 79, 107 and 158–175. Untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1, "One-dimensional CM components of the Tate module" (statement unchanged; its *Needs:* citation changed): `V_l(A)` free of rank one over `E⊗ℚ_l`, `ℚ_l`-dimension `2g`, split into `λ`-components | `y²=x³−x`, `E=ℚ(i)`, `g=1`, `d=2`; `l=5` (split), `l=3` (inert); general `d=2g` | Supplier rank `2g/d`: `2/2=1`; general `2g/2g=1`. `l=5`: two `λ`, each `dim_{E_λ}=1`, degrees `1+1=2=2g`. `l=3`: one `λ` of degree 2: `1·2=2` | Pass: the rank and the dimension agree with ArithmeticGaloisRepresentations §6.4 | None |

The rows for the other statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 (the *Needs:* line at line 489) | ArithmeticGaloisRepresentations §§6.1, 6.2 and 6.4 | yes, on `main` and at this head (headings `### 6.1 The Tate module`, `### 6.2 Weil pairing and determinant`, `### 6.4 Coefficients and images` of its README); this pull request does not change that folder | yes: §6.1 transports `AbelianTate A ℓ` of an abelian variety to a continuous representation with its rational coefficient form; §6.4 gives freeness of `V_ℓA` over `E⊗ℚ_ℓ` of rank `2g/d`, the commuting Galois action and `V_ℓA=⊕_{λ∣ℓ}V_λA`; §6.2 is what §6.4 rests on (pairing and Rosati) | the same three sections the line named at `ff00df2` as a range `6.1–6.2` and `6.4`; only the written form changed |
| §4.1 (the same line; unchanged since `ff00df2`) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main` (heading `### AG2.0.4 …` of its README); this pull request does not change that folder | yes, as in the previous review: `AlgHeckeChar.galoisChar`, `galoisChar_local`, `galoisChar_mul` | unchanged |
| 4.1 | AbelianSchemesAndArithmeticModuli §A6.11 | yes, on `main` (heading `### A6.11 The characteristic polynomial on the Tate module`); this pull request does not change that folder | yes: `charpolyTate`, `P_α(X)=det(X−V_ℓα | V_ℓA)` for `ℓ` different from the characteristic, with integer coefficients independent of `ℓ`; this is the Tate polynomial of the Frobenius identity | citation unchanged since `ff00df2`; on the three *Needs:* lines of 4.1 |
| 4.1 | AutomorphicGaloisRepresentations §§1.5 and 7.3 | yes, at this head (headings `### 1.5 Rank-two newform realisation`, `### 7.3 The fixed-eigenform compatible family`); the pull request changes that README elsewhere and keeps both headings | yes: §1.5 gives the newform's representation with good polynomial `X²−a_pX+ψ(p)p^{k−1}` and its determinant; §7.3 the compatible family of a fixed eigenform with its good polynomials | citation unchanged since `ff00df2`; third *Needs:* line of 4.1 |
| 4.1 | GL2AutomorphicRepresentationsAndTransfer §R17.4.16 | yes, on `main` (heading `### R17.4.16 Quadratic automorphic induction`); this pull request does not change that folder | yes: `AI_{K/F}(θ)` for a Hecke character of a quadratic extension, cuspidal exactly when `θ≠θ^σ`, with `L_F(s,AI θ)=L_K(s,θ)` and local parameters by induction | citation unchanged since `ff00df2`; third *Needs:* line of 4.1 |
| 4.1 | GlobalNumberFields Layers 8, 9 and 10 | yes, on `main` under `Completed/` (headings `### Layer 8: finite extensions of adeles and ideles`, `### Layer 9: Hecke and ray class characters`, `### Layer 10: archimedean characters, infinity types, and cyclotomic arithmetic`) | yes: the idele norm for a finite extension, Hecke characters and their conductors, and infinity types, which the attached character and its components are stated with | citations unchanged since `ff00df2`; Layer 8 on the first *Needs:* line only; read at the layer headings and their opening statements |
| 4.1 | NeronModelsAndSemistableAbelianVarieties §5.3i | yes, on `main` (heading `### 5.3i Comparison with Mathlib's local polynomial`); this pull request does not change that folder | yes: for an elliptic curve over a number field, `WeierstrassCurve.localPolynomial` equals the Euler factor of `V_ℓE^∨` at every prime, with the good-reduction coefficient the Frobenius trace | citation unchanged since `ff00df2`; third *Needs:* line of 4.1 |
| 4.1 | ShimuraVarieties §§5.4, 5.5, 5.6, 5.7, 5.8, 5.9, 5.10 and 5.11 | yes, on `main` (eight headings `### 5.4 Rank-one rational CM Tate module` to `### 5.11 Polarization and level in CM reciprocity`); this pull request does not change that folder | yes for §§5.4, 5.7 and 5.8, read in full: rank-one freeness of `V_fA` over `E⊗𝔸_f`, Frobenius as `π∈O_E` with `ππ̄=q`, and the Shimura–Taniyama ideal formula; §§5.5, 5.6, 5.9–5.11 read at their headings and opening statements (models, potential good reduction, ideal reciprocity, main theorem, polarization and level) | citation unchanged since `ff00df2`; first *Needs:* line of 4.1, written there as the range `§§5.4–5.11` |

- Folder against `ff00df2`: 1 line replaced by 1 in `README.md`, line 489; nothing else. Folder against the merge base `b25317f`: still 7 lines replaced by 7 in the README, all on citations; no heading, layer or Lean declaration removed, added or retitled. `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved for the changed line: 2 (table above). Supplier sections opened: ArithmeticGaloisRepresentations §§6.1, 6.2 and 6.4 read at their headings.
- Title and description: nothing in them describes this folder beyond the general sentence that citations of a single section's title or object name that section; the head agrees with it. The change of written form of one citation removes no section, statement or supplier, so no sentence is owed. "91 READMEs and 15 `Suggested.lean` files" recounted at this head: 91 and 15, plus the classification file.
- Changes outside the folder: files of roadmap folders that are the pull request's own, and its fingerprint-change record `goals/fingerprint-changes/section-remaining-layers.toml`; nothing else.
- `metadata.toml` has `topic = "math.NT"` and `core = true`.
- `Suggested.lean` elaborates with `sorry` warnings only (lines 72 and 95).
- Automatic checks: all passed. Dependency check output: `depcheck: 152 roadmaps, 797 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: another open pull request (CS5 braid computation and circuit fault-tolerance suppliers) changes this roadmap and the two merge cleanly; no id is dropped on either side. AdicSpacesPartII §R0.23, ReductiveGroups §3A.8 and SchemeAndStackFoundations §§0.32–0.34 are added by this pull request and by other open ones (the second to merge renumbers its addition and its citations); the description says so, and this roadmap cites none of them. Seeded sample: none of its targets has a changed statement; §4.1 is covered by the row above, the others stand as read before.

Overlap check: read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. The objects the changed citation names, the Tate module of an abelian variety and its coefficient components, are owned by ArithmeticGaloisRepresentations §§6.1 and 6.4 and cited here.

Source independence: changed passages only; the change alters the written form of a supplier citation, so 0 passages needed comparison; largest share MilneCM; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and the Tate-module splitting are inputs of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit CM reciprocity (MilneCM §9). Rests on the README's References and on BT read at p.6.

Scope: mainstream mathematics — number theory. Verified through Crossref and Numdam: Shimura, Acta Math. 141 (1978); Gross–Zagier, Invent. Math. 84 (1986); Yang, Math. Ann. 329 (2004); Kato, Astérisque 295 (2004). Streng's reciprocity law is an arXiv preprint resting on Shimura's refereed law. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made by the automatic checks; the kinds the pull request's record gives were not judged, and the description's counts of fingerprint changes were not recomputed.

## Source issues

- none

## For the human reviewers

- none
