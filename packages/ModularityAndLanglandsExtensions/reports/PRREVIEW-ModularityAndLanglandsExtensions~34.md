# Review of ModularityAndLanglandsExtensions (pull request #7284 at c72263e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 56 changed lines since `7bd4391`. The change replaces whole-layer citations of AutomorphicLFunctionsAndLocalFactors by section citations; each of the 39 new citations was opened in the supplier at this head and compared with what the citing section uses. Three need changes: the uniqueness of isobaric lifts is now cited to the cuspidal strong multiplicity one theorem (§AL.3.7.1) instead of the isobaric one (§AL.3.7.2); the supplier-contract heading for Layer AL.3 now names §AL.3.3.8, which states none of what the paragraph under it imports; and the `*Needs:*` line of §3.4 writes its three supplier sections without the roadmap's name, so no supplier edge is read from it. There are three small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — The uniqueness of an isobaric lift is cited to §AL.3.7.1, which is strong multiplicity one for cuspidal representations only; the isobaric theorem is §AL.3.7.2

An implementer of §1.6 who follows the citation gets a theorem that does not apply to the object: a functorial lift `R(π)` is isobaric and in general not cuspidal, and the prerequisite graph now omits the section that proves its uniqueness. Before the change the citation was of Layer AL.3, which contains both theorems.

In §1.6 the statement says "Isobaric strong multiplicity one gives uniqueness" (line 243) and the construction sentence now reads "uniqueness by isobaric strong multiplicity one (§AL.3.7.1)" (line 253); the `*Needs:*` line (line 266) cites §AL.3.7.1 alone. AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 is stated for "cuspidal `π₁,π₂` of `GL_n(𝔸_K)`"; §AL.3.7.2, "Strong multiplicity one for isobaric sums", is the statement used. The README's own Check in §1.6 is an instance: for `π=AI_{K/F}(θ)`, `Sym²π=AI(θ²)⊞θ|_{𝔸_F×}` is not cuspidal, so §AL.3.7.1 says nothing about the uniqueness of that lift. §1.11 has the same defect: its route ends with "two omitted good places and isobaric strong multiplicity one" for the isobaric `GL₄` product (line 359), and its `*Needs:*` line (line 367) cites §AL.3.7.1 only.

Smallest change: in §1.6 write "(§AL.3.7.2)" in the construction sentence and cite `AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 (strong multiplicity one for isobaric sums)` on the `*Needs:*` lines of §§1.6 and 1.11 (§AL.3.7.2 itself needs §AL.3.7.1). The same gloss "§AL.3.7.1 (strong multiplicity one)" was written on the `*Needs:*` lines of §§2.24, 3.8 and 4.42; where the representation compared there is an isobaric sum (the `GL_N` representation of a discrete parameter in §3.8 is one), the citation wants §AL.3.7.2 as well.

## R02 (P2) — The supplier-contract heading "From AutomorphicLFunctionsAndLocalFactors §AL.3.3.8" stands over a paragraph none of whose imports §AL.3.3.8 states

A reader of the contracts is told that §AL.3.3.8 supplies the Rankin–Selberg pole at 1, strong multiplicity one and boundary nonvanishing. §AL.3.3.8 is "The Jacquet–Shalika Satake bound": for an irreducible unitary generic unramified representation, `q^(−1/2)<|α_i|<q^(1/2)`. The paragraph under the heading (line 2979) imports the meromorphy and simple pole of `L^S(π×π′∨,s)` at 1 (that is §AL.3.6.1), "cuspidal/isobaric strong multiplicity one" (§§AL.3.7.1 and AL.3.7.2) and "boundary nonvanishing on `Re s=1`" (§AL.3.6.3). The Satake bound is imported one paragraph earlier (line 2975), under the heading for Layer AL.2. On `main` the heading read "Layer AL.3", which was true.

Smallest change: head the paragraph `#### From AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3, AL.3.7.1 and AL.3.7.2` (the sections the paragraph names), and leave the Satake-bound sentence where it is with its own citation of §AL.3.3.8.

