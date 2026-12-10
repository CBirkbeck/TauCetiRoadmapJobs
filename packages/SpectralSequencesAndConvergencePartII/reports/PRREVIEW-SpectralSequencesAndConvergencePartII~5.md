# Review of SpectralSequencesAndConvergencePartII (pull request #5313 at cf484cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `8671a3a`. The added §4.5 (naturality of the two-column Künneth sequence) and the three list lines added with it were checked: the statement was recomputed on small instances, its route was followed through 4.3 and SpectralSequencesAndConvergence §§1.3, 1.4, 3.3 and 3.4 as they are on `main`, both Checks were recomputed, and the Tau Ceti declaration it names was opened at the pin. Accepted, with no finding; there are two small corrections, both on untouched text, and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the *From Tau Ceti* entry for the Künneth sequence names a file the pin does not have, and calls the sequence ℕ-indexed

In `## Exact supplier contracts`, *From Tau Ceti*, the entry for `HomologicalComplex.homologyCross` and `HomologicalComplex.homologyKunnethShortComplex_shortExact` (line 2005) gives the file as `Kunneth/Sequence.lean`. At the pinned Tau Ceti that is a directory; the sequence is in `TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Basic.lean`, the file the new entry for `homologyKunnethShortComplexMap` gives (line 2034), so the two entries now name different files for one module. The entry (line 2008) and the Tau Ceti paragraph of *Scope and ownership* (line 1807) also say the sequence is stated for `ℕ`-indexed chain complexes; the declaration is stated for `ChainComplex (ModuleCat R) I` with `I` any additive right-cancellative semigroup with a `1`, of which `ℕ` is one instance. For a separate pull request: correct the path, and say "indexed, for instance, by `ℕ`".

## C02 — Untouched text: 4.3 does not name Tau Ceti's Künneth spectral sequence, which realises its ℕ-indexed case and the page-2 naturality that 4.5's route takes from 4.3

The pinned Tau Ceti has `Kunneth/SpectralSequence.lean` and `Kunneth/Naturality.lean` beside the short exact sequence. Neither 4.3 (lines 1265–1326) nor *Scope and ownership* mentions them, so an implementer of 4.5 is not told that the naturality from page 2, which its route cites from 4.3, has a library counterpart in the `ℕ`-indexed case. A Check of 4.3 comparing them, as its Check on `homologyKunnethShortComplex_shortExact` does for the two-column sequence, would keep the record; for a separate pull request.

## N01 — The *Needs:* line of 4.5 lists a declaration only a Check uses

The *Needs:* line of 4.5 (lines 1393–1394) lists Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap`, which the route does not use; only the second Check does. Marking it "(for the second Check)" would tell an implementer so. The line also writes this roadmap's own sections as "§§1.2, 2.6, 4.3" where the other *Needs:* lines write them without the section sign.

## N02 — The *Used in* lists of three supplier-contract entries do not name 4.5

The entries for SpectralSequencesAndConvergence §§1.2–1.4, §3.3 and §3.4 in `## Exact supplier contracts` (lines 2050, 2091, 2096) each end by saying where the section is used; none names 4.5. A sentence at the end of each would keep the lists complete.

## N03 — Untouched text: source locators give line numbers of a text extraction

Some 58 locators in the README have the form "stacks-more-algebra line 7399–7412, Lemma 65.4, tag 0H7Z" (for example in 4.3, line 1270). The line numbers belong to a private text extraction and a reader holding the source cannot use them; the lemma number and tag beside them suffice. The added §4.5 has none. For a separate pull request: drop the `line N–M` parts.

## Verified sound

