# Review of DirectSummandsAndBigCohenMacaulay (pull request #5319 at b85e5fc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 README lines changed since `35182ab`, together with the pull request's title and description. The change re-labels the PerfectoidSpacesPartII citations of seventeen *Needs:* lines from that roadmap's former identifiers to its section numbers; every new number names the section the old label named, and that section states what is used. There is no finding. One small correction (the Layer 6 Dependencies paragraph no longer covers two inputs of §6.5) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The Layer 6 Dependencies paragraph no longer lists the Kummer tower and the flat integral model that §6.5 needs

A reader who takes the external inputs of Layer 6 from its Dependencies paragraph (line 1088) misses two of the four inputs of §6.5. The *Needs:* line of §6.5 (line 1080) cites PerfectoidSpacesPartII §5.4 (normalized kummer tower), §5.8, §5.11 (flat integral model) and PerfectoidSpaces §P0. Before this change the paragraph covered §5.4 and §5.11 through its item "PerfectoidSpacesPartII §RA.5" without a unit name; that item is removed, and the paragraph now names only the pure map, the perfectoid Riemann extension and "kummer almost faithful flatness" from that roadmap. Adding "PerfectoidSpacesPartII §5.4 (normalized kummer tower); PerfectoidSpacesPartII §5.11 (flat integral model)" to the paragraph restores the agreement. No statement is affected: the supplier contract (line 1394) still names both.

## N01 — The README still cites sources by line numbers of a text extraction

For example "ANDRE18B line 868" in §1.2 (line 346) and "ANDRE18B line 780" in §6.2 (line 1012). A reader holding the paper cannot resolve them; a printed locator stands beside each, so they could be dropped.

## N02 — One supplier unit is cited under two labels

The *Needs:* lines now write PerfectoidSpacesPartII §5.1, §5.8, §3.6 and so on, while the statements, the proof routes, the Dependencies paragraphs of Layers 0–7 and the contract still write §RA.5 (pure map), §RA.3, §RA.1 for the same units (for example lines 51, 320, 348, 1010, 1088). Both forms resolve, through the supplier's table of former identifiers, but a reader matching a *Needs:* line to its layer's Dependencies has to go through that table. One form throughout would spare it.

## Previous findings

The previous review raised no finding (R-numbered) and no small correction; its format note is accounted for.

- N01 (extraction line numbers) — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.1, splitting iff purity for S finitely presented, cited to PerfectoidSpacesPartII §5.1 | ℤ → ℤ[i]; ℤ → ℚ; K → 0 | ℤ[i] free: a + bi ↦ a retracts, pure. ℚ: ℤ/2 ⊗ ℚ = 0, not pure, Hom(ℚ, ℤ) = 0, not split (not f.p., no clash). Zero algebra: 1 ↦ 0, neither | agrees with §5.1's last API bullet (f.p. ⇒ pure iff retraction) | none |
| §2.3 route, Kummer purity, cited to §5.9 | k = 𝔽₂, n = 0, g = 2 excluded (g ∈ pA); n = 1, g = T, l = 1 | A = ℤ₂⟦T⟧, A[T^{1/2}] free on 1, T^{1/2}; coefficient of 1 is a retraction; §5.9 states A°_{j0} ⊆ A°_{jl} pure for all j, l | section states what is used | none |
| §3.6 limit argument, cited to §§0.1, 0.3, 0.4, 1.3, 1.4 | constant tower V; zero tower | constant: lim = V, lim¹ = 0, kernel/cokernel towers zero, almost-pro-zero for every k with n′ = n. §0.3 gives lim and lim¹ killed by each `t^{1/p^k}`; §1.4 has no regularity hypothesis on g, as §3.6 needs | labels and contents match | none |
| §6.5 *Needs:* against Layer 6 Dependencies | the four items of line 1080 | §5.8 and §P0 listed at line 1088; §5.4 and §5.11 not listed (formerly under the bare §RA.5 item) | two items missing | C01 |

