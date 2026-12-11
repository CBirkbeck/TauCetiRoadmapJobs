# Review of CompletedCohomologyAndLocalGlobalCompatibilityPartII (pull request #5277 at 069e2a6)

**Verdict:** accepted

**Summary.** An incremental re-review of the 70 lines changed since `329dc8e`, and of the pull request's title and description against this head. The change replaces four declared supplier gaps by citations: the formal properties of capture and the decomposition of projective compact modules are now CompletedCohomologyAndLocalGlobalCompatibility §5.13, which this pull request adds and which states what §§3.1, 3.3 and 3.5 use; the principal-series and minimal-stratum test families are stated here as a new §3.6, which was read against Emerton–Paškūnas §§3.3–3.4 at every locator and agrees with them, its three Checks recomputed. There is no finding, so the folder is accepted; one small correction and one format note remain, none blocking, there is one question for the author, two source issues are recorded, and nothing is left for a human to decide. The title and description agree with this folder at this head.

## C01 — Eight supplier gaps inherited from `main` remain declared

An implementer of Layers 2 and 4–6 still depends on statements that no section of the repository makes. The README on `main` declares them and the change leaves them as they were: gap:fixed-centre-specialisation and gap:crystalline-closure-components on CompletedCohomologyAndLocalGlobalCompatibility (§§5.1, 5.2a); gap:crystalline-inertial-types on SmoothRepresentationsOfLocalGroups (§SR.5.2); gap:completed-tensor-reduced-equidimensional and gap:geometric-component-splitting on DeformationAndDerivedPatchingAlgebra (§4.6); gap:framed-ring-components on LocalGaloisDeformationRings (§1.1); gap:pd-crystalline-lift on ModularityAndLanglandsExtensions (§2.1); gap:berthelot-points-components on AdicSpacesPartIII (§R2.9).

The repair is the one this change applies to the other five: state each contract as a new section at the end of the named supplier's layer and replace the token and the "must provide" paragraph by a citation of that section; a contract special to this roadmap is stated here instead, as §3.6 now is.

## N01 — Six locators in untouched text still give only a line number of a text extraction

The changed paragraphs no longer carry line numbers. In untouched text, "Amice's theorem, DPS line 1900" (§3.4, line 210) is the proof of DPS Lemma 7.3, p. 41; "DPS line 1961" (line 212) the proof of DPS Corollary 7.7, p. 42; "IYE line 224" (line 540 and the IYE reference entry) IYE §2.1, first sentence; "IYE Proposition 5.9, line 1020" (line 540) needs only the proposition; "IYE line 1033" (line 542) is the proof of IYE Proposition 5.10; "BIPD lines 436–437" (line 542) the proof of BIPD Theorem 4.2. The forty or so other "lines N–M" locators stand beside a theorem number or printed page and can be dropped.

## Questions for the author

- In §3.6(b) the tame clause, for a fixed θ, says `ψ|U_E^{m+1}=θ|U_E^{m+1}`. Under which reciprocity map is `W_E^ab` identified with `E^×` there: the geometric one of the Conventions? With the arithmetic one the same π would give θ⁻¹ on `U_E^{m+1}`. Emerton–Paškūnas, Proposition 3.19, do not say which they use (EP lines 828–831), and Bushnell–Henniart's paper, which their proof cites for this clause, is not among the texts available here, so this could not be checked. The point sets of §§6.4–6.5 do not depend on the answer, since −α is minimal with α and θ⁻¹ lies in C(m,−α).

## Previous findings

The review of `329dc8e` had no finding (no R-numbered point); its three small corrections are accounted for here.

