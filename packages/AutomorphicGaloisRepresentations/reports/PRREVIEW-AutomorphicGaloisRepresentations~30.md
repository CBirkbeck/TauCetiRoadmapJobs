# Review of AutomorphicGaloisRepresentations (pull request #7284 at 79dc593)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 9 changed lines since `7bd4391`. The three changed `*Needs:*` lines (§0.7, §3.14, §4.2) and the renamed supplier-contract entry were checked against the suppliers at this head, and the §0.7 → §3.10 edge was traced for cycles (there is none). One finding: narrowing §3.14's citation from the whole layer AL.3 to §§AL.3.6.1 and AL.3.7.1 drops the section that supplies `L(θ,1)≠0`, which the irreducibility argument uses. One small correction (untouched text) and one format note, neither blocking; nothing is left for a human to decide.

## R01 (P2) — §3.14's narrowed citation no longer covers the nonvanishing of `L(θ,1)` that its pole argument uses

The pole argument of §3.14 needs, when `a₁=a₂` and `θ=θ₁/θ₂` is nontrivial of finite order, that `L(θ,1)` is finite and nonzero (the Check of §3.14 says so: "A finite-order nontrivial `θ` has `L(θ,1)≠0`"), so that `ζ_F^S`'s pole is not cancelled. An implementer scheduled from the new `*Needs:*` line (README line 1910) is given AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.7.1 and finds that input in neither.

§AL.3.6.1 (continuation and the pole criterion) gives, for `n=m=1`, that the completed function of a nontrivial `θ` has no pole at 1, and for `n=2`, `m=1` that the twist is entire; it says nothing about zeros at `s=1`, and its own Check on the quadratic character of conductor 4 only records "no singularity at `s=1`". §AL.3.7.1 is strong multiplicity one for `GL_n`, which states no `L`-value and which the route of §3.14 does not invoke (uniqueness there is from Frobenius polynomials). The statement used is §AL.3.6.3, Rankin–Selberg nonvanishing on the boundary: for unitary cuspidal `π₁,π₂` the partial `L^S(s,π₁×π₂)` has no zeros on `Re(s)≥1`, which at `n=m=1`, `π₁=θ`, `π₂=1` is exactly `L^S(θ,1)≠0`. The old citation of the layer AL.3 contained it. The same pair of ids now heads the supplier-contract entry (line 3786), whose text still promises "nonvanishing of the finite-order Hecke-character `L`-value".

Smallest change: cite `AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.6.3` on line 1910 and head the contract entry with the same ids. Keep §AL.3.7.1 beside them only if some step of §3.14 is meant to use strong multiplicity one, and then say which.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes for entireness of the `GL₂×GL₁` twist and the pole of `θ=1`; no for `L(θ,1)≠0` | changed by this pull request; see R01 |
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.1 | yes | no: strong multiplicity one, not an `L`-value statement | changed; §AL.3.6.3 states what is used |
| §3.14 | ArithmeticGaloisRepresentations §§1.1–1.10, Layer 5 | yes | yes | unchanged item |
| §3.14 | GL2AutomorphicRepresentationsAndTransfer R17.4 | yes | yes | unchanged item |
| §3.14 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes (on main) | yes | unchanged item |
| §0.7 | ShimuraVarieties Layers 1–4, §§8.18–8.23 | yes | yes | unchanged item |
| §0.7 | PELModuli M0–M4 | yes | yes | unchanged item |
| §0.7 | HilbertModularVarietiesAndShimuraCurves §R18.1.7 | yes | yes | unchanged item |
| §0.7 | EtaleCohomologyFoundations §§F.4.0–F.4.6, F.5–F.8 | yes | yes | unchanged item |
| §0.7 | LefschetzPencilsAndVanishingCycles LPV.0–LPV.2 | yes | yes | unchanged item |
| §0.7 | DeligneWeightsAndPurity §§4.3, 7.15 | yes (both headings at this head) | yes | unchanged item; supplier folder changed elsewhere in this pull request, ids intact |
| §0.7 | ArithmeticGaloisRepresentations §2.6 | yes | yes (monodromy filtration and purity) | unchanged item |
| §4.2 | DeligneWeightsAndPurity §§4.3, 7.15 | yes | yes | unchanged item |
| §4.2 | HilbertModularVarietiesAndShimuraCurves R18.4 | yes | yes | unchanged item |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer R17.4, R16.2, R17.5 | yes | yes | unchanged items |
| §4.2 | ArithmeticGaloisRepresentations §§2.1–2.6 | yes | yes | unchanged item |

## C01 — Untouched text: "How to read the build" says every internal prerequisite points backward, while §0.7 needs §3.10