The rows of the previous review, of `35182ab`, and of the reviews before it, for untouched statements stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.1, 0.2, 1.2, 5.1, 5.4, 6.1, 6.3 | PerfectoidSpacesPartII §5.1 (pure map) | yes, `### 5.1 pure (universally injective) module and ring maps` | yes: purity, composition, base change, filtered colimits, left factor, f.p. ⇒ pure iff retraction, contraction via injectivity mod I | was §RA.5 (pure map) |
| §§2.2, 4.8, 6.5 | PerfectoidSpacesPartII §5.11 (flat integral model) | yes, `### 5.11 the faithfully flat integral model` | yes: S faithfully flat over A, almost isomorphic to the completed tower | was §RA.5 |
| §§2.2, 4.8 | PerfectoidSpacesPartII §5.12 (ramified kummer almost flatness) | yes, `### 5.12` | yes: almost flatness and purity modulo pᵐ for finite B étale away from pg | was §RA.5 |
| §2.2 | PerfectoidSpacesPartII §5.2 (almost pure map) | yes, `### 5.2 almost pure maps and almost flatness` | yes | was §RA.5 |
| §§2.2, 4.6 | PerfectoidSpacesPartII §5.3 (krull detection lemma) | yes, `### 5.3` | yes: R Noetherian, M finite, S faithfully flat, K idempotent; local case gives M = 0 | was §RA.5 |
| §2.3 | PerfectoidSpacesPartII §5.9 (kummer purity) | yes, `### 5.9 purity of normalized Kummer extensions` | yes | was §RA.5 |
| §§3.5, 7.8 | PerfectoidSpacesPartII §1.1 (annular tower) | yes, `### 1.1 the annular tower` | yes: A⟨tⁿ/g⟩ with restriction maps | was §RA.1 |
| §3.6 | PerfectoidSpacesPartII §1.3, §1.4 | yes, `### 1.3 derived form …`, `### 1.4 … without regularity of g` | yes | was §RA.1 |
| §3.6 | PerfectoidSpacesPartII §0.1, §0.3, §0.4 | yes, `### 0.1`, `### 0.3`, `### 0.4` | yes: towers, derived limits almost zero, linear functors (Hom, Ext, ⊗, Tor) | was §RA.0 |
| §§4.8, 6.2, 6.5 | PerfectoidSpacesPartII §5.8 (kummer almost faithful flatness) | yes, `### 5.8 André's flatness theorem for the Kummer tower` | yes, over W(k)⟦T⟧; the ramified several-element form is §6.5 here | was §RA.5 |
| §6.2 | PerfectoidSpacesPartII §3.6 (perfectoid riemann extension) | yes, `### 3.6 André's perfectoid Riemann extension theorem` | yes: integral closedness after inverting g | was §RA.3 |
| §6.5 | PerfectoidSpacesPartII §5.4 (normalized kummer tower) | yes, `### 5.4 the normalized two-index Kummer tower` | yes: the tower over W(k)⟦T₁, …, T_n⟧ that §6.5 rebuilds over B′ | was §RA.5 |
| §1.2 | DerivedModuleAlgebra §1.M.2 | yes, `### 1.M.2 Matlis duality and completion inputs` (a folder of this pull request) | yes: injective hull E of κ for any residue field; biduality for finite M over complete R, which at M = R gives Hom_R(E, E) = R | unchanged citation |
| §2.2 | PerfectoidSpaces §P0 (almost algebra lower shriek shriek) | yes, `### P0.9 the left adjoint B_!! on algebras` | yes: B_!! unital, (B_!!)^a ≅ B, left adjoint of almostification | unchanged citation |
| §3.5 | PerfectoidSpaces §P3 (almost purity theorem) | yes, `### P3.13 the almost purity theorem` | yes: for any perfectoid Tate ring, finite étale S is perfectoid with S° almost finite étale over R° | unchanged citation |
| §3.5 | PerfectoidSpaces §P3 (integral closure almost finite etale) | yes, `### P3.12 the integral closure is almost finite étale` | yes: (i) almost finite étale, (iv) almost split when S is faithfully flat over R | unchanged citation |
| §3.5 | PerfectoidSpaces §P0 (almost dual and trace) | yes, `### P0.12 duals and traces` | yes: dual, trace and trace form of an almost finite projective algebra | unchanged citation |
| §3.6 | DerivedModuleAlgebra §1.E.0 | yes, `### 1.E.0 Finite models and the effectivity interfaces` | yes: perfect = bounded finite projective representative; derived scalar extension preserves perfect complexes | unchanged citation |
| §3.6 | DeformationAndDerivedPatchingAlgebra §7.3 | yes, `### 7.3 Minimal finite free representatives and residual detection` | yes: over a local ring, a bounded finite free representative of Q₀, used to represent K termwise | unchanged citation |
| §4.6 | PerfectoidSpaces §P0 (change of basic setup) | yes, the unit *change-of-basic-setup* of `### P0.16 inverting an element of m` | yes: (i) almost modules over S_W are modules over W^a; quotient case W = V/I included | unchanged citation |
| §4.8 | DeformationAndDerivedPatchingAlgebra §§1.9, 1.10, 4.1 | yes, `### 1.9`, `### 1.10`, `### 4.1 Finiteness from a residual fibre` | yes: series presentation from chosen lifts; residue extension with m_R R′ = m_R′ and Cohen lifting W(k) → B; finite residual fibre over complete A ⇒ B finite | unchanged citation |
| §4.8 | PerfectoidSpaces §P0 (almost algebra lower shriek shriek) | yes, `### P0.9` | yes, as for §2.2 | unchanged citation |
| §5.4 | SchemeAndStackFoundations §0.11 | yes, `### 0.11 Descent along field extensions, absolute integral closure, unramified morphisms` | yes: absolute integral closure, affine model Spec A⁺, independent of the closure | unchanged citation |
| §6.1 | DeformationAndDerivedPatchingAlgebra §1.10 (strict Cohen rings and compatible coefficient lifting) | yes, `### 1.10 Coefficient choices and residue extension`, second paragraph | yes: existence of strict Cohen rings; lifting C → R for a prescribed residue map, p-torsion allowed | unchanged citation |
| §6.2 | DeformationAndDerivedPatchingAlgebra §§1.9–1.15 | yes, `### 1.9` to `### 1.15`, seven consecutive sections | yes for what the route uses (§1.9 presentations, §1.10 residue extension and Cohen lifting, §1.13 flat completion); §§1.11, 1.12, 1.14, 1.15 are cited but not named in the route | unchanged citation; the range is wider than the route |
| §6.5 | PerfectoidSpaces §P0 (almost algebra lower shriek shriek) | yes, `### P0.9` | yes, as for §2.2 | unchanged citation |
| §7.8 | PerfectoidQuotients §1.3 | yes, `### 1.3 Rational root neighborhoods and the saturated root extension` | yes: the root neighbourhoods B_ℓ and the saturated extension adjoining p-power roots of g | unchanged citation |

