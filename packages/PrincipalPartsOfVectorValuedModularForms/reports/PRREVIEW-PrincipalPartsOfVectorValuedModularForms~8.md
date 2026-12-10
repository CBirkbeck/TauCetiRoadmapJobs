# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 76a2395)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change repairs both small corrections and both format notes of the previous review: §§1.2c–1.2d now consume the coordinate theorem for `J/1728` from FuchsianOrbifolds §§6.2–6.4 and the pinned Tau Ceti (each named declaration was opened and says what the text says), and §2.2 says that the Lean freeness headline is the existence form. One small correction (a sentence of the description about the hosted build is out of date) and one format note remain, neither blocking; the unread analytic existence sources and the sketch status of Gannon's Theorems 3.2 and 3.3 are left to the human reviewers.

## C01 — The description says the hosted build of this head is pending; it has passed

The description's fourth paragraph says "Current-head hosted CI is pending". The build check of the pull request at this head has completed with success, so a reader of the description is told less than is known. The text that would be right: "The hosted build of the current head passes; it checks elaboration, not those mathematical proofs."

## N01 — A commit hash of the pinned library in §1.2d

§1.2d (lines 251–252) cites the pinned Tau Ceti by its full commit hash. The hash names one moment and is wrong after the next pin update; the declaration names and their files, which the paragraph already gives, are enough.

## Previous findings

- none: the previous report, of `af45864`, had no finding (R). Its other remarks at this head:
- C01 (previous) — repaired: "The coarse quotient coordinate and its simple width-one cusp pole are already supplied by FuchsianOrbifolds §§6.2–6.4 … are not new targets of this roadmap"; the `*Needs:*` line of §1.2c cites §§6.2–6.4 and §§1.2, 6.1.
- C02 (previous) — repaired: "The Lean headline `polynomial_fundamental_basis` states the existence form … Identifying those generators with the specified principal-part preimages `X(j;0)` above is an additional implementation target in this subsection."
- N01 (previous) — repaired: the missing spaces, emphatic capitals and "current mathematical targets" are gone from the README and the docstrings.
- N02 (previous) — repaired: "Proposed implementation namespace … their names designate planned files, not existing modules"; the module docstring names the README as the roadmap and says all five headlines are stated; three layer section comments added.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.2d (changed): `z=J/1728` is a coordinate with z=0 at ξ₆, z=1 at i, simple cusp pole; multiplicity one downstairs gives orders 3 and 2 upstairs | the two elliptic orbits and the cusp, against the pinned declarations | `jBiholomorph_ρ`: value 0, so z=0; `jBiholomorph_I`: 1728, so z=1728/1728=1; quotient multiplicities 1 and 1; stabiliser orders 3, 2 give 1·3=3, 1·2=2; cusp multiplicity 1 | agrees; ξ₆=ρ+1 lies in the orbit of ρ |
| §1.2c Check (cited by the changed `*Needs:*`): swapping the orders, or using J−1, leaves a pole | value of J−1 at i | J(i)−1=1727≠0, so `(J−1)^n` clears nothing at i; `z−1` vanishes there to order 2 | Check true |
| §2.2 new sentence and `polynomial_fundamental_basis` (docstring changed) | trivial ρ, d=1: k=0, k=2, k=1 | k=0: X=1, `M!₀=ℂ[J]`, expression unique; k=2: X=J′, `M!₂=ℂ[J]·J′`; k=1: ρ(−I)=1≠−1, excluded by central compatibility | existence form true; the identification with `X(j;0)` is the stronger README target, as the new sentence says |

The rows for the remaining statements stand as in the previous review, of `af45864`: no statement of the README or of `Suggested.lean` changed (the Lean diff changes docstrings and adds section comments only).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2c `*Needs:*`, §1.2d | FuchsianOrbifolds §§6.2–6.4 | yes, main | yes | §6.2 descent with multiplicity 1 at ρ and i; §6.3 single simple pole at the cusp, degree one; §6.4 biholomorphism with ρ↦0, i↦1728 |
| §1.2c `*Needs:*`, §1.2d | FuchsianOrbifolds §§1.2, 6.1 | yes, main | yes | §1.2: quotient chart is the m-th power of the disc coordinate, local multiplicity m; §6.1: stabiliser orders 3 and 2 |
| §1.2c `*Needs:*` | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | unchanged citation, spacing only |
| 2.1a | ModularFormsPartII §7.3 | yes, main | yes | unchanged citation, spacing only in the `*Needs:*` line; §7.3's API states that the span of the values is ρ-stable, under `ρ(−I) = 1` and semisimple `ρ(T)`, which §2.1a cites as the narrower specialization |
| 2.1a | VectorValuedModularFunctions §1.2 | yes, open head | yes | unchanged citation; ρ-stability of the value span and `ρ(−I) = (−1)^k` on it, without assuming the values span |
| 2.1a | ModularCovariantDifferentialEquations §§2.2, 3.1 | yes, open head | yes | unchanged citation; §2.2 derivative-stable value span with s independent coordinates, §3.1 nonzero holomorphic W of weight `s(k+s−1)` and character `det(ρ|U)` |

- Library declarations opened at the pin (`f98bd9c`): 6. `jBiholomorph`, `jBiholomorph_ρ`, `jBiholomorph_I`, `localMultiplicity_jSphere_ofCusp` in `TauCeti/Analysis/Complex/Fuchsian/LevelOne/Sphere.lean`; `localMultiplicity_jQuotient_ρ`, `localMultiplicity_jQuotient_I` in `TauCeti/Analysis/Complex/Fuchsian/LevelOne/ModularInvariant.lean`; all in the namespace `TauCeti.ModularGroup`, as §1.2d says. The hash in §1.2d equals the pin of `lake-manifest.json`.
- Cross-roadmap citations resolved: 6 (the table); FuchsianOrbifolds and ModularFormsPartII are on main and earlier in the merge order.
- Source locators: the diff changes only the spacing of the Gannon2013 locators; two reopened in the text (Lemma 3.1 at Gannon2013 line 356, Theorem 3.3 at line 586), both where the README puts them. The 19 of the earlier review stand.
- The pull request's text against the head: 5 paragraphs and the depends-on block read. "Adds" matches a folder absent from main; the second paragraph states the new consumption of FuchsianOrbifolds §§6.2–6.4 and the existence-form distinction of §2.2; nothing outside the folder changed. One sentence is out of date (C01).
- Dependency check: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: eight `sorry` warnings, no error; no `set_option`, no admitted data.
- Padding probe: not rerun, no statement changed.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open) and ModularFormsPartII (main); nothing shared beyond what is cited. The change moves one object out of this roadmap: the coarse-coordinate theorem for J is owned by FuchsianOrbifolds §§6.2–6.4 and only cited here. No other open pull request changes this folder.

Source independence: changed passages only: 4 passages compared with 1 source (the new paragraphs of §§1.2c, 1.2d, 2.2 and the module docstring, against Gannon2013 pp. 10, 13–14), none shared; largest share Gannon2013, about 16 of 18 locators; contents compared with Gannon2013 §§3.1–3.5 as previously: independent (no layer added, removed or reordered).

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p.23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 only.
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3 could not be read.
- "Repairs review 7574472018" in the description: the review it names was not opened; the sentence describes the pull request's history, not the folder.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p.10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p.10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p.22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Merge order: the README consumes two roadmaps that are still open pull requests, VectorValuedModularFunctions and ModularCovariantDifferentialEquations; the description's depends-on block lists both.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