- C01 (twelve inherited gaps) — partly repaired: four are closed ("the remaining formal properties of capture from its §5.13"; "Use the EP families of §3.6"); eight remain, written again as C01.
- C02 (line numbers in the two rewritten paragraphs) — repaired: §3.3 now reads "(EP Lemma 2.21, p. 349)", "(EP Lemma 2.22)", and the §0.18 contract "Ardakov–Brown §4.3, Theorem, p. 10, for ℤ_p and 𝔽_p coefficients".
- C03 (six line-only locators in untouched text) — not repaired: "Amice's theorem, DPS line 1900" and the five others stand; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.6(a): Vχ, extension of χ to `T^{n₀}J_{n+1}` | diagonal of `J_{n+1}` against conductors | j-th diagonal entry in `1+𝔭^{n+2−j}`; χ_j trivial on `U^{n−j+2}`: equal, extension well defined; EP's J_n has column j in `𝔭^{n+1−j}` (EP lines 678–691) | Matches EP §3.3 | none |
| §3.6(a) Check, d=1 | I_{n₀}, J_{n+1}, count of χ | `U_F^{n₀}`, `U_F^{n+1}`, Vχ=χ; `q^{n+1−n₀}−q^{n−n₀}=q^{n−n₀}(q−1)` | Check true | none |
| §3.6(a): invariants and occurrence | d=2, χ_1 of conductor n | `K_{n+1}⊂J_{n+1}`, normal: trivial action; diag(1+𝔭^n,1) in K_n acts by χ_1≠1; Hom≠0 iff π≅Ind_B^Gψ, ψ restricting to χ (EP lines 698–700, 732–733) | Matches EP Prop. 3.7, Lemmas 3.9, 3.10 | none |
| §3.6(b): H^j, J^j, C(m,α), η(θ), V(α,θ) | definitions against EP lines 788–815 | `U_E^jU^{[n/2]+1}`, `U_E^jU^{[(n+1)/2]}`; θ restricting to ψ_α; (dim η)²=[J:H] is EP (21) | Match | none |
| §3.6(b) Check, d=1 | E=F, n>2m | [n/2]≥m and [(n+1)/2]≥m+1, so H=J=`U_F^{m+1}`; characters trivial on U^{n+1}, not on U^n: `q^{n−m}−q^{n−m−1}=q^{n−m−1}(q−1)=((q−1)/q^{m+1})q^n`; each is a θ for some α of valuation −n | Check true | none |
| §3.6(b) Check, odd n | n=2r+1 | [(n+1)/2]=r+1=[n/2]+1, so J=H, η=θ | Check true | none |
| §3.6(b): count at depth n | F=ℚ_5, E=ℚ_5(√5), n even; n odd | even n: no minimal α (e=2 not prime to n), I(n) empty, count 0; odd n: lower bound of EP's proof from one α, about q_E^n | Restricted count correct; EP Prop. 3.25 as printed is not | Source issues |
| §3.6(b): dimension and |C(m,α)| | EP Lemmas 3.21, 3.24 | [U^{m+1}(𝔄):J^{m+1}]·dim η (EP line 852); [U_E^{m+1}:U_E^{[n/2]+1}] (EP line 884) | Match | none |
| §3.1: capture formalism now from parent §5.13 | H=1, M=O×O/ϖ; W=0; H=ℤ/2, p odd and p=2 | product not captured as O/ϖ is not; W=0 gives common kernel O[[H]]≠0; O[ℤ/2]=Oe₊×Oe₋ for p odd, local for p=2 | §5.13 (1)–(6) cover what §§3.1, 3.3 use | none |
| §3.5: fixed-centre decomposition now from parent §5.13(3) | Z′=Z∩K, ζ=x_Z⁻¹ | Z∩K closed central in K; §5.13(3) is stated for every closed central Z′ and continuous ζ, with the quotient `O[[H]]⊗̂_{O[[Z′]],ζ}O` | Covers the use | none |
| §3.3: admissible depths (EP Lemma 3.16) | j≡1 mod e(q_E−1) | such j is prime to e(q_E−1), the source's hypothesis (EP lines 774–775) | Match | none |
| §§5.3, 5.4, 6.4, 6.5 (cite §3.6) | changed sentences | each uses only the occurrence clauses of §3.6(a) or (b) and the tame clause; statements unchanged | Unaffected | none |

