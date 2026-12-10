# Review of EllipticCohomology (pull request #5314 at 1b86216)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 311 changed lines since `8671a3a`. I checked the six new units (E2 item 6, E3 item 1, E5 items 1–3, E6 item 1), the new supplier subsections and paragraphs with every section they cite, Goerss Theorem 3.6 at its locator, the E4.U sample and the unchanged `Suggested.lean`, and the new mathematics recomputes throughout. Two findings block: E5 item 3 makes EllipticCohomology and StableHomotopyKTheory each other's supplier, and E2 item 6 takes from Goerss Theorem 3.6 a mapping-space classification that the theorem does not state, although the classification is true. One question for the author and one format note remain, and nothing is left for a human to decide.

## R01 (P2) — E5 item 3 makes EllipticCohomology and StableHomotopyKTheory suppliers of each other

The two roadmaps now cite each other, so neither can be completed before the other. That breaks the rule that supply runs in one direction. StableHomotopyKTheory §7.31 needs "EllipticCohomology E4.A" (its *Needs:* line, `TauCetiRoadmap/StableHomotopyKTheory/README.md` line 2705, and its supplier contracts, lines 2781 and 2853). The merge order also puts EllipticCohomology before StableHomotopyKTheory. The change adds the reverse edge in three places: the *Needs:* line of E5 item 3 (README line 1934), the E5 Dependencies sentence (line 1958) and the new subsection "From TauCetiRoadmap.StableHomotopyKTheory" (lines 2317–2321). The dependency check reports nothing because the loop closes between roadmaps, not between sections. The pull request's own notes acknowledge it as "an edge back between the two roadmaps".

The smallest repair stays inside E5 item 3. From §5.13 the item needs only one single-coloured ∞-operad, and its argument never uses the little cubes. An O-monoidal ∞-groupoid X^⊗→O^⊗ makes sense for any ∞-operad O (EnhancedDerivedSheaves §E5:abstract.1). Every ∞-operad maps to the commutative one, so BGL₁R is O-monoidal. The step that identifies the underlying object as colim_X L_f is the finality of the fibre over the terminal object of (O^⊗_act)_/⟨1⟩, which EnhancedDerivedSheaves §E3.1 states for every coCartesian fibration. State item 3 for a single-coloured ∞-operad O, with E_n as the instance its consumer uses. GeneralAlgebraicKTheoryPartII comes after StableHomotopyKTheory and can take E_n from §5.13 itself. Then drop the StableHomotopyKTheory subsection and the clause in the Dependencies. If E_n must stay in this item, it has to come from a roadmap earlier than both. None states it now. GeneralizedCohomology G2.11 has the operadic nerve of a locally Kan simplicial operad, so a supplier addition there could apply it to Sing of the little n-cubes operad.

## R02 (P2) — Goerss Theorem 3.6 does not state the mapping-space clause that E2 item 6 says it takes from it

E2 item 6 (README lines 719–733) lists four clauses as "the Goerss–Hopkins–Miller theorem (Goerss Theorem 3.6), which this item takes from that source and does not derive". The third clause is the homotopy equivalence from the space of E∞ maps E(k,Γ₀)→E(k′,Γ₀′) to the set of morphisms in FG_p. The item derives from it that the E∞ automorphisms form the discrete group 𝔾(k,Γ₀), and from that its comparison of coherent actions. E3 item 1 and E6 item 1 use that comparison to identify the deck actions. So the load-bearing clause rests on a locator that does not contain it.

Goerss's Theorem 3.6 (arXiv 0910.5130, printed p. 1005–17; goerss-tmf line 656) states three things: a 2-periodic commutative ring spectrum with π₀ the Lubin–Tate ring and a universal deformation as formal group; a contractible space of such realizations; and an action of Aut(F,Γ) by ring maps. It adds one sentence saying that the assignment is a functor on "a category of height n formal groups". It names neither the morphisms nor any mapping space, so the explicit π₀ description in the second clause is not there either. The clause itself is true as the item states it, for perfect fields and formal groups of the same height. Lurie states it in *Elliptic Cohomology II*, Theorem 5.0.2(ii) and Remark 5.0.6 (the author's page; lurie-elliptic-ii lines 7449–7451 and 7543–7551). Lurie's remark is stated for one height, as the item's clause is.