## R03 (P2) — The `*Needs:*` line of §3.4 names its three supplier sections without the roadmap's name, and no supplier edge is read from it

The purpose of the change is that the generated prerequisite graph carries the exact sections; for §3.4 it carries none. The line (line 1420) reads "For the pole dichotomy, [§3.3] and §§AL.3.3.1 and AL.3.6.1, and §AL.4.2.3." Reading the README with the repository's own needs reader (`.github/scripts/gen_umbrella.py`, `Tree.refs`) gives no reference at all for line 1420, while every other changed `*Needs:*` line yields its `AutomorphicLFunctionsAndLocalFactors §AL.…` references (for example line 1390, §3.3: §AL.4.1.1, §AL.3.6.1, §AL.3.3.1). So the dependence of §3.4 on the Rankin–Selberg pole criterion is invisible to scheduling, as it was with the former "AL.3–AL.4".

Smallest change: write the roadmap's full name before the list, `AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.6.1 and AL.4.2.3` (with C02 below, `… and AL.4.1.1`).

## C01 — The gloss "§AL.3.3.8, Whittaker realizations and parameter estimates" gives §AL.3.3.8 the title of another group

In the `*Needs:*` lines of §§4.19 and 5.11 (lines 2248 and 2829) and in the contract paragraph at line 2975, §AL.3.3.8 is followed by "Whittaker realizations and parameter estimates". That is the title of the group AL.3.1 (§§AL.3.1.1–AL.3.1.4); §AL.3.3.8 is "The Jacquet–Shalika Satake bound", in the group "Induction, functional equations and test realization". The section cited is the right one for both uses (the bound `|α|<q^(1/2)` at unramified places); only the words after it mislead. Writing "§AL.3.3.8 (the Jacquet–Shalika Satake bound)" would match.

## C02 — §3.4 cites §AL.4.2.3, which gives the exterior-power factor only after an established transfer; the factor §3.4 uses is §AL.4.1.1's

§AL.4.2.3 is stated "Given an established exterior-power transfer `Π^(j)` of `Π`", and its hypotheses say that no all-rank exterior transfer is assumed. §3.4 defines the type of a self-dual cuspidal representation of `GL_N` for every N by the partial `L^S(π,∧²)`, for which no transfer is available; that partial factor is the unramified L-group Euler factor of §AL.4.1.1 with `r=∧²`, which §3.3 already cites. The citation of §AL.4.2.3 therefore adds a prerequisite (and through it §AL.4.2.1) that the pole dichotomy does not use. Citing §AL.4.1.1 instead would say what is used.

## C03 — The contract list for AutomorphicLFunctionsAndLocalFactors no longer covers the sections the layers cite

After the change the contract headings name §AL.3.3.8 and §§AL.4.1.1 and AL.4.1.2, while the `*Needs:*` lines cite §§AL.2.1.4, AL.2.4.1, AL.3.2.3, AL.3.3.1, AL.3.5.3, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.7.1, AL.4.2.2 and AL.4.2.3 as well; §AL.4.1.2 is cited by no `*Needs:*` line. With the whole-layer headings of `main` every one of these was covered. A sentence under each heading naming the sections used (for Layer AL.4: §§AL.4.1.1, AL.4.2.2 and, if kept, AL.4.2.3 for the factor operations) would restore the correspondence.

## N01 — Three whole-layer mentions remain in prose

The proof route of §0.1 ("and AL.2", line 62), the statement of §3.3 ("AL§4's unramified factors", line 1367) and the contract heading "Layer AL.2" (line 2973) still cite layers. None is on a `*Needs:*` line, so no edge is affected; they would read more consistently as §AL.2.4.1, §AL.4.1.1 and §§AL.2.1.4 and AL.2.4.1.

## Verified sound

Scope: mainstream mathematics — the revision adds no section, target or source, so the check passes without more; the headline targets are those of the README on `main` (Barnet-Lamb–Gee–Geraghty–Taylor, Boxer–Calegari–Gee–Newton–Thorne, Kim, Kim–Shahidi), venues as the README's reference list gives them, not re-verified in this review.

