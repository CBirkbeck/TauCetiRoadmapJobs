# Review of GraphManifolds (pull request #3772 at 9c6546a)

**Verdict:** accepted

**Summary.** The verdict is accepted. The one finding of the previous review is repaired: the normal form of 6.4 is now stated for every plumbing graph without arrows under the moves R0–R7, section 5.6 now proves their invariance for all genera with a route for R2, and the Summary and the description say the same; the route for R2 and the new Check were recomputed and hold. One small correction is carried over (a few targets still without a locator) and there is one format note; neither blocks. The human reviewers decide only about the sources that could not be read.

## C01 — Four targets still carry no locator

Carried over in part. The additivity of 2.5 and the cable-space value of 3.2 now carry their own derivations, which is enough. Still without a source: the homology sequence and the graph of groups of 4.4–4.5 and the characterization of 6.1; 5.5 cites "[Neu81]" without a theorem or section number. A reader cannot tell which published statement each is meant to match.

## N01 — R0(b) and R4 are named in 5.6 but stated nowhere a reader can open

The new target of 5.6 (lines 711–713) asks for invariance under each of R0–R7 for all genera, and states only R2; R4 has a name and R0(b) none, and [VW25], §2.4, lists them by name only. One sentence each (which vertex is absorbed, what happens to the genus and the weight) would let the target be read without [Neu81].

## Questions for the author

- Does [Neu81], §4, define the normal form exactly as [VW25], Definition 2.14, restates it, and does it admit the single vertex of genus `−3` of the new Check of 6.4? Neumann's paper could not be read here; by the four conditions of [VW25] that graph is in normal form.
- Are Theorem 1.5 of [JN83] (2.6), Theorem 3.6 of [Sco83] (2.7) and Propositions 3.1, 3.2 and 4 of [Mos71] (3.3) the numbers of the published texts? None could be read here.

## Previous findings

- R01 — repaired: "Prove the normal form for every plumbing graph of §5.1 without arrows, whatever its genera: every such graph reduces to Neumann's normal form by the moves R0–R7"; 5.6 proves R0–R7 for all genera; Summary and description match.
- C01 — partly repaired: 2.5 and 3.2 now give derivations; 4.4–4.5, 6.1 and 5.5 are unchanged. C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 2.5 additivity, added route | two `V(0,1)` glued by `μ₁ ↦ μ₂ + nλ₂`, `τ = μ₁` | sections glue along `τ`; pairs removed: `(1, 0)` and `(1, −n)`; `e = 0 + n`; `|H₁| = |n|` | true |
| 3.2 `e(C(p,q); σ, μ_K) = b/q`, added route | general `σ = aμ + bλ`; `C(1,2)`, `σ = μ + λ` | `σ·h = aq − bp = 1`; `qσ − bh = (aq − bp)μ = μ`, pair `(q, −b)`, `e = b/q`; `C(1,2)`: `1/2` | true; agrees with 2.2 and the Check |
| 5.6 R2: relative Euler number of the fork | `δ₁ = δ₂ = −1`; `δ₁ = 1, δ₂ = −1` | `δ − 1/(2δ₁) − 1/(2δ₂) = δ − (δ₁+δ₂)/2`: `−1 + 1 = 0`; `0 − 0 = 0`; pairs of order 2 | true |
| 5.6 R2: section of `K` is the Möbius fibre | `π₁(K) = ⟨a, b | aba⁻¹ = b⁻¹⟩`, `∂K = ⟨a², b⟩` | `H₁ = ℤa ⊕ (ℤ/2)b`; `b` torsion, `a²` not; `a²·b = ±1`; `e = 0` slope is the torsion slope `b` | true |
| 5.6 R2: weight kept | `I`-bundle over the one-sided curve `a` | a Möbius band transverse to the `b`-fibres with boundary `a²`; so `e(K; a²) = 0` for the second fibration; sum `e_v + 0` | true |
| 5.6 R2: statement of the move | [VW25] §2.4 item (2) | `(g, k)` with fork `δ; 2δ₁, 2δ₂` ↦ `(g # −1, k)`, `δ = (δ₁+δ₂)/2` | matches |
| 5.6 scope "R0–R7, no arrows" | [VW25] §2.4 item (8) | annulus absorption applies only to plumbings with boundary | consistent |
| 6.4 normal form, all genera | [VW25] Lemma 2.16, Theorem 2.17 | any plumbing graph reduces under the calculus; normal forms isomorphic iff manifolds homeomorphic (orientation as README adds) | supported as restated |
| 6.4 Check *Negative genus* | `(1, k)` — `(−1)` with leaves `−2, −2` | torus `# ℝP²` = 3 cross-caps, genus `−3`; result has no edge, none of [VW25] Def. 2.14 (1)–(4) applies; oriented moves keep `g ≥ 0` | true |
| Summary, last two sentences | against 5.6 and 6.4 | same scope: "exactly when" for `g ≥ 0`, oriented calculus; normal form without arrows, full calculus | consistent |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `6089adb`.

