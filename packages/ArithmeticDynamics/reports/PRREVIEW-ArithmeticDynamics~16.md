# Review of ArithmeticDynamics (pull request #7223 at 1f19518)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `f50dae0`. The change is one ownership sentence in the scope section. It hands the complex-analytic theory of Fatou components of rational maps to FatouComponentsOfRationalMaps and QuasiconformalDeformationsOfRationalMaps. Each item it names is stated in the section of the roadmap it names, and both roadmaps take their Fatou-set, component and quadratic-like definitions from this roadmap rather than redefining them. Accepted with one small correction: the phrase "the local normal forms at periodic points" also covers the Böttcher coordinate of `z^d + c` at ∞ (§3.18), which stays here. Nothing is left for a human to decide.

## C01 — "The local normal forms at periodic points" also covers the Böttcher coordinate of §3.18, which stays in this roadmap

The sentence in the scope section (lines 10389–10395) says that "the local normal forms at periodic points" belong to FatouComponentsOfRationalMaps. A reader would take that to include the Böttcher coordinate of `z^d + c` near ∞, the superattracting fixed point, but this roadmap constructs that coordinate in §3.18 (line 3800). FatouComponentsOfRationalMaps agrees that §3.18 owns it: its §4.2 consumes `φ_c` from §3.18 "and not constructed again", and its scope section says that §3.18 owns the Böttcher coordinate of `z^d + c` at ∞.

The same holds for the unicritical petal statements. §3.35 proves the local petal/splitting statement at parabolic parameters of `z^d + c` (line 4131), and §3.49 uses the local parabolic normal form (line 4408). Because FatouComponentsOfRationalMaps comes later in the merge order, neither section can take anything from it.