The repair: attribute only the existence, uniqueness and automorphism-action clauses to Goerss Theorem 3.6. For the mapping-space clause and the π₀ description of E(i,f), either name a source that states them (Lurie's Theorem 5.0.2(ii) and Remarks 5.0.6–5.0.7, added to the References) or give them a route through E2.3's Goerss–Hopkins obstruction tower and mapping-space classification at height h. The sentence "Prove … which this item takes from that source and does not derive" would then read as the target it is.

## N01 — A commit hash in the Tau Ceti contract

The new paragraph opens "At the repository's pin `f98bd9c`" (README line 2241). The hash goes stale at the next pin bump, and the other contract paragraphs give only declarations and files. Dropping the hash leaves the sentence true at every pin that has the two criteria.

## Questions for the author

- E5 item 1 says "Regard R, through GeneralizedCohomology §2.11, as a commutative algebra in spectra" (line 1850). In G2.11 I found the symmetric monoidal Sp∞ and a rectification limited to associative algebra/module data ("not to an arbitrary homotopy ring"). I found no comparison from G's strict commutative ring spectra, on which E5's gl₁ is built, to commutative algebras in Sp∞, and Mod_R and Line_R need that comparison. Which section supplies it? StableHomotopyKTheory §5.13's operadic localization comparison does, but citing it would add to R01. What stopped me: G2.11 runs about 900 lines. I searched it for commutative, E∞ and CAlg and found nothing, but the comparison may follow from its monoidal localization in a way I did not reconstruct.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| E2.6 marking and GHM clauses | h=1, k=𝔽_p, Γ₀=Ĝ_m; heights 1 vs 2 | A=ℤ_p, 𝔾=ℤ_p×; FG_p isomorphisms preserve height, so Hom_FG is empty across heights | holds as stated, for one height | none |
| E2.6 mapping-space clause vs source | Goerss Thm 3.6; Lurie Thm 5.0.2(ii), Rem 5.0.6 | Goerss: existence, contractible realizations, Aut action only; Lurie: Map≃Hom_FG | true, mis-sourced | R02 |
| E2.6 uniqueness of marked E | Lurie Prop. 5.0.4 | even periodic + universal deformation forces K(n)-local; compatible equivalence unique by rigidity | holds | none |
| E2.6 Checks | [−1] on Ĝ_m; Honda h=2 over 𝔽_{p²} | [−1] acts −1 on π₂, trivially on π₀; ζ↦ζ^p≠ζ since p²−1∤p−1 | true | none |
| E3.1 K(2)-local sections | K(1)-local X; U with no supersingular point | K(2)∧L₁S=L₁K(2)=0 so L_K(2)X=0; both sides 0 | holds | none |
| E3.1 Aut(C₉), y²=x³−x | substitution x=u²x′+r, y=u³y′+su²x′+t in char 3 | y′²=x′³−u⁻⁴x′+(r³−r)/u⁶, s=t=0 forced; 4·3=12 | true | none |
| E3.1 points, p=3 | #C(𝔽₃), #C(𝔽₉), π² | 4, tr 0, π²=−3; 9+1+6=16; π²≡1 mod 4 so C₉[4]⊂C₉(𝔽₉) | true | none |
| E3.1 orbits and stabilizer | 96 bases, Aut 12, Frobenius | 8 geometric points; deg(π−α)=4−Tr∈[1,7], 16∤; 4 closed points; Stab order 24 | true | none |
| E3.1 Checks | (u,r)=(i,0); N=2 | (−iy′)²=−y′²=−x′³+x′; Frobenius i↦i³=−i; −1 fixes C₉[2] | true | none |
| E3.1 G₂₄ product | associativity of (σ,α)(τ,β)=(στ,α∘σ(β)) | both bracketings give (στρ, α∘σ(β)∘στ(γ)) | group law holds | none |
| E5.1 lines | R=Hℤ; R=0; Hℤ π₀Aut vs π₀Ω^∞ | Line≃Bℤ/2, ΣHℤ other component; all points; ℤ^× vs ℤ | true | question on G2.11 |
| E5.2 Thom modules | X=S¹ with a=−1, R=S; a=1; X=∅ | cofib(2)=S/2, π₀=ℤ/2; R⊕ΣR=R⊗Σ^∞_+S¹; 0 | true | none |
| E5.3 multiplicative Thom | X=ℤ discrete; nonabelian discrete X, n=1 | R[t^{±1}]; π₀=ℤ[X], gh≠hg; underlying object colim_X L_f by terminal-fibre finality | true | R01 (supplier) |
| E6.1 C: y²+y=x³ over 𝔽₂ | #C(𝔽₂), Δ, j | 3 points, tr 0, π²=−2; Δ=−27≡1; c₄=0 so j=0 | supersingular | none |
| E6.1 Aut(C₄) | substitution in char 2 | u³=1, r=s², s⁴=s, t²+t=s³: 3·4·2=24 | true | none |
| E6.1 level-3 locus | 48 bases / 24; Weil pairing ω, ω² | 2 geometric points swapped by Frobenius; one closed point, residue 𝔽₄; matches ModularCurves §5.2 Check | true | none |
| E6.1 Checks | (1,1,1,ω); GL₂(𝔽₃) | (y′+x′+ω)²+y′+x′+ω=(x′+1)³ since ω²+ω=1; 48=2·24 | true | none |
| E4.U sample (CDvN) | Props 5.4, 5.9, 6.19, 7.2; Lemma 5.7; Notation 5.10; Cor 5.11 | vanishing (21,1),(21,2),(20,2),(20,3); τ² iso; ℤ/8 generator; 4κ̄=ν²κ; d₅Δ=±h₂g, ±αβ² | all match | none |
| Deligne headline (Lean) | y²=x³−x over ℤ | c₄=48, c₆=0, Δ=64: 48³=110592=1728·64 | relation holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| E2.6 | BordismFormalGroups §1.5 | yes | yes | height and Lazard's classification |
| E2.6 | BordismFormalGroups §5.4 | yes | yes | Landweber exact functor theorem |
| E2.6 | BordismFormalGroups §5.5 | yes | yes | universal deformation over W(k)[[t]]; leaves the E∞ realization to EllipticCohomology |
| E2.6 | GeneralizedCohomology §2.11 | yes | yes | coherent nerves of G's model categories |
| E3.1 | BordismFormalGroups §6.4 | yes | yes | chromatic fracture |
| E3.1, E6.1 | BordismFormalGroups §6.5 | yes | yes | Borel finite-group actions, induction |
| E3.1, E6.1 | ModularCurves §2.6 | yes | yes | α²−[tr α]α+[deg α]=0, (tr α)²≤4 deg α |
| E3.1, E6.1 | ModularCurves §5.2 | yes | yes | Y_full(N), N≥3, adjugate action, det_N |
| E3.1, E6.1 | ModularCurves §7.3 | yes | yes | supersingular formal group of height 2; j-criteria at 2, 3 |
| E5.1 | GeneralizedCohomology §2.11 | yes | not found for commutative data | question for the author |
| E5.1–E5.3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | operadic algebras, Mod_A(C) |
| E5.1 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | presentable categories and spectra |
| E5.2, E5.3 | EnhancedDerivedSheaves §E3.1 | yes | yes | Kan extensions; finality of a terminal fibre |
| E5.3 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | O-monoidal ∞-categories |
| E5.3 | StableHomotopyKTheory §5.13 | yes | yes | little n-cubes and E_n; mutual citation (R01) |

- Downstream use: GeneralAlgebraicKTheoryPartII §8.6 at p=3, 4 clauses: E₂ over 𝔽₉ → E2.6; G₂₄ semilinear action → E3.1 with E2.6; L_K(2)TMF≃E₂^hG₂₄ → E3.1; K(2)-localization → BordismFormalGroups F6.
- Downstream use: GeneralAlgebraicKTheoryPartII §4.31's E_n Thom algebra, 4 clauses: R-lines → E5.1; Thom colimit → E5.2; E_n structure → E5.3; E_n itself → StableHomotopyKTheory §5.13 (R01).
- Source locators checked against the text: Goerss Theorem 3.6; CDvN Propositions 5.4, 5.9, 6.19, 7.2, Lemma 5.7, Notation 5.10, Corollary 5.11; Lurie Theorem 5.0.2, Proposition 5.0.4, Remarks 5.0.6–5.0.8 (to test R02).
- Library declarations opened at the pins: Tau Ceti `WeierstrassCurve.isSupersingular_iff_j_eq_zero_of_char_two` and `…_of_char_three` (TauCeti/AlgebraicGeometry/EllipticCurve/Supersingular.lean, pin f98bd9c), with `WeierstrassCurve.IsSupersingular` read over the algebraic closure; Mathlib `WeierstrassCurve.variableChange_def` (Mathlib/AlgebraicGeometry/EllipticCurve/VariableChange.lean).
- Cross-roadmap citations resolved: 15 rows above, plus GeneralAlgebraicKTheoryPartII §§4.31, 4.32, 8.6 and ChromaticHomotopyTheory §4.2 for the new downstream sentences.
- Record: no layer or item of the README at the merge base removed or renumbered; 311 insertions, 0 deletions; no `gap:` or contract wording in the folder.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; it checks sections, so the roadmap-level loop of R01 is outside what it reports.
- Automatic checks: all passed; the bare `import Mathlib` note is form only and not raised.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EllipticCohomology/Suggested.lean` gives only the two `sorry` warnings (lines 52, 63); the file is unchanged by this pull request.
- Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII, ChromaticHomotopyTheory and StableHomotopyKTheory. Lubin–Tate deformations belong to BordismFormalGroups F5.5 (cited) and the E∞ realization to EllipticCohomology (as F5.5 says). The faithful Galois extension TMF[1/N]→TMF(N) belongs to ChromaticHomotopyTheory §5.1, and E6.1 does not restate it. E_n belongs to StableHomotopyKTheory §5.13 (R01). StringOrientation shares nothing new.

Source independence: 7 passages compared (changed passages only) with 3 sources (goerss-tmf, lurie-elliptic-ii, cdvn-dss-tmf); none shared beyond forced terms; largest share cdvn-dss-tmf, 27 of about 115 source mentions; contents not compared (no layer added, removed or reordered).

Research link: E2.6 is the Goerss–Hopkins–Miller theorem (Goerss 2009, Theorem 3.6; Lurie, Elliptic Cohomology II, Theorem 5.0.2). E3.1 and E6.1 are the K(2)-local descriptions of TMF at 3 and 2 that chromatic computations use. The roadmap's goals are the Carrick–Davies–van Nigtevecht Gap Theorem (2024) and the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- The units spectrum source ABGHR and the Ando–Blumberg–Gepner parametrized Thom spectra were not opened. The new E5 items cite no source; I checked them against their supplier sections and by the computations above.

## Source issues

- none

## For the human reviewers

- none