Source independence: changed passages only — 28 changed lines compared; they are citation lists and glosses of at most eight words, no source wording; the diff adds, removes or reorders no layer, so the arrangement was not compared; largest share of locators not recomputed.

Research link: the roadmap states Langlands functoriality and potential automorphy results (Kim 2003; Kim–Shahidi 2002; Barnet-Lamb–Gee–Geraghty–Taylor 2014; Boxer–Calegari–Gee–Newton–Thorne) and the Sato–Tate theorem for non-CM elliptic curves over ℚ; this rests on the README's summary and reference list and on BLGGT §5.5 as read.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII (scope sections); nothing shared: the change adds no object, section or target.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.6 uniqueness of the lift, cited to §AL.3.7.1 | `π=AI(θ)`, `R=Sym²` (README Check); `R=std` | `Sym²π=AI(θ²)⊞θ|`: ranks 2+1, not cuspidal; `std`: cuspidal, §AL.3.7.1 applies | fails for the isobaric case | R01 |
| §2.43 route: pole order −j against §AL.3.6.1 | j=1; j=2 distinct; j=2 equal | pole order of self-pair = Σ mᵢ²: 1; 2; 4. §AL.3.6.1 cuspidal: 1 | only j=1 agrees; §AL.3.6.1 states the simple pole | none |
| §4.19 bound from §AL.3.3.8 | n−1=1, 2, k | `|α|^k<q^(km/2+1/2)` ⇒ `|α|<q^(m/2+1/(2k))` → `q^(m/2)`; det gives `|α₁α₂|=q^m`, so equality | follows from the strict bound | C01 (gloss only) |
| §4.34 route: nonvanishing of `L^S(π_j⊗ψ_j,s)` on `Re s≥1` from §AL.3.6.3 | pair ranks (m+1,1), m≥1; rank (1,1) trivial pair | §AL.3.6.3 covers unequal ranks; pole only when `π₂≅π₁∨⊗|det|^(−it)`, impossible for ranks 2 and 1; (1,1): pole at 1, excluded since m≥1 | supported | none |
| §3.4 dichotomy, orders at 1 | (−1,0), (0,−1), (−2,1) | sum −1 with both ≤0 forces the first two; third needs a zero, excluded by §3.3 | supported by §3.3 and §AL.3.6.1 | R03, C02 (citations) |
| §3.4 `*Needs:*` as read by the tools | line 1420; line 1390 | references read: 0; 4 (three AL sections and AutomorphicSpectralTheory §2.1) | edge lost | R03 |
| §0.1 shift `(1−n)/2` with §§AL.2.1.4, AL.2.4.1 | n=1, n=2 | n=1: shift 0; n=2: `L(R_π,s)=L(π,s−1/2)`, centre 1/2 ↦ 1, matching `Λ(E,s)=±Λ(E,2−s)` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.1.4 | yes | yes | local standard factor, Satake form, norm twist |
| 0.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes | continuation and `Λ(s,π)=ε(s,π)Λ(1−s,π∨)` |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes | entire for n≥2; n=1 poles only for the polar characters |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | yes | witness is cuspidal |
| 1.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | as glossed |
| 1.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | no | cuspidal only; isobaric is §AL.3.7.2 (R01) |
| 1.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | as glossed |
| 1.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | no | route uses the isobaric theorem (R01) |
| 1.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | as glossed |
| 1.13 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.2.2 | yes | yes | tensor and direct-sum factor operations for `π⊠Sym²π=Sym³π⊞(π⊗ω_π)` |
| 1.14 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.2.2 | yes | yes | direct-sum operation for `∧²A₃` splitting |
| 2.24 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1, §AL.3.6.3 | yes | yes | see R01's last sentence |
| 2.40 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes | yes | functional equation of each automorphic factor |
| 2.43 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | simple pole at 1 iff `π≅π′` |
| 3.3 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | unramified factors of `Sym²⊗χ`, `∧²⊗χ` |
| 3.3 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.3.1 | yes | yes | continuation and pole of the pair function; local factor under induction |
| 3.4 | §§AL.3.3.1 and AL.3.6.1, §AL.4.2.3 (no roadmap name) | yes | AL.3.3.1, AL.3.6.1 yes; AL.4.2.3 no | not read as citations (R03); AL.4.2.3 conditional on a transfer (C02) |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1, §AL.3.6.3 | yes | yes for cuspidal `µ_i` | see R01's last sentence |
| 3.14 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.2.2 | yes | yes | twisted exterior factor, scalar twist operation |
| 4.19 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | gloss is another group's title (C01) |
| 4.28 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1; §§AL.3.6.1, AL.3.6.3 | yes | yes | entire factors, nonvanishing on `Re s≥1` |
| 4.34 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1; §§AL.3.6.1, AL.3.6.3 | yes | yes | same use |
| 4.41 | AutomorphicLFunctionsAndLocalFactors §§AL.2.4.1, AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2 | yes | yes | standard and Rankin–Selberg functions, unfolding, functional equation |
| 4.42 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1, §AL.3.6.3 | yes | yes | boundary nonvanishing is the route's input |
| 5.1 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1 and AL.4.2.2 | yes | yes | unramified standard factor and operations |
| 5.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | gloss is another group's title (C01) |
| 0.1 | PotentialModularityAndCompatibleSystems §1.15 | yes | yes | L-functions and archimedean factors of a system; citation unchanged by the diff |
| 0.1 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes | polarization twists, base change, discrete sums; unchanged by the diff |
| 1.2 | AutomorphicFormsOnReductiveGroups §5.8 | yes | yes | the anemic eigensystems are the sub-unit §5.8a under §5.8; unchanged by the diff |
| 1.2 | GL2AutomorphicRepresentationsAndTransfer R16.4.4 | yes | yes | Hecke-data comparison for strong multiplicity one |
| 1.2 | GL2AutomorphicRepresentationsAndTransfer R17.5.5 | yes | yes | weak Artin matching upgraded to every finite place, archimedean hypothesis kept |
| 1.2 | AdelicAlgebraicGroups §2.4 | yes | yes | holds the unit *convergence-factors* |
| 1.2 | AnalyticNumberTheoryPartI §§2.18, 2.31 | yes | yes | Artin coefficient comparison; Artin continuation near the line one |
| 1.2 | Chebotarev, Layer 10 | yes | yes | Dirichlet-density Chebotarev; completed roadmap |
| 1.6 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | holds *classical-llc-normalization* and the LLC family units; written `SR` |
| 1.6 | AutomorphicLFunctionsAndLocalFactors, Representation prerequisites (§AL.R.2) | yes | yes | archimedean `GLₙ` parameters |
| 1.13 | GL2AutomorphicRepresentationsAndTransfer §R17.4.13 | yes | yes | Gelbart–Jacquet adjoint lift, the `GL₃` input |
| 1.14 | EndoscopicTransferAndUnitaryTraceComparison §§11.0f and 11.0h | yes | yes | analytic inputs and the rank-four exterior-square transfer, read at this head |
| 2.24 | AutomorphicSpectralTheory §7.1 | yes | yes | cyclic prime-degree base change and descent, read at this head |
| 2.24 | EndoscopicTransferAndUnitaryTraceComparison §§6.24, 6.26–6.29 | yes | yes | all five sections present at this head; written `ET` |
| 2.40 | PotentialModularityAndCompatibleSystems §§1.15, 1.16 | yes | yes | system L-functions; arithmetic representation ring; written `PMCS` |
| 2.40 | AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes | same use as 0.1 |
| 2.43 | PotentialModularityAndCompatibleSystems §1.16 | yes | yes | arithmetic representation ring |
| 2.43 | AutomorphicGaloisRepresentationsPartII AG2.2 and AG2.6 | yes | yes | AG2.6 holds polarized admissibility (AG2.6.3) and the coefficient-prime comparison |
| 3.3 | SmoothRepresentationsOfLocalGroups, normalized induction | yes | yes | in its conventions, `i_P σ = Ind(δ_P^{1/2}⊗σ)`; cited without a section, unchanged by the diff |
| 3.3 | AutomorphicSpectralTheory §2.1 | yes | yes | local standard intertwining operators |
| 3.3 | AutomorphicSpectralTheory, Eisenstein-series functional equations | yes | yes | Layer 2 (§2.18 states `E*(z,s)=E*(z,1−s)`); cited without a section, unchanged by the diff |
| 3.4 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes | yes | symplectic and orthogonal global classification; written `ET` |
| 3.8 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | same use as 1.6 |
| 4.19 | PotentialModularityAndCompatibleSystems §§1.7–1.8 | yes | yes | linear-algebra operations on families, with polarization witnesses |
| 4.28 | PotentialModularityAndCompatibleSystems §1.16 | yes | yes | arithmetic representation ring |
| 4.34 | PotentialAutomorphyInfrastructure §2.3 | yes | yes | soluble base change and descent, read at this head |
| 4.34 | PotentialModularityAndCompatibleSystems §1.16 | yes | yes | same use as 4.28 |
| 4.34 | RepresentationTheory.CompactGroups, Layers 5–6 and §§E.2–E.5 | yes | yes | Peter–Weyl, characters, `Sym^m`, Weyl integration, classification |
| 4.41 | AutomorphicFormsOnReductiveGroups, Layers 2–3 and 6 (as C-AUTOMORPHIC) | yes | yes | resolved through this README's contract block of that name; unchanged by the diff |
| 4.41 | AutomorphicSpectralTheory §§1.2 and 1.6 | yes | yes | Eisenstein series in the chamber; pseudo-Eisenstein series |
| 5.11 | AutomorphicSpectralTheory §7.1 | yes | yes | same use as 2.24 |
| 5.11 | EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes | yes | all-place compatibility for cyclic base change |

