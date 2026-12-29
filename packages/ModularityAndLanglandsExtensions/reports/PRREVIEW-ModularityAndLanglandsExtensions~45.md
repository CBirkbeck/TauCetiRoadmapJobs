# Review of ModularityAndLanglandsExtensions (pull request #10020 at 5238cd4)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 81 changed lines since `fe246a6`. The restated §5.2, the changed bullet of §5.6, the new §5.12 and the new supplier-contract entries were checked statement by statement, with every cited supplier section opened and the Arthur locator read. The mathematics of the change holds wherever it could be computed, but one finding blocks: the hypothesis "admissible" of Functoriality_W rests on a notion of semisimple element of an L-group that ReductiveGroupsPartII RG2.5.4 gives only by the name of a Tau Ceti declaration, and the pinned Tau Ceti has no such declaration. There are five small corrections (two on untouched text) and no format note; nothing is left for a human to decide.

## R01 (P2) — The admissibility hypothesis of Functoriality_W has no definition: RG2.5.4 defines "semisimple" only as `TauCeti.Langlands.LGroup.IsSemisimple`, which the pinned Tau Ceti does not contain

Functoriality_W(H, G, ρ) is stated for admissible ρ only, and the last Check of §5.2 shows that the statement is false without the hypothesis, so a reader has to know exactly which elements of `Ĝ(ℂ) ⋊ W_F` count as semisimple. §5.2 (line 2592) says "semisimple in the sense of RG2.5.4" and adds, as a fact about that notion, that "semisimplicity is tested in `Ĝ ⋊ μ̂_G(W_{F_v})`". RG2.5.4, which this pull request adds, says only that `ρ(1, w)` is semisimple "in the sense of Tau Ceti's `TauCeti.Langlands.LGroup.IsSemisimple`" and gives no mathematical definition.

At the pinned Tau Ceti (`f98bd9c`, the rev of `lake-manifest.json`; the pin of `main`, `9843f4f`, is the same in this respect) there is no namespace `TauCeti.Langlands` and no declaration `LGroup.IsSemisimple`, `isSemisimple_inr_iff`, `IsSemisimple.mul_of_commute`, `isSemisimple_of_finite_image_left` or `LGroup.isTopologicalGroup`; the only `isSemisimple_pow_iff` is `LinearMap.GeneralLinearGroup.isSemisimple_pow_iff` in `TauCeti/LinearAlgebra/JordanChevalley/Multiplicative.lean`. So the supplier section exists but does not state what §5.2 uses, and the sentence about where semisimplicity is tested, and the lift-independence it justifies, cannot be checked against anything.

The smallest change: in RG2.5.4, state the definition as mathematics in one sentence (for instance: `(g, w)` is semisimple if its image in the algebraic group `Ĝ_E ⋊ μ̂_G(W)`, a semidirect product with a finite group, is a semisimple element; equivalently in characteristic zero, `(g, w)^n = (N, w^n)` has `N` semisimple for one, hence every, `n ≥ 1` with `w^n` acting trivially), and name the Tau Ceti declarations only if the pin has them. The sentences of §5.2 then stand as written.

## C01 — The needs line of §5.2 glosses GlobalNumberFields Layers 1 and 9 as "idele classes and topology", which are that roadmap's Layers 6 and 8

The proof route for "unramified at almost all places" (line 2605) uses the topology of the ideles of L and of `C_L`. In GlobalNumberFields, Layer 1 is weak approximation and multiplicative congruences and Layer 9 is Hecke and ray class characters; ideles and the idele class group are Layer 6, and their behaviour in a finite extension is Layer 8. Layer 9 is used (the Hecke-character Check); Layer 1 is not visibly used. The smallest change on line 2625: "GlobalNumberFields Layers 6, 8 and 9 (ideles, idele classes in finite extensions, Hecke characters)".

## C02 — The quasi-split counterexample of §5.12 applies `JL_D` to an arbitrary automorphic Π without saying why Π lies in its domain

§5.2 lets Π be any irreducible admissible subquotient of the space of automorphic forms on `D^×(𝔸)`, while §R17.3.1 defines `JL_D` on the discrete spectrum modulo centre (extended by real norm twists). The step is true: `D^×` is anisotropic modulo centre, so its only rational Levi is itself, and AutomorphicFormsOnReductiveGroups §3.2's `automorphic_iff_cuspidalInducedConstituent` makes every automorphic Π a norm twist of a discrete one. One clause saying so in the proof route (line 2871), and "AutomorphicFormsOnReductiveGroups §3.2" on the needs line of §5.12, would close it.

## C03 — The description calls `TauCeti.Langlands.LGroup.IsSemisimple` "the existing Tau Ceti" declaration

The sentence "using the existing Tau Ceti `TauCeti.Langlands.LGroup.IsSemisimple`" does not hold at the pin (R01). After the repair it would read "semisimple as defined in RG2.5.4", with the library name only if the pin has it.

## C04 — Untouched text: the needs line of §1.2 cites "AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems"; the eigensystems are that roadmap's §5.8a and no such anchor exists