The rows for untouched statements stand as in the previous review, of `329dc8e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.1 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes, added by this pull request | yes: products, density form, projectives, tensor stability with W≠0, coefficient extension | rests on EP Lemmas 2.3–2.9, 2.14–2.17 and Gabriel |
| §3.1 | CompletedCohomologyAndLocalGlobalCompatibility §§5.3, 5.9 | yes, on `main` | yes: capture by the common kernel, algebraic capture | unchanged items |
| §3.1 | CompletedCohomologyPartII §§F.1, 3.2 | yes, on `main` | yes | unchanged items |
| §3.3 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes | yes: (4), (5), (6) | |
| §3.3 | SmoothRepresentationsOfLocalGroups §SR.2.1, §§SR.3.1–SR.3.2, SR.5.2 | yes, on `main` | yes: induction, Bernstein theory, simple strata | the EP families themselves are now §3.6 |
| §3.3 | PadicMeasuresIwasawaAlgebras Layer 1 | yes, on `main` | yes | unchanged item |
| §3.3 | CompletedCohomologyPartII §§F.1, 5.8 | yes, on `main` | yes | unchanged items |
| §3.3 | NoncommutativeAndEquivariantIwasawa §§F.1, 0.11, 0.18 | yes (§0.18 added by this pull request) | yes | as in the previous review |
| §3.5 | CompletedCohomologyAndLocalGlobalCompatibility §5.13 | yes | yes: (3) with a fixed central character | |
| §3.5 | ReductiveGroups Layers 6, 10B; CompletedCohomologyPartII §3.2 | yes, on `main` | yes | unchanged items |
| §3.6 | SmoothRepresentationsOfLocalGroups §§SR.2.1, SR.3.1–SR.3.2, SR.5.2 | yes, on `main` | yes: smooth and compact induction, cuspidal support, simple strata and characters | its scope says it has no other Bushnell–Kutzko types |
| §3.6 | EndoscopicTransferAndUnitaryTraceComparison §§10.21, 10.30 | yes, on `main` | yes: supercuspidal parameters, identification with the classical geometric correspondence | the tame character-induction clause rests on EP Prop. 3.19 |
| §§5.3, 5.4, 6.4, 6.5 | SmoothRepresentationsOfLocalGroups, EndoscopicTransferAndUnitaryTraceComparison, CompletedCohomologyAndLocalGlobalCompatibility §5.10 | yes, on `main` | yes | unchanged items; the gap tokens became §3.6 |

- Source locators read in the cached text this round: 22, all in EP (Definition 2.1, Lemmas 2.2–2.9, Proposition 3.1, Corollary 3.2, Lemmas 3.6, 3.9, 3.10, Propositions 3.7, 3.11, Definitions 3.12, 3.17, Example 3.15, Lemmas 3.16, 3.18, 3.20–3.24, Propositions 3.19, 3.25, 3.26; printed pages 342–344, 351–358). All match the README; two slips in the source are recorded below.
- Cross-roadmap citations resolved: 13 rows above, each heading opened at this head; SmoothRepresentationsOfLocalGroups and EndoscopicTransferAndUnitaryTraceComparison are unchanged by this pull request.
- Record: one heading added (§3.6, the next free id at the end of Layer 3), none removed or retitled; no Lean declaration added or removed; 8 "must provide" contracts remain, all inherited.
- Ownership: the objects of §3.6 (the representations Vχ and V(α,θ), elements minimal over F) occur in no other roadmap on `main` or at an open head.
- Automatic checks: all passed. Dependency check output: `depcheck: 28 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line. §3.3 needs the later §3.6, which needs only suppliers: no cycle.
- Elaboration of `TauCetiRoadmap/CompletedCohomologyAndLocalGlobalCompatibilityPartII/Suggested.lean` (unchanged, no declaration): exit 0, no messages; nothing for the `#check` comparison or the one-tactic probe to apply to.
- Pull request text against this folder: "closes four more that CompletedCohomologyAndLocalGlobalCompatibilityPartII declares" (four tokens gone since `329dc8e`), "§5.13 … (two gaps)", "now that roadmap's §3.6", "keeps eight other declarations" (eight counted) and the note on §5.13 and §3.6 agree with the head; the added heading is stated; no section, declaration or supplier is removed.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII, PotentialAutomorphyInfrastructurePartII, and the scope of SmoothRepresentationsOfLocalGroups; the formal properties of capture are owned by CompletedCohomologyAndLocalGlobalCompatibility §5.13 and cited here; the two smooth test families are owned here (§3.6), SmoothRepresentationsOfLocalGroups stating no types beyond the Iwahori case and its maximal distinguished cuspidal types; nothing else shared by the change. No other open pull request changes this folder.

Source independence: changed passages only; 5 passages (§3.6(a), §3.6(b), its closing paragraph, the "From §5.13" contract, the §3.1 opening) compared with 1 source (EP lines 261–345, 657–916), none shared beyond forced formulas and standard names (longest run 5 words); largest share EP, roughly 55 of 140 locators; one section added inside Layer 3 and no layer added, removed or reordered, so contents not compared again.

Research link: Layers 4–6 state the local faithfulness and density theorems of Böckle–Iyengar–Paškūnas (2023) and Emerton–Paškūnas (2020), and the all-prime crystalline density of Böckle–Iyengar–Paškūnas (2022); the new §3.6 is the pair of capture families of Emerton–Paškūnas §§3.3–3.4. Rests on the README summary and EP §§2–3 read this round.

## Not verifiable

- The tame clause of EP Proposition 3.19 rests on Bushnell–Henniart's paper on the essentially tame correspondence, which is not among the cached texts; the clause was read in EP only (see the question above).
- Gabriel's *Des catégories abéliennes*, cited by the parent's §5.13 for the fixed-character decomposition, is not among this roadmap's cached texts; that section has its own review.

## Source issues

- **Error** in EP at Proposition 3.25, p. 358: the source says the number of classes at depth n grows like q_E^n for every n>2m; it should be that estimate only at depths n for which E has a minimal element of valuation −n, none existing when n and e(E/F) share a factor; affects the proof.
- **Misprint** in EP at equation (18), proof of Lemma 3.10, p. 354: the source gives the exponent (N−i)(n−n₀−i) for the index of the lower unipotent parts; it should be (N−i)(n+2−i−n₀), from the columns of J_{n+1} and equation (19); affects nothing.

## For the human reviewers

- none