- Cross-roadmap citations resolved, 15 distinct sections of PerfectoidSpacesPartII in 17 changed *Needs:* lines (the table above), read in that roadmap's README, which at this head is identical to `main`'s; its table of former identifiers maps RA.0–RA.5 to Layers 0–5 in the order of the unit names, and each new number agrees with it. The other roadmaps those 17 lines cite (PerfectoidSpaces, DerivedModuleAlgebra, DeformationAndDerivedPatchingAlgebra, SchemeAndStackFoundations, PerfectoidQuotients; 15 further rows) were opened at this head too: each cited section exists and states what is used.
- Source locators: no changed passage carries a source locator. Of the seeded sample, §§0.1, 2.3 and 3.6 fall in the change through their *Needs:* lines only; their supplier sections were read (rows above). The other sampled targets are untouched and stand as verified in the earlier full review.
- The bare item "PerfectoidSpacesPartII §RA.5" is gone from the *Needs:* line of §6.2 and from the Layer 6 Dependencies; §6.2 cites §6.5 for the ramified several-element input, whose *Needs:* line names the units (§§5.4, 5.8, 5.11).
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `TauCetiRoadmap/DirectSummandsAndBigCohenMacaulay/Suggested.lean` gives ten `declaration uses sorry` warnings (lines 88, 99, 108, 115, 124, 131, 149, 166, 219, 228) and nothing else; the file is unchanged since `35182ab`.
- Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base `66d1f26` the folder changes README.md only (59 insertions, 29 deletions); three headings added (§6.5, §7.9, the AdicCoefficientsAndComparisonsPartII contract), none removed or retitled; no layer added, removed or reordered. Outside the pull request's ten folders the diff against `main` is empty.
- The pull request's text against the head: the paragraph on this roadmap says `main` now writes the section numbers in the *Needs:* lines (§6.1: §5.1; §6.2: §§3.6 and 5.8), that the bare §RA.5 label is gone from §6.2 and from Layer 6's Dependencies, and that §6.5 cites PerfectoidSpacesPartII §§5.4, 5.8 and 5.11: each holds at this head (lines 994, 1027, 1080, 1088; the merge base has the bare label at its line 1023). The sentence on the three declarations stated by their consumer (§6.1, §6.5, §7.9) and the row DeformationAndDerivedPatchingAlgebraPartII §K0.8 still describe the folder's change. No sentence is contradicted and no change of the folder is unstated.
- Overlap check: read PerfectoidSpacesPartII, PerfectoidQuotientsPartII, DeformationAndDerivedPatchingAlgebra; nothing shared. PerfectoidSpacesPartII (Layer 5 and its downstream-consumers entry, read at this head) owns the flatness theorem over W(k)⟦T⟧ and §6.5 only the ramified several-element extension; for the other two the scope read in the previous review stands, neither folder being changed by this pull request. The one other open pull request that changes this roadmap merges cleanly with this head; no cited id is dropped by an open pull request, and this pull request drops none.
- Source independence: changed passages only; the 17 changed lines are *Needs:* lines made of section numbers and unit names, with no prose to set beside a source (0 passages compared with 0 sources, none shared); largest share ANDRE18B; no layer added, removed or reordered, so contents were not compared again.
- Research link: Layers 2–7 state André's direct summand and big Cohen–Macaulay existence theorems (André 2018), Bhatt's perfectoid proof and derived variant (Bhatt 2018), Heitmann–Ma weak functoriality (2018), and R⁺ results used by Bhatt–Ma–Patakfalvi–Schwede–Tucker–Waldron–Witaszek (2020); rests on the README's sources ANDRE18B, BHATT18, HEITMANNMA18, BMPSTWW.

## Not verifiable

- HH95, HH92 and BH93 are recorded as uncertified and cited by locator only; no changed passage cites them.
- The description was read as far as its quotation reaches (into the generated merge-order block); what follows the cut was not checked.

## Source issues

- none

## For the human reviewers

- none