Sections refer to `TauCetiRoadmap/SpectralSequencesAndConvergencePartII/README.md` at `cf484cd`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.5, statement | `R = k` a field, `K = L = k[0]`, `f = λ`, `g = μ` | Left map `λμ` on `k ⊗ k`; middle `H^0(f ⊗ g) = λμ`; Tor terms `0`; squares commute, also for `λ = 0`. | holds | none |
| 4.5, statement | `R = ℤ`, `f : ℤ/2[0] → ℤ/4[0]`, `1 ↦ 2`, `g = id` on `ℤ/2[0]` | `n = 0`: left `1 ⊗ 1 ↦ 2 ⊗ 1 = 0`, middle `0`. `n = −1`: `Tor₁(f, id)`: `ℤ/2 → (ℤ/4)[2]`, `1 ↦ 2`, iso; middle likewise iso. | holds | none |
| 4.5 route: degeneration | columns `p ∈ {−1, 0}`, `d_r` of bidegree `(r, 1 − r)`, `r ≥ 2` | From `p = −1` to `p = r − 1 ≥ 1`; from `p = 0` to `r ≥ 2`; into `−1` from `−1 − r`; into `0` from `−r`: all zero groups. | `E₂ = E_∞` | none |
| 4.5 route: filtration and positions | `F^s` = rows of index `≥ s`, `s ≤ 0` | `F^1 = 0`, so `gr^0 Hⁿ = F^0 Hⁿ = E_∞^{0,n}`; `gr^{−1} = Hⁿ/F^0 = E_∞^{−1,n+1}`, total degree `n`, Tor index `i + j = n + 1`. | matches 4.3 | none |
| 4.5 route: the morphism | lift `φ` of `f` (2.6, "chain maps lift"), `Tot(φ) ⊗ g` | `φ` keeps the row index, so `F^s → F′^s`; `β′ ∘ E_∞(e) = gr(h) ∘ β` at the two positions gives right and left squares. | holds | none |
| 4.5 Check 1 | `K = (ℤ →×2 ℤ)` in degrees `−1, 0`; `K′ = ℤ/2[1]`; `L = ℤ/2[0]`; `n = −1` | `f` is a chain map (`K′^0 = 0`). `H^{−1}(K) = 0 = H^0(K′)`, so `H(f) = 0`. Rows `0→0→ℤ/2→ℤ/2→0` and `0→ℤ/2→ℤ/2→0→0`; lifted middle map is `id` of `ℤ/2`. | holds; a natural splitting would force middle `= 0` | none |
| 4.5 Check 2 | Tau Ceti `HomologicalComplex.homologyKunnethShortComplexMap`, `Kunneth/Sequence/Basic.lean` | `τ₁ = ⊕ Hₚ(φ) ⊗ H_q(ψ)` at `m + 1`; `τ₂ = H_{m+1}(φ ⊗ ψ)`; `τ₃ = Tor₁(Hₚ φ, H_q ψ)` at `m`; instances `Projective (cycles q)`, `Projective (cokernel (iCycles q))` for `L`, `L′`. | as stated | none |
| *From Tau Ceti* entry, lines 2033–2038 | same declaration | File path exists at the pin; components and hypotheses as the entry says; no statement beyond the declaration's. | true | none |
| Layer 4 *Dependencies*, lines 1428–1429 | old line against 4.5's *Needs:* | Old line has §§1.3, 3.4, 5.3; 4.5 adds §§1.4, 3.3 and the Tau Ceti map: exactly what the added sentence names. | true | none |
| *Downstream consumers*, line 1709 | CohomologyOfGroups §5.1 at this head | §5.1's route cites §4.5 for naturality in both complexes over `k` with `Tor_{≥2}^k = 0`; its supplier entry restates 4.5 faithfully. | true | none |
| 4.3 two-column item (affected: 4.5 rests on it; sample) | stacks-more-algebra Lemma 65.4 (0H7Z), Example 65.5 (0H80), lines 7399–7423 | Source: `E₂^{p,q} = ⊕_{i+j=q} Tor_{−p}`, `d_r` of bidegree `(r, 1 − r)`, on `D^b(R)`; sequence with `i+j=n`, `i+j=n+1`. README says "proved there for bounded complexes". | agrees; source states no naturality | none |
| SpectralSequencesAndConvergence §3.3 locator | stacks-012K Lemma 24.4 (012O), line 3055 | Source: a filtered morphism induces a morphism of spectral sequences. Supports 4.5's use through 1.2. | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | SpectralSequencesAndConvergence §1.3 | yes, on main | yes | degeneration at `s` gives stabilisation everywhere from `s`; isomorphisms natural in morphisms |
| 4.5 | SpectralSequencesAndConvergence §1.4 | yes, on main | yes | `E_∞ ≅ E_s` at a stabilising position, no hypothesis on the category |
| 4.5 | SpectralSequencesAndConvergence §3.3 | yes, on main | yes | morphisms `(f, h)` with `β′ ∘ E_∞(f) = gr(h) ∘ β` |
| 4.5 | SpectralSequencesAndConvergence §3.4 | yes, on main | yes | finite filtration whose successive quotients are the `E_∞` |
| 4.5 | DerivedModuleAlgebra §0.2 | yes, on main | yes | derived tensor on `D(R)`, computed by K-flat resolutions of one variable |

