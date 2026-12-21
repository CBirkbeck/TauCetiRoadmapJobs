# Review of GanGrossPrasadUnitaryGroups (pull request #7284 at 763f0c6)
**Verdict:** accepted

**Summary.** Accepted, with no findings, small corrections or format notes. The README and Lean file are unchanged since the accepted review; the 40 changed lines update generated progress and status files and are already on main. The reported Bessel constructions and base change agree with the library revision those reports name. The earlier source questions and limitation of the Lean acceptance file remain recorded below.

## Questions for the author

- The earlier questions remain unchanged: the additive-character conjugation in §3.8's third comparison (xue-real Proposition 3.6, p. 1019), and the residue-characteristic hypotheses behind bp-arch Proposition 4.8.1(i) in §3.11a. Neither passage changed.

## Previous findings

The review of `c72263e` had no findings, small corrections or format notes to repair. Its recorded repair of the earlier N01 remains present: §3.1 gives the section signs on the three formerly bare supplier references.

## Verified sound

The specification changes no statement. These computations check the statements described by the updated generated text, including the sampled §1.2. The progress revision is Tau Ceti `9c8134d`; it is distinct from the pinned `f98bd9c3` used for elaboration.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2 flag and N | Split rank three; upper unitriangular matrix; diagonal conjugation by (2,3,5) | Flag dimensions 0,1 remain 0,1; simple entries (2,3) become (4/3,9/5); diagonal entries remain (1,1,1) | Flag preserved; conjugate remains in N | Progress only |
| §1.2 embedding | `(n,g)` and `(n′,g′)` with equal images | Second coordinates give g=g′; first coordinates give ng=n′g, hence n=n′ | Injective; inverse on image recovers (ug⁻¹,g) | Progress only |
| §1.2 additive coordinate | Split GL₃; upper entries (x,y,z)=(2,3,5), (7,11,13) | Product entries (9,14,40); b(product)=(9,−14)=(2,−3)+(7,−11) | Cross term 22 disappears from b | Progress only |
| §1.2 character and uniqueness | Split real factors, ψ(t)=exp(2πit); x=1/4,y=1/2; also r=0 | ν=exp(−πi/2)=−i=i·(−1); restrictions force this value; r=0 gives N=1, b=0, ν=1 | Both restrictions determine ν; codimension-one image is diagonal | Progress only |
| §1.1 base change and transport | W=0, V=H⊥⟨1⟩ over ℚ; extend to ℚ[t]/(t²); identity transport | Gram determinant −1 maps to −1; rank 3 remains 3; both transported frames equal (1⊗x,1⊗y,1⊗e) | Nonreduced target algebra allowed; complement and frame retained | Progress only |
| §1.3 rescaling | Real hyperbolic plane plus positive line; c=−1 | Scaled pairings: h′(x,−y)=1, h′(e,e)=−1; signature (2,1) becomes (1,2) | Relevance retained, line sign exchanged | Reworded status |
| §1.1 slot exchange | Complex line k(x,y)=conj(x)y | k(i,1)=−i; h(i,1)=k(1,i)=i; swapping twice returns −i at (i,1) | Library and roadmap conventions agree after exchange | Reworded status |
| §1.1 split comparison | A=ℚ, v=(1,0), w=(0,1), g=2 | k(v,w)=(0,1); h(v,w)=(1,0); inverse-dual action gives h((2,0),(0,1/2))=(1,0) | Matches the stated remaining comparison | Progress only |
| §2.1 scalar model dimension | Circle weights (1,−1), (1,1), target weight 0 | Product weights 0,2; intertwiner ranks 1,0 respectively | Matches the pinned domain theorem | Shortened status |

The rows for untouched statements stand as in the previous review, of `c72263e`.

No README section or Needs clause changed. The explicit supplier section in the updated status was also resolved:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| STATUS, coverage of §1.1 | MetaplecticAutomorphicForms §3.2a | yes | yes: perfect split Hermitian forms, A⊕A∨, and (g,(g⁻¹)∨) | The status correctly leaves the comparison open. |

- Source sample: ggp §12, printed pp. 44–46, checked for §1.2's coordinate, character and subgroup description; other seeded sections have no incremental specification changes.
- Pinned library: opened `flipEquiv`, `TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/LinearFirst.lean:81`; `splitIsometryGroupEquiv`, `Split/Coordinates.lean:228` in the same directory; `Representation.finrank_intertwiningMap_ofLinearCharacter_tprod`, `TauCeti/RepresentationTheory/LinearCharacter/Intertwining.lean:199`.
- Progress claims: read `Bessel.lean:128,183,308,458,492,550,562`, `RelevantPair/BaseChange.lean:103,157,183`, and `RelevantPair/Rescaling.lean:173,221`, all under `TauCeti/LinearAlgebra/SesquilinearForm/SignedHermitianSpace/` at `9c8134d`; these are progress evidence, not imports available at the pin.
- Automatic checks: all worker checks passed, including targeted build and supplier-gap check; reruns returned `depcheck: 66 roadmaps, 244 edges, 0 problem(s)` and `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` exited 0 without diagnostics; 0 declarations to probe or inspect with `#check`. Both reviewed files are regular files; `core = true` remains present.
- Record and scope: 0 incremental README/signature changes; 51 units classified editorial in the fingerprint report, with no unclassified unit or record error. All PR-owned paths lie in the declared folders or its fingerprint record; the generated updates equal main.
- PR title and description still describe the section-level citation revision; no layer, target, declaration or supplier was added or removed by this incremental update. No overlap or dropped-id issue was reported.
- Filed text: none found.

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheoryPartII and TwistedAutomorphicDescents; doubling belongs to the first, general spectral isolation to the second, and twisted descent to the third. The third imports unitary Bessel data from GanGrossPrasadUnitaryGroups; this update creates no second owner.

Source independence: changed passages only; five updated passages compared with ggp §12 and the Bessel and base-change library modules, with no copied literary passage identified. Largest locator share remains the previous review's estimate, ggp about 54 of 236; not recounted. Arrangement not compared again: no layer added, removed or reordered.

Research link: the roadmap plans the unitary Gan–Gross–Prasad programme: the local conjecture (Gan–Gross–Prasad 2009; Aizenbud–Gourevitch–Rallis–Schiffmann 2007; Beuzart-Plessis 2012, 2015; Xue 2023) and the global period formula (Harris 2012; Beuzart-Plessis–Liu–Zhang–Zhu 2019; Beuzart-Plessis–Chaudouard–Zydor 2020). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — automorphic representation theory. Venues read from the manifest's records: Aizenbud–Gourevitch–Rallis–Schiffmann, Annals of Mathematics 172 (2010); Sun–Zhu, Annals 175 (2012); Beuzart-Plessis, Compositio 151 (2015); Xue, Duke Mathematical Journal (2023, DOI); Jiang–Sun–Zhu, GAFA 20 (2010). No cited author is the pull request's author; the diff adds no target.

## Not verifiable

- Carried forward: xue-real Proposition 3.6's additive-character conjugation is obscured by lost overbars in the extraction; the passage is unchanged.
- Carried forward: the underlying Rodier and Mœglin–Waldspurger papers were not verified in the previous review; xue-bessel remains waived. No new source request arises from this update.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/Suggested.lean` states no declaration, so the build tests no mathematics of this roadmap (unchanged by this pull request).
