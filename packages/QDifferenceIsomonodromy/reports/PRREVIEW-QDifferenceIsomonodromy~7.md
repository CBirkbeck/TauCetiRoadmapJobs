# Review of QDifferenceIsomonodromy (pull request #8219 at a574729)

**Verdict:** accepted

**Summary.** An incremental re-review of the nine lines changed since `800dd69`. The one finding of the previous review is repaired: §0.6 now assumes that `q` has infinite multiplicative order before asserting that Laurent difference modules form an abelian category, and the statement holds under that hypothesis. The two citation and link corrections and the description are repaired as well, with no new problem introduced. Two small corrections on `Suggested.lean` remain from the previous review, neither blocking, and there is no format note; the status of the unpublished preprint the additions rest on is left for the human reviewers.

## C01 — `sylvester_existsUnique` in `Suggested.lean` is a corollary of the declaration §7.1 names

§7.1 carries the line `*In Tau Ceti:* Matrix.bijective_sylvesterMap_iff`, and `Suggested.lean` still states `sylvester_existsUnique` with `sorry` (line 65). At the pin the library lemma (`TauCeti/LinearAlgebra/Matrix/SylvesterMap.lean`) gives bijectivity of `X ↦ A * X − X * B` over an algebraically closed field exactly when the spectra are disjoint, and the suggested statement follows from it in a few lines, so as a target it no longer asks an implementer for anything. The README item stays as it is. Would you drop the restatement from the Lean file, or replace it by the two-factor refactorization of §7.1, which the library lemma does not give?

## C02 — The module docstring of `Suggested.lean` does not say that the two Riemann–Hilbert equivalences are not statable

The Summary has two headline equivalences (§5.7 for `ℂ[z,z⁻¹]`, §5.4 for `ℂ(z)`). Neither is statable at the pins with simple definitions: both need holomorphic bundles on `ℂˣ/q^ℤ` with semistability and degree, and the rational one also the generic fibre over `ℳ(E_q)`. The docstring (lines 9–15) names no headline and no missing carrier. One sentence per headline, naming what it lacks, would let a reader see what the file is and is not testing.

## Previous findings

- R01 — repaired: §0.6 now opens "Let `q ∈ ℂˣ` have infinite multiplicative order. Over `R`, prove the finite projective category of §0.2a is abelian." The `q = 1` and root-of-unity counterexamples are excluded.
- C01 — not repaired: `Suggested.lean` is unchanged; written again above as C01.
- C02 — not repaired: the module docstring is unchanged; written again above as C02.
- C03 — repaired: the description now says "The Stokes comparisons from §§4.7, 5.3 and 5.6 move to §5.8, and decorated transport moves from §6.1 to §6.8", names the new §0.6 and the new title of Layer 5.
- C04 — repaired: §1.1 reads "AlgebraicCurves §§1.1–1.2 and AlgebraicCurves Layer 12"; the same form was given to the `Needs` line of §1.2.
- C05 — repaired: the link for A57 is `https://doi.org/10.1112/plms/s3-7.1.414`, the publisher's record of Proc. London Math. Soc. (3) 7 (1957), 414–452.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.6 Laurent category abelian, `q` of infinite order | `q = 1`, map `z − 1`; `q = −1`, map `z² − 1`; `q = 1/2`; `q = e^(2πiθ)`, `θ` irrational | `q = 1`, `−1`: cokernels `ℂ`, `ℂ²`, supports `{1}`, `{±1}` invariant, both excluded by the hypothesis; infinite order: orbit `{qⁿa}` infinite, so a finite invariant support is empty, also when `|q| = 1` | holds | none |
| §0.6 cokernel is again an object | surjective semilinear `Φ` on a finitely generated `R`-module | kernels of `Φⁿ` are `R`-submodules (σ is an automorphism), the chain stabilises, so `Φ` is injective; torsion-free over a PID is free | holds; BvP Lemma 2.3 | none |
| §0.6 against §5.7's remark and the Layer 0 example | theta divisor on `ℂˣ`; `q = 1` over `ℂ[x]` | infinite invariant support over `O`, so the argument is confined to `R`; the `q = 1` example is now outside the hypothesis of §0.6 | consistent | none |
| §§1.1, 1.2 `Needs` lines | AlgebraicCurves on main | §§1.1, 1.2, 5.7 and Layer 12 are headings there; the layer is now named with its roadmap | resolves | none |

