# Review of GSp4NonregularModularityLifting (pull request #4856 at 453ffe3)

**Verdict:** accepted

**Summary.** An incremental re-review of 12 changed lines since `8a7eb93`: accepted. The one finding of the previous review is repaired: §6.2 now takes local–global compatibility at the Taylor–Wiles prime from CG20 Proposition 6.8(5) and AutomorphicGaloisRepresentationsPartII §AG2.6.42, which states it for GSp₄ and whose classification premise the text retains; the two small corrections on §10.6 and §11.3 are made as well. No finding, no small correction and no format note. Three earlier points stay deferred to other folders, and the publication status of BCGP25 is still for the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands
- D03 — stands

## Previous findings

- R01 — repaired: §6.2 (line 818) reads "satisfies local–global compatibility at x (CG20, Proposition 6.8(5), p.839; AutomorphicGaloisRepresentationsPartII §AG2.6.42, under its symplectic classification premise)"; the *Needs:* line (828) and the Layer 6 dependencies (872) cite §AG2.6.42.
- C01 — not repaired: deferred (D03)
- C02 — repaired: the *Needs:* line of §11.3 (line 1410) reads "SmoothRepresentationsOfLocalGroups SR.2.2–SR.2.3", and the Layer 11 dependencies (line 1476) now list SR.2.2–SR.2.3 and SR.4.5.
- C03 — repaired: §10.6 (line 1300) reads "the smooth GSp₄(ℚ_q)-module over R, a complete Noetherian local O-algebra with residue field k".
- The question of the previous report is settled: the description names §2.9 of this roadmap twice (as the unit replacing the comparison at the attaching prime for AbelianSurfacesModularity, and in its list of new units by roadmap).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §6.2 route: regular-weight eigenform in the non-Eisenstein block ⇒ `r_f` absolutely irreducible ⇒ compatibility at x ⇒ four distinct reductions ⇒ irreducible principal series | x=11, p=5; control x=7, p=5; control: reducible residual representation | Reduction irreducible ⇒ `r_f` irreducible (a stable sublattice would reduce to a subrepresentation). x=11: a ratio 11^(±1)≡1 mod 5 contradicts distinctness. x=7: ratio ≡2, no contradiction. Reducible residual: 6.8(5) unavailable | true; each step now has a provider (CG20 line 1558; §AG2.6.42) | none |
| §10.6 block comparison with R qualified | R=k; R=O/ϖ² ; R not local (k×k) | Nakayama reduces R to k for local R; residual roots lie in k; for k×k "the" maximal ideal m_w over the Satake ideal is not one ideal | hypothesis now matches BCGP25 Lemma 7.4.12 (complete Noetherian local, residue field k) | none |
| §11.3 at r: Jacquet module of a principal series (cited unit) | regular χ: 8 Weyl conjugates distinct; non-regular control (valuations −1,−1,2,2) | regular: each character once in the semisimplification, eigenspaces of dimension ≤1; non-regular: a character twice, dimension 2 possible | SR.2.2's unit states the filtration by Weyl conjugates and the splitting for regular χ | none |
| Description: "three contracts become citations …; §§2.2, 6.2, 10.6 and 11.3 state four …; 12 stay declared"; "51 README files and fourteen Lean files" | counts at the head against the merge base | 12 "must provide" paragraphs; 51 `README.md` and 14 `.lean` among 65 files | true | none |