- Source locators checked against the text this round: 4, all in [VW25]: §2.4 items (2) and (8) (VW25 lines 397–406, 423–425), Definition 2.14 (lines 479–509), Lemma 2.16 and Theorem 2.17 (lines 517–521).
- Library declarations: `Suggested.lean` is unchanged since the previous review; none reopened.
- Cross-roadmap citations in the changed passages: none added or removed.
- Seeded sample: of its targets, 2.5, 3.2 (through 2.2 and 2.4), 5.6 and 6.4 fall in the change and are in the table.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings (lines 54, 150, 186, 196, 207) and nothing else.
- Pull request text: the description now states the oriented-calculus theorem for nonnegative genera and the normal form under the full calculus with possible negative genus; nothing is out of date.

Overlap check: read TanglesLongKnotsAndSatellites, GraphsOfSpaces, GeometricTopologyPartII, FourDimensionalTorusSurgery, GeometricTopology (main and its open revision), CombinatorialHeegaardFloer, FourManifolds and SurfaceBundlesAndMappingClassGroupsOfSpheres in the earlier reviews; the change touches no ownership sentence, and the owners stand as recorded there (gluing quotients: GraphsOfSpaces §6.2; torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4; JSJ theorems: GeometricTopology 8.5, 8.5.1; four-dimensional plumbing: GeometricTopologyPartII §12.2; star plumbing combinatorics: CombinatorialHeegaardFloer §4.7). No object has two owners.

Source independence: changed passages only: 5 passages compared with 1 source ([VW25]: Summary, 5.6 statement and route of R2, 6.4 statement and Check; 2.5 and 3.2 have no source text), none shared beyond the names of Neumann's moves. Largest share Neu81, as in the previous review; its text and contents could not be read. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap develops Waldhausen's graph manifolds (Waldhausen 1967) and Neumann's plumbing calculus (Neumann 1981), which Némethi–Szilárd (2012) use for boundaries of Milnor fibres and Van Why (2025) for divisor boundaries; GeometricTopologyPartII §12.2 consumes Layer 5. This rests on the README's references and on [Wal67] II, [NS12] §4 and [VW25] §2 as read.

## Not verifiable

- Neu81 (5.2, 5.5, 5.6, 6.4, Conventions 7 and 9): not readable legally; its statements, the definition of the normal form and the moves R0(b) and R4 included, were checked only through [NS12], [Shi24] and [VW25].
- Wal67, part I (Convention 11): only part II was readable.
- Mos71 (3.3), Sco83 (2.7), JN83 and NR78 (Convention 5, 2.6): not read; cited by locator only.

## Source issues

- **Error** in VW25 at Theorem 2.17: the source says graphs in normal form are isomorphic exactly when their manifolds are diffeomorphic; it should be orientation-preservingly diffeomorphic, as the chains `(−4, −2)` and `(−2, −2, −3)` show; affects a stated result.

## For the human reviewers

- Not tested: Neumann 1981 (Trans. AMS 268), the source with the largest share of locators, could not be read; neither wording nor arrangement of Layers 5 and 6.4 was compared against it.
- Licence: Neumann–Raymond 1978, Moser 1971, Scott 1983, Jankins–Neumann 1983 and part I of Waldhausen 1967 were not read; their locators in 2.6, 2.7, 3.3 and Convention 11 are unverified.