The rows for the untouched statements stand as in the previous review, of `800dd69`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.6 | ComplexKahlerGeometry §§3.1–3.3 | yes | yes | holomorphic germs and the one-variable meromorphic germ field (§§3.2, 3.3) |
| 1.1 | AlgebraicVectorBundles §§1.1–1.2 and 3.1–3.2 | yes | yes | pullback, stalks, determinant; citation unchanged |
| 1.1 | AlgebraicCurves §§1.1–1.2 and AlgebraicCurves Layer 12 | yes | yes | function field, places, the dictionary with curves; form repaired |
| 1.2 | AlgebraicCurves §§1.1–1.2, 5.7 and AlgebraicCurves Layer 12 | yes | yes | §5.7 gives local components and completions; form repaired |

- Source locators checked against the text: 1 in the changed passages (BvP Lemma 2.3 and Remark 2.4, proved there under `0 < |q| < 1`; the argument uses only infinite order, as computed above). A57: only its link changed; the reference entry's volume, year and pages agree with the DOI.
- Seeded sample: none of the 15 sampled targets lies in a changed passage; they stand as in the previous review.
- Library declarations opened at the pin: `Matrix.bijective_sylvesterMap_iff` in `TauCeti/LinearAlgebra/Matrix/SylvesterMap.lean` (for C01).
- Cross-roadmap citations resolved on main: 4 (the table above).
- Automatic checks: all passed. Dependency check: `depcheck: 170 roadmaps, 1044 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Elaboration of `Suggested.lean`: two `sorry` warnings only. No change outside the folder besides the pull request's own fingerprint record, whose only change is the digest of its editorial entry.
- Fingerprints: 73 units, 64 editorial, 9 strengthened, none unclassified. The units this round's diff touches: §§1.1 and 1.2 (an equivalent `Needs` citation) and A57 (a link) are editorial, rightly; §0.6 is new to the roadmap and has no transition.
- The pull request's title and description were read against this head: no sentence is contradicted, and the hypothesis added to §0.6 is stated.
- Filed text: none found.

Overlap check: read PainleveEquations, PadicDifferentialEquationsAndRigidCohomology, FormalConnectionsOpers; nothing shared (as in the previous review; the change adds no object). The other open pull request that touches this folder merges cleanly with this one.

Source independence: 1 passage compared with 1 source (changed passages only), none shared; largest share BvP, 20 of 90 locators; contents not compared again, since the change adds, removes and reorders no layer.

Research link: §§5.0–5.7 state the two Riemann–Hilbert correspondences of Bridgeland–van der Put (2026 preprint), attributed there to Kontsevich–Soibelman, built on van der Put–Reversat (2007) and Sauloy (2004); the rest as before: Ramis–Sauloy–Zhang (2013), Borodin (2004). Rests on the README's sources and the preprint as read.

Scope: mainstream mathematics — additions are the statements of Bridgeland–van der Put, arXiv:2612.33045v1 (preprint, read); their notions are in van der Put–Reversat, Ann. Fac. Sci. Toulouse 16 (2007) and Sauloy, Ann. Inst. Fourier 54 (2004), venues from the preprint's reference list; no author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- A57 (Atiyah 1957): paywalled at the publisher, not read; only its link changed.

## Source issues

- none

## For the human reviewers

- Licence: the source of every new statement, BvP, is an arXiv preprint dated 20 December 2026 (version 1), not yet published; the README cites it by version (`TauCetiRoadmap/QDifferenceIsomonodromy/README.md`, References).