The rows for the untouched statements stand as in the previous review, of `8a7eb93`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.2 | AutomorphicGaloisRepresentationsPartII §AG2.6.42 | yes, "`GSp₄` construction and normalization" (identical on main; this pull request does not change that folder) | yes: target `gsp4Construction` proves CG Proposition 6.8(1)–(2),(5) for weight a≥b≥3, retaining absolute irreducibility in the all-prime clause; the Iwahori comparisons need no extreme-regularity premise | the premise (EndoscopicTransferAndUnitaryTraceComparison §§11.0g–11.0h) is named in the route |
| §6.2 | SmoothRepresentationsOfLocalGroups SR.2.3 | yes | yes (Iwahori invariants and the Jacquet module) | unchanged |
| §11.3 | SmoothRepresentationsOfLocalGroups SR.2.2–SR.2.3 | yes; SR.2.2 holds the unit "Jacquet modules of principal series" | yes: semisimplified Jacquet module is the sum of the Weyl conjugates, split for regular χ | repairs the earlier C02 |
| §11.3 | SmoothRepresentationsOfLocalGroups SR.4.5 (the paramodular newvector contract) | section exists | covered by D03 | unchanged citation |
| §6.2 | SmoothRepresentationsOfLocalGroups SR.4.1–SR.4.5 | yes, five headings from "The Satake transform and isomorphism" to "GSp_4, derived Satake and comparisons" | yes: the spherical Hecke algebra, its Satake parameters and the GSp₄ spin polynomial, which the computation of v_Q modulo m∅ uses | unchanged citation |
| §6.2 | AutomorphicBundles Layer 12 | yes, "Hecke action and Fourier expansions" | yes: §12.11 constructs the geometric Hecke operator of a correspondence as trace∘θ_g∘pullback on classical sections, the shape of tr∘prQ∘i | unchanged citation |
| §6.2 | AutomorphicBundlesPartII Layer 4 | yes, "Hecke lifts, normalization and comparison" | yes: §4.1 fixes the arithmetic normalization of the Siegel Hecke operators (CG20 Remarks 5.10 and 5.12), §4.3 the generators and the spin polynomial | unchanged citation |
| §10.6 | SmoothRepresentationsOfLocalGroups SR.4.1–SR.4.5 | yes | yes: the Satake isomorphism and the GSp₄ parameters that define the residual Satake ideal and the roots α_q,i | unchanged citation |
| §10.6 | PadicFamiliesPartII Layers 7, 8 and 9 | yes: "Completed cohomology and Eichler–Shimura", "The singular Sen operator and classicality", "Four integral projective Hida modules" | yes for the use: §9.1 defines the four modules 𝓜_w from which M_w and M_N,w are built; this pull request changes no statement of these layers | unchanged citation |
| §10.6 | OverconvergentAutomorphicForms §§8.6–8.7 | yes, "General toroidal and datum-specific analytic coefficients" and "Bruhat-domain families in all cohomological degrees" | yes: the Bruhat-stratum families indexed by w that underlie the chamber modules | unchanged citation |
| §10.6 | DeformationAndDerivedPatchingAlgebra §5.9 | yes, "Sylow projectivity and norm comparisons" | yes: for a finite projective A[G]-module invariants commute with arbitrary coefficient change and the norm from coinvariants to invariants is an isomorphism, with no division by the group order; A any commutative ring, so the R of the changed sentence is covered | the changed sentence adds only the hypothesis on R |
| §11.3 | PadicFamiliesPartII Layers 7, 8 and 9 | yes | yes: the four modules of §9.1 and the classicality of Layer 8 used for arithmetic control at a regular classical weight | unchanged citation |
| §11.3 | OverconvergentAutomorphicForms §§8.6–8.7 | yes | yes, as for §10.6 | unchanged citation |
| §11.3 | ModularityAndLanglandsExtensions §§3.2, 3.9, 3.26 | yes: co-tempered packets; discrete representations of GSp₄ by type; Arthur's classification for GSp₄ | yes: §3.26 gives multiplicity one for general-type parameters (S_ψ=1) over totally real F, under the classification premise of EndoscopicTransferAndUnitaryTraceComparison §§11.0g–11.0h | this pull request's edits to that folder change no statement of the three sections |
| §11.3 | LocalGaloisDeformationRings §§6.29 and 6.31, §§1.22 and 2.24 | yes: the GSp₄ ordinary flag scheme and its regularity at characteristic-zero points; smooth points and purity; fixed-type rings and constancy of types | yes: §2.24 states that the type, hence the conductor, is constant between pure points on one generic component lying on no other; §6.31 the regular point on a unique component | unchanged citation |
| Layer 6 and Layer 11 dependencies | the same sections as the two *Needs:* lines | yes | yes | lists now agree with their subsections |

- Source locators checked against the text this round: 1 (CG20 Proposition 6.8(5), CG20 line 1558: compatibility at all primes under absolute irreducibility, on the second page of the proposition, pp.838–839 of the journal numbering). Of the seeded sample only §11.3 falls in a changed passage, and there only its *Needs:* line changed; its statement and locators are untouched.
- Library declarations opened: none; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved this round: the sixteen rows above (every item of the *Needs:* lines of §§6.2, 10.6 and 11.3 that cites another roadmap), in the supplier READMEs at this head. The tool lead that "IntegralHeckeAndGaloisDeterminants Layers 3" is missing is a misreading of "Layers 3a–3b" (line 355), as before.
- Record: no heading, layer or Lean declaration added, removed or retitled by the 12 lines; against `main` the folder still adds one heading (§2.9) and removes none.
- Automatic checks: the worker's run passed every check at this head (12 contracts inherited from `main`, D03). `lake env lean` on `Suggested.lean`: no output, exit 0. Dependency check: `depcheck: 43 roadmaps, 168 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Overlap check: read AutomorphicGaloisRepresentationsPartII (AG2.6.42), SmoothRepresentationsOfLocalGroups (SR.2.2); the scopes of OrdinaryAutomorphicFormsAndModularityLiftingPartII, PadicFamiliesPartII, AbelianSurfacesModularity and GL2ModularityLiftingPartII as read by the earlier reviews; nothing shared. No id this README cites is dropped by an open pull request; the ids two pull requests both add are in other folders and this README cites none of them; the other open pull request that changes this folder merges cleanly with this one.
- Source independence: changed passages only; 2 passages compared with 2 sources (CG20, BCGP25), none shared beyond a list of hypotheses; largest share CG20, as in the earlier reviews; contents not compared again, since no layer is added, removed or reordered.
- Research link: §2.9 is the local–global compatibility at p for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remarks 1.8.15 and 1.8.20) use for modularity of abelian surfaces; the headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). Rests on the README Summary and BCGP25 §1.8.
- Scope: mainstream mathematics — Calegari–Geraghty, Duke Mathematical Journal (2020; journal and DOI read on the paper's first page); Pilloni (2012) and BCGP (2021), read as author and arXiv versions, journals not verified; BCGP25 an arXiv preprint beside them. No cited author is the pull request's author.

## Not verifiable

- The journals of P12 and BCGP21: the copies read are an author's 2009 version and arXiv v3, which name no journal; the README's References give only the years.

## Source issues

- none

## For the human reviewers

- **Scope/licence.** §2.9 rests on BCGP25, as do the Layer 10–11 headlines; the README's References cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
