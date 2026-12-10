# Review of SpectralSequencesAndConvergencePartII (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `8671a3a`. This review checked the added §4.5 (naturality of the two-column Künneth sequence), its route, its two Checks and the three list lines added with it, against 4.3, 1.2 and 2.6 of this roadmap, the cited sections of SpectralSequencesAndConvergence and DerivedModuleAlgebra on `main`, and the pinned Tau Ceti. Accepted: the statement is true in the generality written, the route uses only cited sections, both Checks recompute, and CohomologyOfGroups §5.1 gets what it cites §4.5 for. There are three small corrections (one on the pull request's title, two on untouched text) and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The title and the opening sentence place every unit under "the algebraic K-theory roadmaps", but §4.5 is a homological-algebra unit used by a group-cohomology roadmap

A reader looking for changes to SpectralSequencesAndConvergencePartII would not look under "Close 4 declared supplier gaps of the algebraic K-theory roadmaps", nor under the opening sentence "works through the declarations made against the algebraic K-theory roadmaps". The unit added here answers a declaration CohomologyOfGroups made against this roadmap, and neither is a K-theory roadmap; the table of new units lists the row correctly. A title such as "Close 4 declared supplier gaps of algebraic K-theory and homological-algebra roadmaps", with the opening sentence to match, would describe the change.

## C02 — Untouched text: the *From Tau Ceti* entry for the Künneth sequence gives a file the pin does not have and calls the sequence ℕ-indexed

In `## Exact supplier contracts`, *From Tau Ceti*, the entry for `HomologicalComplex.homologyCross` and `HomologicalComplex.homologyKunnethShortComplex_shortExact` (lines 2004–2011) gives the file as `Kunneth/Sequence.lean`. At the pinned Tau Ceti that is a directory; the sequence is in `TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`, the file the new entry for `homologyKunnethShortComplexMap` names (line 2034), so two entries now give different files for one module. The same entry, and the Tau Ceti paragraph of *Scope and ownership* (line 1806), say the sequence "is stated for `ℕ`-indexed chain complexes"; the pinned declaration is for `ChainComplex (ModuleCat R) I` with `I` any additive right-cancellative semigroup with a `1`, of which `ℕ` is one instance. For a separate pull request: correct the path and say "indexed, for instance, by `ℕ`".

## C03 — Untouched text: 4.3 does not name Tau Ceti's Künneth spectral sequence, which realises its ℕ-indexed case and the page-2 naturality that 4.5's route takes from it

The pinned Tau Ceti has `HomologicalComplex.kunnethSpectralSequence` with its second page (`HomologicalComplex.kunnethSpectralSequenceSecondPageXIso`, in `Kunneth/SpectralSequence.lean`), its abutment for `K` with flat terms (`HomologicalComplex.quasiIso_kunnethBicomplexAugmentation`, in `Kunneth/CartanEilenberg.lean`) and its naturality (`HomologicalComplex.kunnethSpectralSequenceMapLeft`, `HomologicalComplex.kunnethSpectralSequenceMapRightOfLift_hom_eq`, in `Kunneth/Naturality.lean`), built from a Cartan–Eilenberg resolution of the second variable. Neither 4.3 (lines 1265–1326) nor *Scope and ownership* names them. A Check of 4.3 comparing them, as its Check on `homologyKunnethShortComplex_shortExact` does, would keep the record and show an implementer of 4.5 where the page-2 naturality already exists in one case. For a separate pull request.

## N01 — The *Needs:* line of 4.5 lists a declaration only a Check uses

`HomologicalComplex.homologyKunnethShortComplexMap` (lines 1393–1394) is used by the second Check only; "(for the second Check)" after it would keep an implementer from looking for it in the route. The line also writes this roadmap's own sections as "§§1.2, 2.6, 4.3" where the other *Needs:* lines write them bare.

## N02 — The route cites 1.2 for a filtered morphism that 1.2 treats only as a morphism of double complexes

The route (line 1385) applies 1.2 to `Tot(φ) ⊗ g`, a filtered morphism of complexes; 1.2 states the naturality of the canonical presentation for morphisms of double complexes. One clause saying that `Tot(P) ⊗ L` is the total complex of the double complex with columns `P_s ⊗ L` and `Tot(φ) ⊗ g` comes from a morphism of it (or a citation of SpectralSequencesAndConvergence §5.2, whose induced filtration is functorial in filtered morphisms) would close the step.

## N03 — The *Used in* lists of three supplier-contract entries do not name 4.5