A narrower phrase would make the sentence accurate, for example: "the local normal forms at a fixed point of a general holomorphic germ (the Böttcher coordinate of `z^d + c` at ∞ and the unicritical petal structure stay in §§3.18, 3.35 and 3.49)".

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §2.28a: each component is eventually periodic or wandering, not both (cited by the changed sentence) | `z²` on the sphere; general `U_n` | `z²`: `U = {abs z < 1}`, `U_n = U`, so `m = 0`, `p = 1`, not wandering. If `U_i = U_j`, `i < j`, then `U_(i+(j−i)) = U_i` | holds |
| §2.28b: definition of a quadratic-like map, against QuasiconformalDeformationsOfRationalMaps §4.1 at `d = 2` | `(z², D(0,2), D(0,4))` | `w ≠ 0` has preimages `±√w` with modulus `< 2`; `w = 0` has preimage 0 of order 2: total 2 both ways. `K` is the closed unit disc. The two definitions agree clause by clause | holds |
| FatouComponentsOfRationalMaps §3.1, images of components (handed over by the sentence) | `z² − 1` | `f(0) = −1`, `f(−1) = 0`; degree 2 on the component of 0 (contains the critical point), degree 1 on that of `−1`. Preimage degrees `1 + 1 = 2 = d` | matches its Check |
| §3.18 Böttcher coordinate (C01) | `c = 0`, any `d` | `φ_0(z) = z`, `φ(f(z)) = z^d = φ(z)^d`, `φ(z)/z = 1`; `G_0 = log max(1, abs z)`; ray `θ = 0` is `(1, ∞)` | holds |
| §3.49 unicritical parabolic transversality (C01) | `(c, z) = (1/4, 1/2)` and `(−3/4, −1/2)` | `f′(1/2) = 1`, `∂_c(f − z) = 1`, `c = 1/4 − (z − 1/2)²` (index 2). `f(−1/2) = −1/2`, multiplier `−1`, `r = 2` | holds |
| FatouComponentsOfRationalMaps §4.2 / this roadmap's §3.18 interface | `g(z) = 2z²` | `φ = 2z`: `φ(g) = 4z² = φ²`; the root-of-unity ambiguity `ζ^(n−1) = 1` matches the normalization `φ(z)/z → 1` of §3.18 | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership, lines 10389–10395 | FatouComponentsOfRationalMaps §3.1 (images of components) | yes | yes | proper of degree at most `d` |
| same | FatouComponentsOfRationalMaps §§4.1–4.4 (local normal forms) | yes | yes, for a general germ; overstated for §3.18 (C01) | Koenigs, Böttcher, Leau–Fatou flower, Fatou coordinates |
| same | FatouComponentsOfRationalMaps §§5.1–5.2 (classification of periodic components) | yes | yes | five types |
| same | FatouComponentsOfRationalMaps §3.3 (Baker's lemma) | yes | yes | wandering components eventually simply connected, mapped injectively |
| same | QuasiconformalDeformationsOfRationalMaps §5.3 (no wandering components) | yes | yes | rational maps of degree at least 2 |
| same | QuasiconformalDeformationsOfRationalMaps §§4.1, 4.4 (polynomial-like maps, straightening) | yes | yes | degree 2 identified with §2.28b |

- Record: no layer, item or heading of the README at `f50dae0` is removed or renumbered. The single deleted line is re-added verbatim after the inserted sentence. Folder unchanged on `main` since the merge base. No hidden characters in the diff.
- Scope of the review: the seeded sample (1.1, 2.73, 3.83, 3.88, 4.19, 4.39, 4.45, 4.51, 4.66, 5.16, 5.36, 5.58, 6.56, 6.64, 6.104) lies outside the changed and affected passages, so it was not rechecked. Affected passages read: §§2.23a, 2.28a, 2.28b, 3.18, 3.35, 3.49, 4.71.
- Cross-roadmap citations resolved: 6 for the changed sentence. FatouComponentsOfRationalMaps and QuasiconformalDeformationsOfRationalMaps were also read back: their 30+ citations of §§0.18–3.18 of this roadmap all name sections that exist and state what is used.
- Dependency check output: `depcheck: 43 roadmaps, 158 edges, 0 problem(s)`. No UPWARD or CYCLE line. The change adds no `*Needs:*` line, and the two named roadmaps are consumers, not suppliers.
- Elaboration: `lake env lean` on `Suggested.lean` gave 11 `declaration uses sorry` warnings and no errors. `Suggested.lean` is unchanged by the pull request, so no headline theorem was added or removed.
- Overlap check: read EffectiveDiophantineMethods, ArakelovGeometryAndAbelianHeightsPartII, TropicalAndBerkovichArithmetic, HeightsRationalPointsAndObstructions, DynamicalDegreesOfRationalMaps and MathematicalBilliards §4.5. None owns Fatou components, the local normal forms, the no-wandering-domain theorem or polynomial-like maps. #5417 also changes this folder and merges cleanly; the description states the shared-folder order. For the reviews of the new roadmaps (not this one): FatouComponentsOfRationalMaps §4.6 implies the finiteness of parabolic cycles stated inside this roadmap's §4.71, and QuasiconformalDeformationsOfRationalMaps §4.2 contains the unicritical extension of `φ_c` of §3.18. Both name this roadmap's definitions as theirs to consume.
- Pull request text: the description's sentence on this roadmap ("names the two dynamics roadmaps as the owners of the theory of Fatou components over `ℂ` built on its definitions") matches the head.
- Source independence: changed passages only. The one added passage (about 70 words of ownership prose) cites no source and uses only standard names (Baker's lemma, straightening, polynomial-like). No layer was added, removed or reordered, so the arrangement was not compared. Largest share of README locators: demarco-krieger-ye-2020, 63 of 809 keyed citations.
- Research link: the headline targets are the canonical heights of Call–Silverman (1993), the dynatomic multiplicities of Morton–Silverman (1995), adelic equidistribution (Baker–Rumely 2006) and the DeMarco–Krieger–Ye (2020) uniform bounds. They are the base of current work on dynamical unlikely intersections and arboreal representations. This rests on the README's overview and sources and the cached Call–Silverman and Morton–Silverman texts.
- Scope: mainstream mathematics — the change adds no target or source. The headline sources were verified on their cached title pages: Call–Silverman, Compositio Math. 89 (1993); Morton–Silverman, J. reine angew. Math. 461 (1995); McMullen, Ann. of Math. 125 (1987).

## Not verifiable

- none (the change cites no source locator)

## Source issues

- none

## For the human reviewers

- none