`README.md`, "How to read the build" (line 90): "The internal prerequisites of each subsection point backward in this build." §0.7's `*Needs:*` line lists §3.10 (for the tensor identification), a Layer 0 section resting on a Layer 3 one; the Layer 0 Dependencies paragraph already explains this. The edge was there before this pull request and creates no cycle (§3.10 rests on §§3.1–3.7 and 3.3a, none of which uses §0.7 or §4.2). A clause naming the exception ("except §0.7's tensor identification, which uses §3.10") would make the sentence true. For a separate pull request.

## N01 — In §0.7's `*Needs:*` line the roadmap's own §3.10 follows directly after another roadmap's section

"ArithmeticGaloisRepresentations §2.6; §3.10 for the tensor identification" (line 1174) can be read as ArithmeticGaloisRepresentations §3.10. Writing it as the other own-section citations are written (the linked heading "3.10 The unrestricted Hilbert constructor"), or placing it before the supplier items, would remove the doubt.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.14 pole argument, `a₁=a₂`, `θ≠1` | `F=ℚ`, `θ=χ₄` | `L(χ₄,1)=π/4≈0.785`, finite nonzero; right side `L·ζ^S` has pole order 1; left side entire | argument sound; needs zero-freeness at `s=1` | cite §AL.3.6.3 (R01) |
| §3.14, `a₁=a₂`, `θ=1` | `F=ℚ` | right side `ζ^S(s)²`, pole order 2; §AL.3.6.1 at `n=m=1` gives the simple pole | covered by §AL.3.6.1 | none |
| §3.14, `a₁>a₂` | `a₁−a₂=1`, `θ=1` | `L(θ,2)=ζ(2)=π²/6≠0`, absolutely convergent product | covered (also by §AL.3.6.3, `Re(s)≥1`) | none |
| §3.14 negative control on exponent order | `ψ=|·|⁻³` at 1 | `ζ(−2)=0` | Check true; ordering `a₁≥a₂` is needed | none |
| §3.14 left side entire | `n=2`, `m=1` in §AL.3.6.1 | completed `Λ` entire; finite `L=Λ/Γ`-factors, `1/Γ` entire; removed Euler factors are polynomials | covered by §AL.3.6.1 | none |
| §0.7 → §3.10 → … (cycle) | needs of §§3.10, 3.7, 3.3–3.6, 3.3a, 3.1, 4.2 read | none lists §0.7 or §4.2 except §4.2 → {§0.7, §3.10} | acyclic | none |
| §4.2 needs §0.7 | old link text vs new plain `§0.7` | same section, heading at line 1132 | unchanged edge | none |

- Source locators checked against the text: 3 for §3.14 (Carayol §§3.1–3.2 on printed p. 421 and §3.3 on p. 422, `Carayol` lines 523–542; Carayol §5.5 on printed p. 428, `Carayol` line 784; Saito p. 9 of the arXiv version, irreducibility and Chebotarev uniqueness, `Saito2009` line 417).
- Library declarations opened: none (the change touches no Lean and no library citation).
- Cross-roadmap citations resolved: 16 rows above, every cited heading found at this head; §§AL.3.6.1, AL.3.6.3, AL.3.7.1 also present on main.
- Dependency check: `depcheck: 52 roadmaps, 200 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7`.
- Elaboration: `Suggested.lean` is unchanged since the merge base; the worker's targeted build of its module passed at this head and was not rerun.
- Record: no layer, section or item removed or renumbered; 0 headings and 0 Lean declarations changed.
- Pull request text: the bullet on this roadmap (§4.2 needs §0.7, §0.7 needs §3.10, the negative reference to §4.2 removed) agrees with the head.
- Downstream use: not repeated (a review of a change that alters no statement).

Overlap check: the change adds no section, target or object, so nothing new can be shared; the closest roadmaps listed (PadicFamilies, ClassicalSerreModularity, PotentialModularityAndCompatibleSystems, SerreWeightAndLevelOptimisation, AlgebraicModularFormsAndSerreWeights) were not re-read for scope. Other open pull requests that touch files of this pull request conflict only in other folders, not in this one.

Source independence: changed passages only; 4 changed passages (three `*Needs:*` lines and one contract heading) compared with 2 sources (`Carayol`, `Saito2009`), none shared (they are citation lists); largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the layers build the Galois representations of Hilbert modular forms and their local–global compatibility, irreducibility and Ramanujan bounds, as in Carayol (1986), Saito (2009), Blasius (2006) and Skinner (2009); this rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the Numdam article identifier and the printed running heads; other venues not re-verified in this review of a change.

## Not verifiable

- Skinner, Remark, p. 256 (cited in §3.14 and in the changed contract entry): the text is not in the sources cache; the locator was not opened. The statement it supports is unchanged by this pull request.

## Source issues

- none

## For the human reviewers

- none