The entries for SpectralSequencesAndConvergence §§1.2–1.4, §3.3 and §3.4 (lines 2050, 2091, 2096) each end with where the section is used ("Used in 1.4, 2.4, 2.5 and 3.3"); none names 4.5, which uses all three.

## Verified sound

Sections refer to `TauCetiRoadmap/SpectralSequencesAndConvergencePartII/README.md` at `cf484cd`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.5, field case | `R = k`, `K = L = k[0]`, `f = λ`, `g = μ` | Left `λμ` on `k ⊗ k`; middle `H^0(f ⊗ g) = λμ`; Tor terms `0`. Squares commute. | holds | none |
| 4.5, `ℤ/4 → ℤ/2` | `R = ℤ`, `g = id` on `ℤ/2[0]` | `n = 0`: left and middle `ℤ/2 → ℤ/2` isomorphisms. `n = −1`: `Tor₁(ℤ/4,ℤ/2) = {0,2} → Tor₁(ℤ/2,ℤ/2)` sends `2 ↦ 0`; middle likewise `0`. | holds | none |
| 4.5, `ℤ/2 → ℤ/4`, `1 ↦ 2` | `R = ℤ`, `g = id` on `ℤ/2[0]` | `n = 0`: left `1 ⊗ 1 ↦ 2 ⊗ 1 = 0`, middle `0`. `n = −1`: Tor map `ℤ/2 → {0,2}` isomorphism, middle the same. | holds | none |
| 4.5, zero ring and `K = 0` | `R = 0`; `K = 0` | All three terms `0` in both rows; the statement is `0 = 0`. | holds | none |
| 4.5 route: degeneration | `E₂` supported on `p ∈ {−1, 0}` | `d_r` has bidegree `(r, 1 − r)`: from `p = −1` to `p = r − 1 ≥ 1`, from `p = 0` to `p = r ≥ 2`; both targets `0`. | holds | none |
| 4.5 route: filtration and indices | positions of total degree `n` | `(0, n)`: `⊕_{i+j=n} Tor₀`; `(−1, n+1)`: `⊕_{i+j=n+1} Tor₁`. `F^1 = 0` (rows `s ≤ 0`), so `E_∞^{0,n} ≅ gr^0 = F^0 Hⁿ`, `E_∞^{−1,n+1} ≅ Hⁿ/F^0`. | holds | none |
| 4.5 route: the morphism | `φ` lifting `f` (2.6), `Tot(φ) ⊗ g` | Row index preserved, so `F^s → F′^s`; `β′ ∘ E_∞(e) = gr(h) ∘ β` at the two positions is the two squares. | holds | N02 |
| 4.5 Check 1 | `K = (ℤ →×2 ℤ)` in `−1, 0`; `K′ = ℤ/2[1]`; `L = ℤ/2[0]`; `n = −1` | `f` chain map (both composites land in `0`); `H(f) = 0`. Rows `0→0→ℤ/2→ℤ/2→0` and `0→ℤ/2→ℤ/2→0→0`. Lift to `ℤ →×2 ℤ` in `−2, −1` is `id` in degree `−1`; mod 2 it is `id` on `H^{−1} = ℤ/2`. | holds; a natural splitting would force middle `= 0` | none |
| 4.5 Check 2 | Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap` | `τ₁ = Hₚ(φ) ⊗ H_q(ψ)` at `m + 1`, `τ₂ = H_{m+1}(φ ⊗ ψ)`, `τ₃ = Tor₁(Hₚφ, H_qψ)` at `m`; instances `Projective (L.cycles q)`, `Projective (cokernel (L.iCycles q))` for `L`, `L′`. | holds | none |
| *From Tau Ceti* entry, lines 2033–2038 | same declaration | File `Kunneth/Sequence/Basic.lean` exists at the pin; components and hypotheses as stated. | holds | none |
| Layer 4 *Dependencies*, lines 1428–1429 | old line against 4.5's *Needs:* | Old line: §§1.3, 3.4, 5.3. 4.5 adds §§1.4, 3.3 and the Tau Ceti declaration: exactly the names added. | holds | none |
| *Downstream consumers*, line 1709 | CohomologyOfGroups §5.1 at this head | §5.1 cites §4.5 for naturality in both complexes (and lists it in its *Needs:* and supplier contracts), over `k` with `Tor_{≥2} = 0`. | holds | none |
| 4.3 two-column item (sample; 4.5 rests on it) | stacks-more-algebra Lemma 65.4 (0H7Z), Example 65.5 (0H80), lines 7399–7423 | Source: `E₂^{p,q} = ⊕_{i+j=q} Tor_{−p}`, `d_r` of bidegree `(r, 1 − r)`, sequence with `i+j=n` and `i+j=n+1` for Dedekind `R`. Matches; the source states no naturality. | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | SpectralSequencesAndConvergence §1.3 | yes, on main | yes | degeneration at `s` gives stabilisation everywhere; isomorphisms natural in morphisms of spectral sequences |
| 4.5 | SpectralSequencesAndConvergence §1.4 | yes, on main | yes | `E_∞ ≅ E_s` at a stabilising position, no hypothesis on the category; `E_∞(f)` agrees with page components there |
| 4.5 | SpectralSequencesAndConvergence §3.3 | yes, on main | yes | morphisms `(f, h)` with `β′ ∘ E_∞(f) = gr(h) ∘ β` |
| 4.5 | SpectralSequencesAndConvergence §3.4 | yes, on main | yes | finite filtration: finite chain with the `E_∞` as successive quotients |
| 4.5 | DerivedModuleAlgebra §0.2 | yes, on main | yes | derived tensor bifunctor `D(R) ⥤ D(R) ⥤ D(R)`, computed with a K-flat first factor |

- Downstream use: CohomologyOfGroups §5.1's natural Künneth sequence, 4 clauses: `k` of global dimension ≤ 1 → `Tor_{≥2} = 0`, the hypothesis of 4.5; `C(G; M)`, `C(H; N)` bounded above → 4.5; `K ⊗ L = K ⊗^L L` for flat `K` → 4.3 and DerivedModuleAlgebra §0.2; naturality in both complexes → 4.5.
- Previous review (same head): it had no findings; its three small corrections and two format notes were re-verified and stand (C01–C03, N01, N03), and N02 is new. Base README against head: no layer or item removed, retitled or renumbered; one heading added; the base README has no token `4.5`. `Suggested.lean` is byte-identical to the merge base.
- Placement: 4.5 follows 4.4's last Check and precedes Layer 4's *Examples*, with the next free id; no record line, tag, HTML, hidden or bidirectional character in the added lines.
- Source locators checked: 2 (stacks-more-algebra 0H7Z, 0H80). 4.5 cites no source; its statement follows from 4.3 and the cited sections, as the route shows.
- Library declarations opened at the pinned Tau Ceti: `homologyKunnethShortComplexMap` (with `homologyToTor_naturality`), `kunnethSpectralSequenceSecondPageXIso`, `quasiIso_kunnethBicomplexAugmentation`, `kunnethSpectralSequenceMapRightOfLift_hom_eq`; `Kunneth/Sequence.lean` is absent (a directory).
- Duplication: among the roadmaps on main, HomologicalStabilityOfGeneralLinearGroups's natural Künneth sequence is of group homology and KhovanovHomology §K5's is the finite free integral case; Tau Ceti has the plain-tensor case with projective cycles and boundaries of `L` only. No other owner of 4.5.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: 11 `sorry` warnings, nothing else. No change outside the pull request's own folders.
- Pull request text for this folder: the table row (§4.5, CohomologyOfGroups), "README files only", "No existing statement of a supplier is moved or renumbered" and "Every cited roadmap is on `main`" hold; the title is C01.

Overlap check: read SpectralSequencesAndConvergence, CohomologyOfGroups and DerivedModuleAlgebra (on main; CohomologyOfGroups also at this head); nothing shared. The natural two-column Künneth sequence over a ring with `Tor_{≥2} = 0` is owned here; the open EnhancedDerivedSheaves heads were matched by vocabulary only and were not opened.

Source independence: changed passages only. 7 passages compared (4.5's statement, route, two Checks, three list lines) with 1 source (stacks-more-algebra Lemma 65.4 and Example 65.5), none shared beyond the forced formulas; largest share stacks-05QI as at the merge base; no layer added, removed or reordered, so contents not compared again.

Research link: the roadmap builds the hypercohomology, composite-functor, Künneth and universal-coefficient spectral sequences of Grothendieck (1957) and Cartan–Eilenberg (1956) on SpectralSequencesAndConvergence; CohomologyOfGroups uses 4.5 for the natural Künneth theorem of group homology. Rests on the README's Summary and *Downstream consumers*.

## Not verifiable

- weibel1994 and cartan-eilenberg1956, cited in 4.3 on which 4.5 rests, are settled as uncertified; no text read. 4.5 cites neither.

## Source issues

- none

## For the human reviewers

- none