Line 205. That README defines the anemic eigensystems in §5.8a, "Universal anemic presentation and eigensystems". The smallest change is to cite §5.8a. This text is `main`'s and is for a separate pull request.

## C05 — Untouched text: the needs lines of §§5.7 and 5.8 cite EnhancedDerivedSheaves "E5" for stable categories and Ind-completion, which are its §E0.4 and Layer E5:presentability

Lines 2754 and 2796. Layer E5 of that roadmap is "Compatibility of the enhancements"; Ind-completion is in Layer E5:presentability and stability in E0. For a separate pull request.

## Previous findings

The previous review on record read another pull request and had no finding. Its two small corrections concern text this pull request does not touch; both still stand and are carried as C04 and C05.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 Check, Hecke characters (`H=1`, `G=GL₁`) | geometric `rec_F(ϖ_v)=Fr_v⁻¹`; χ unramified; χ=‖·‖ | lift `ψ(ϖ_v)=χ(Fr_v⁻¹)⁻¹=χ(Fr_v)`; `ρ_v(c_v(1))=(χ(Fr_v),Fr_v)`; norm: `‖Fr_v‖=q_v`, `ψ=|·|⁻¹`, `ψ(ϖ_v)=q_v` | both sides equal; lift is `|·|_𝔸⁻¹` | none |
| §5.2 Check, unipotent ρ | `ρ(w)=([[1,log‖w‖],[0,1]],w)`, σ∈I_v, w=Fr_v | `‖σ‖=1` so unramified everywhere; image of `(1,Fr_v)` has upper entry `log q_v≠0`: one Jordan block, not semisimple | conclusion fails at every finite v | none |
| §5.2 Check, `diag(z,z)` | χ Hecke character; local and real components | `χ_v/χ_v=1≠|·|^{±1}`: `Ind(χ_v⊗χ_v)` irreducible at every place; parameter `diag(χ_v(ϖ_v),χ_v(ϖ_v))` | lift is the irreducible induced representation, automorphic, not cuspidal | none |
| §5.2 Check, `det` | π unramified of `GL_n` with parameters `t_1…t_n` | `det(c_v(π))=∏t_i=ω_π(ϖ_v)` | equal | none |
| §5.2, "unramified at almost all v" | a on `W_M` a homomorphism; U without small subgroups | `ι_v(I_v)⊂` preimage of `V ⊂ a⁻¹(U)∩W_M`; `a(ι_v(I_v))` a subgroup in U, so `{1}` | route closes | C01 (citation) |
| §5.2, Galois forms | cocycle a on `Γ_F`, `U′=ker(a|_U)` | `a(gng⁻¹)=a(g)·g(a(g⁻¹))=a(1)=1` for `n∈U′`: `U′` normal, a factors through a finite quotient | L exists; inertia of v unramified in L maps to 1 | none |
| §5.2, invariance under equivalence | conjugation by g, σ∈I_v acting trivially | `g·a(σ)·σ(g)⁻¹=g·1·g⁻¹=1` | "unramified at v" is a class property | none |
| §5.2, admissibility / semisimple classes | definition looked for at the pin | no `TauCeti.Langlands` namespace; RG2.5.4 gives the name only | undefined | R01 |
| §5.6, relation to §5.2 | r with `r(Fr_v)=A` | `r∨(Fr_v⁻¹)=Aᵀ`, conjugate to A; geometric `rec(Π_v)` sends geometric Frobenius to `c_v(Π)=A` | `rec(Π_v)≅(r|W_{F_v})∨` at those v | none |
| §5.12, no discrete lift of `diag(z,z)` | `Π=μ∘det`; Π cuspidal | eigenvalues `μ_v(ϖ_v)q_v^{±1/2}`, ratio `q_v^{±1}≠1`, against ratio 1; cuspidal Π ≠ `χ⊞χ` by AL.3.7.2 | no discrete Π | none |
| §5.12, `D^×` ramified at `{p,∞}`, π from Δ | Π not one-dimensional; `Π=χ∘Nrd` | `JL_D(Π)` cuspidal, square-integrable at p, while `π_p` is unramified; `χ∘Nrd` has classes of `χ|·|^{1/2}⊞χ|·|^{−1/2}`, not of cuspidal π | no lift; `π_∞` is discrete series, so p is the obstructing place | C02 (domain of `JL_D`) |
| Arthur, §4 Conjecture, pp. 44–45 | text read at its locator | printed p. 44: G quasisplit, `c_p(π)=ρ(c_p(π′))` outside a finite set; p. 45: case `G′={1}`, `G=GL(n)` (`arthur-2003` lines 309–312, 334–336) | supports §§5.2, 5.6, 5.12 as cited; Arthur states the Galois form over ℚ | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.2 | ReductiveGroupsPartII RG2.5.2 | yes | yes: the L-group, Galois and Weil forms | on `main` |
| §5.2 | ReductiveGroupsPartII RG2.5.4 | yes, added by this pull request | L-homomorphisms, pull-back, inflation: yes; admissibility and semisimple classes: no | R01 |
| §5.2 | ReductiveGroups Layers 6–8 | yes | yes | clause as on `main` |
| §5.2 | GlobalNumberFields Layers 1 and 9 | yes | Layer 9 Hecke characters yes; idele topology is Layers 6 and 8 | C01 |
| §5.2 | GL2AutomorphicRepresentationsAndTransfer §R17.5.0 | yes | yes: `W_F` as inverse limit of `W_{L/F}`, dense map to `Γ_F`, local maps up to conjugacy, `W_F^{ab}≅C_F` with geometric reciprocity | |
| §5.2 | AutomorphicFormsOnReductiveGroups §§3.2, 3.5 | yes | yes: `automorphic_iff_cuspidalInducedConstituent`; `flath`, the fixed admissible maximal compact subgroup | |
| §5.2 | SmoothRepresentationsOfLocalGroups SR.4.2 | yes | yes: *spherical-parameter*, `t_χ ⋊ Fr` for normalized induction, Fr arithmetic | |
| §5.6 | §5.2, §1.2 (own) | yes | yes | |
| §5.12 | GL2AutomorphicRepresentationsAndTransfer §R17.3.1 | yes | yes: discrete spectrum of `GL₂` is cusp classes and `χ∘det`; `JL_D` with square-integrable components on the ramification set | C02 |
| §5.12 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes: almost-everywhere equality determines the cuspidal constituents of an isobaric sum | |