- Downstream use: CohomologyOfGroups §5.1's natural Künneth sequence of group homology, 4 clauses: `k` with `Tor_{≥2}^k = 0` → 4.5's hypothesis; `C(G; M)`, `C(H; N)` bounded above → 4.5; `K ⊗ L = K ⊗^L L` for `K` flat → 4.3 with DerivedModuleAlgebra §0.2; naturality in both complexes → 4.5.
- Previous review (same head): no findings to account for. Its correction on the pull request's title is repaired: the title now reads "…of algebraic K-theory and homological-algebra roadmaps" and the opening names this roadmap. Its two corrections on untouched text and two format notes stand (C01, C02, N01, N02 above).
- Record: base README against head, no layer or item removed, retitled or renumbered; one heading added (4.5), after 4.4's last Check and before Layer 4's *Examples*; the base README has no id 4.5. Added lines carry no record line, tag, HTML, link or hidden character.
- Source locators checked against the text: 3 (stacks-more-algebra 0H7Z, 0H80; stacks-012K 012O). 4.5 cites no source; its statement follows from the sections its *Needs:* line cites. The rest of the seeded sample lies in untouched, unaffected text.
- Library declarations opened at the pinned Tau Ceti: `homologyKunnethShortComplexMap`, `homologyToTor_naturality`, `homologyTorToHomologyQuotient_naturality` (`Kunneth/Sequence/Basic.lean`); Mathlib has no natural Künneth sequence.
- Duplication: Tau Ceti has only the plain-tensor case with projectivity hypotheses on `L`; HomologicalStabilityOfGeneralLinearGroups and K3BlochGroups on main speak of Künneth sequences of groups and spaces; no roadmap, open or on main, states 4.5's sequence for bounded-above complexes.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean` (unchanged by the pull request): 11 `sorry` warnings, nothing else. The change adds no Lean declaration, and the roadmap's `Suggested.lean` carries no signature for Layer 4's two-column sequence, so none was due.
- Pull request text for this folder: the table row (§4.5, for CohomologyOfGroups), "README files only", "an identifier the README did not use" and "Every cited roadmap is on `main`" all agree with the head.

Overlap check: read SpectralSequencesAndConvergence, CohomologyOfGroups and DerivedModuleAlgebra (on main; CohomologyOfGroups also at this head) and EnhancedDerivedSheaves (open); nothing shared. The natural two-column Künneth sequence is owned here, and CohomologyOfGroups cites it.

Source independence: changed passages only. 7 passages compared (4.5's statement, route, two Checks, three added list lines) with 2 sources (stacks-more-algebra Lemma 65.4 and Example 65.5; stacks-012K Lemma 24.4), none shared beyond the forced formula of the sequence. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap builds the double-complex, hypercohomology, composite-functor, Künneth and Bockstein spectral sequences of Grothendieck (1957) and Cartan–Eilenberg (1956) in the convergence language of SpectralSequencesAndConvergence; CohomologyOfGroups uses them, and through 4.5 the natural Künneth theorem of group homology. Rests on the README's Summary and *Downstream consumers*.

## Not verifiable

- weibel1994 and cartan-eilenberg1956, cited in 4.3 on which 4.5 rests, are settled as uncertified; their text was not read. 4.5 cites neither.

## Source issues

- none

## For the human reviewers

- none