- Source locators checked against the text: 1 (BLGGT Theorem 5.5.2, `blggt-2014-v4` line 3787: CM field, regular algebraic polarizable cuspidal, extremely regular weight, density-one set; agrees with §2.43). The other sampled targets lie outside the changed passages, which contain no source locator.
- Supplier sections opened at this head: 15 (AL.2.1.4, AL.2.4.1, AL.3.2.3, AL.3.3.1, AL.3.3.8, AL.3.5.3, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.7.1, AL.3.7.2, AL.4.1.1, AL.4.1.2, AL.4.2.2, AL.4.2.3); cross-roadmap citations resolved: 39 on 20 changed `*Needs:*` or contract lines.
- Library declarations opened: none; the change touches no Lean declaration and `Suggested.lean` is unchanged (3 declarations, elaborated types as on `main`).
- Dependency check: `depcheck: 55 roadmaps, 229 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, the targeted build included (not rerun here; the Lean file is unchanged).
- Record at the merge base: 6 layers, none removed, retitled or added; the two headings removed are supplier-contract headings, not units.
- Fingerprints: 20 units recorded `editorial` (0.1, 1.2, 1.6, 1.11, 1.13, 1.14, 2.24, 2.40, 2.43, 3.3, 3.4, 3.8, 3.14, 4.19, 4.28, 4.34, 4.41, 4.42, 5.1, 5.11); each read at both sides: only citations change, no hypothesis or conclusion, so `editorial` holds.
- Pull request text: the bullet on whole-layer citations describes this folder's change; no section, headline or declaration is removed; the merge-order paragraph names the other open revision of these files.
- Downstream use: not repeated (a review of a change; no statement changed).

## Not verifiable

- The locators of the sampled targets 1.2 ([KW09]) and 1.14 ([Kim03]) were not opened: they lie in untouched text and the texts are not among the cached sources.
- Whether §§2.24 and 4.42 use strong multiplicity one for a non-cuspidal isobaric representation could not be decided from their routes.

## Source issues

- none

## For the human reviewers

- none