- Source locators checked against the text: 1 (Arthur, pp. 44–45, three uses). The seeded sample of 15 targets lies wholly outside the changed and affected passages; the README flags no locator as unverified.
- Library declarations looked for at the pin: the eight `TauCeti.Langlands.LGroup.*` names of RG2.5.4, none present; `LinearMap.GeneralLinearGroup.isSemisimple_pow_iff` present in `TauCeti/LinearAlgebra/JordanChevalley/Multiplicative.lean`.
- Cross-roadmap citations resolved at this head: 10 (the table above).
- Record against the merge base: no layer or section id removed or retitled; the Checks of §5.2 on `main` are kept (Hecke characters, `det`, Artin) or moved to RG2.5.4 (the projection non-example); the one-sentence "strong refinement" is withdrawn, as the description says, and §5.6 now states its content directly.
- Fingerprints: §§5.2 and 5.6 recorded `strengthened`, read as `strengthened`; both sections do change what must be proved. No `editorial` entry to test.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged, 3 declarations): the `sorry` of `satoTate_elliptic` is the only warning. Dependency check: `depcheck: 169 roadmaps, 1209 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against fe246a671668 (CYCLE, UNRESOLVED and HELD block)`.
- The pull request's text against this head: title and description agree with the change (sections, needs, sources, the withdrawn refinement, the record file), except the sentence of C03. `metadata.toml` has `core = true`. No change outside the two roadmap folders and the record file.
- Downstream use (change only): Functoriality_W(H, G, ρ), 6 clauses: automorphic representation → AutomorphicFormsOnReductiveGroups §3.2; spherical place and `c_v` → §3.5 and SR.4.2; `W_F`, `ι_v` → §R17.5.0; L-homomorphism, pull-back → RG2.5.4; admissible → no provider at the pin (R01); quasi-split → ReductiveGroups Layers 6–8.
- Filed text: none found.

Overlap check: read ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII, AutomorphicGaloisRepresentationsPartII; nothing shared. L-homomorphisms of L-groups are stated once, in ReductiveGroupsPartII RG2.5.4 (the owner LanglandsParametersAndPacketsDictionary's scope names); GlobalShtukasAndFunctionFieldLanglandsPartII §0.1 uses the word for parameters `W_F → ^LG`, a different object. Two other open pull requests change this README; one merges cleanly with this head and the other conflicts only in other folders.

Source independence: changed passages only; 3 passages compared with 1 source (Arthur 2003, the conjecture, its Artin case and the quasi-split hypothesis), none shared; Borel's text could not be read. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: §5.2 states Langlands's functoriality conjecture as in Arthur (2003) and Borel (1979), in the Weil form used throughout endoscopy; the roadmap's headlines are Sato–Tate (Barnet-Lamb–Geraghty–Harris–Taylor, 2011), symmetric powers (Newton–Thorne) and Bianchi Ramanujan (Boxer–Calegari–Gee–Newton–Thorne). Rests on the README and Arthur's text.

Scope: mainstream mathematics — number theory. The change restates Langlands's functoriality conjecture: Arthur, Bull. Amer. Math. Soc. 40 (2003), read; Borel, Proc. Sympos. Pure Math. 33 part 2 (AMS, 1979), venue from its DOI, text not opened. §5.12's counterexamples follow from Jacquet–Langlands and strong multiplicity one. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Borel, *Automorphic L-functions*, §15.1 p. 54 and §17.1 pp. 56–57: the publisher's pages for the DOI and for the chapter refused the request, and no other legal copy was looked for; the two locators and the wording of §5.2 against that text were not checked.
- Whether a Tau Ceti later than the pin has the `TauCeti.Langlands.LGroup` declarations: only the pins were read.
- The statements of RG2.5.4 themselves, beyond what §5.2 uses, belong to the review of the ReductiveGroupsPartII folder.

## Source issues

- none

## For the human reviewers

- none
