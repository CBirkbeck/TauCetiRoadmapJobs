# Review of WaveEquationsOnLorentzianManifolds (pull request #6692 at 1c0c435)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `7c26380`, together with the pull request's title and description. Accepted with no findings: the sentence added to Downstream consumers names EinsteinEvolutionAndBlackHolesDictionary with exactly the sections that roadmap cites, the one comment line changed in `Suggested.lean` alters no declaration, and the title and description agree with this head. Two small corrections and two format notes remain, none blocking; all four repeat earlier remarks on text this change does not touch. For the human reviewers: §10.4's only source, Hawking and Ellis, could not be read.

## C01 — Untouched text: README §3.3 (line 483) and §6.3 (line 789), two locators name an input of the route rather than the statement

Repeated from the earlier reviews; `main` still carries it. §3.3 cites Bär, Ginoux and Pfäffle, Lemmas 1.5.5–1.5.6, for the partial-sum identity `P(Σ_{k≤K}V^kR(2 + 2k)) = δ_p + (PV^K_p)R(2K + 2, p)`. Lemma 1.5.5 is the decomposition `P = □^∇ + B` with its unique connection and Lemma 1.5.6 the product rule `P(fs) = fPs − 2∇_{grad f}s + (□f)s`; the identity is their equation (2.13), with `N − 1` for `K`. In §6.3 the Uniqueness item is their Corollary 3.2.4; Lemma 3.2.2 is the local representation formula on a causal domain that it rests on. Adding (2.13) to §3.3 and Corollary 3.2.4 to §6.3 is enough.

## C02 — Untouched text: README §12.1 (line 1394), Sbierski's theorem numbers stand at the construction, not at the sections that state them

Repeated from the earlier reviews; `main` still carries it. Of the four theorems cited at §12.1 only Theorem 2.1 is the construction. Theorems 2.36 and 2.44 give the energy of the beam, `−g(N, γ̇)` along the geodesic, which is §12.2; Theorem 2.50, with Theorem 2.48, is the obstruction of §12.3. §§12.2 and 12.3 cite the paper with no number. Moving 2.36 and 2.44 to §12.2, and 2.48 and 2.50 to §12.3, fixes it.

## N01 — Layer 10's Dependencies and the LorentzianGeometry contract do not record §10.4's direct use of LorentzianGeometry §§1.1–1.2

Repeated from the previous review. §10.4's *Needs* line (line 1253) cites LorentzianGeometry §§1.1–1.2, but the layer's Dependencies (line 1273) names only §7.3 of that roadmap, and the contract line for §§1.1–1.3 (line 1588) says "consumed in §§1.1, 2.1, 5.1". A clause at the end of each ("§§1.1–1.2 for §10.4"; "and §10.4") would keep the lists in step with the section.

## N02 — Untouched text: README opening paragraph (line 48) or References, Bär, Ginoux and Pfäffle's `n` is the spacetime dimension

Repeated from the earlier reviews. Their Lemma 1.2.2 reads `Re α > n` and `α(α − n + 2)` where the README, whose `n` is the space dimension, has `Re α > n − 1`. One clause where the arXiv numbering is announced would save a reader the comparison.

## Previous findings

The previous report, of `7c26380`, had no finding (no R01); its other remarks stand as follows.

- C01 (consumers list) — repaired: "EinsteinEvolutionAndBlackHolesDictionary uses the Conventions and §1.3 for its Einstein–matter systems and explicit stationary families, §§10.2 and 10.4 for the Einstein–Maxwell–scalar system, and §§11.1–11.3 for null infinity and radiation fields."
- C02 (§3.3 and §6.3 locators) — not repaired: untouched; C01 here.
- C03 (§12.1 locators) — not repaired: untouched; C02 here.
- N01 (Layer 10 Dependencies) — not repaired: "Layers 1 and 5–8; LorentzianGeometry §7.3; LocalVariationalFieldTheory §6.1; …"; N01 here.
- N02 (the source's `n`) — not repaired: untouched; N02 here.
- The flag set aside last time (the comment above the `#check` lines counted as a section with no declaration) no longer arises: the comment is now `/-! Contracts consumed from Tau Ceti and Mathlib -/`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Consumers sentence: "the Conventions and §1.3 for its Einstein–matter systems and explicit stationary families" | consumer's Conventions, §§1.1, 1.2, 3.1, 3.5, Layer 1 and 3 Dependencies | sign `□_g = −∇^μ∇_μ`: Minkowski `∇^μ∇_μ = −∂_t² + Δ`, `□_g = ∂_t² − Δ`; Hodge star and `δ` of §1.3 cited in 1.2, 3.1, 3.5 | true | none |
| Consumers sentence: "§§10.2 and 10.4 for the Einstein–Maxwell–scalar system" | consumer §1.2 and its Layer 1 Dependencies; `F = dt ∧ dx`, `N = 3, 4` | `F^{tx} = −1`, `F² = −2`; trace `(1 − 3/4)(−2) = −½`, `(1 − 1)(−2) = 0`; consumer uses the same `(1 − N/4)F²` and `∇^μT_{μν} = 0` at `j = 0` | true | none |
| Consumers sentence: "§§11.1–11.3 for null infinity and radiation fields" | consumer §5.1 Checks, §5.4 | `ũ = (T − R)/2`, `ṽ = (T + R)/2`, `ṽ = π/2` iff `T = π − R`; `−sin²T + sin²R = 0` there; along `t − r = q₀`, `rΩ → (1 + q₀²)^{−1/2}`, matching §11.3's factor `(1 + q₀²)^{−(n−1)/4}` | true | none |
| `Suggested.lean` comment line | elaboration at this head | 20 `sorry` warnings, 0 errors, no other message; 20 at `7c26380` too; no declaration under or above the line changed | no statement changed | none |

The rows of the previous review, of `7c26380`, for the untouched statements (§10.4 item by item, the §3.3, §6.3, §12.1 and §2.1 locators) stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | EinsteinEvolutionAndBlackHolesDictionary Conventions, Layers 1 and 3 (for §1.3) | yes (this head) | yes | its contract: "Conventions and §1.3 …: 1.1, 1.2, 3.5"; §3.1 and Layer 3 Dependencies cite §1.3 too |
| Downstream consumers | EinsteinEvolutionAndBlackHolesDictionary §1.2 (for §§10.2, 10.4) | yes (this head) | yes | *Needs* of §1.2 cites §1.3, §10.2, §10.4 |
| Downstream consumers | EinsteinEvolutionAndBlackHolesDictionary §§5.1, 5.4 (for §§11.1–11.3) | yes (this head) | yes | §5.1 cites §11.2; §5.4 cites §§11.1–11.3 |

- Record: since `7c26380`, 4 insertions and 1 deletion; against the merge base 43 insertions and 1 deletion (the comment line). All 12 layers and every unit stand; the new sentence lies inside the consumers list, at the end of an existing item, and states no result, proof, instruction or gap.
- Seeded sample: of its 15 targets only §§10.4 and 11.1–11.3 touch the change (the new sentence names them); they were read against the consumer's use, with the values above. The others lie in untouched sections that the review of `7c26380` passed.
- Cross-roadmap citations resolved: 3 (the consumer's layers, at this head); the consumer's 5 contract lines for this roadmap read against the sentence.
- Library declarations: none opened anew; the `#check` lines under the changed comment all elaborate at the pin.
- Automatic checks: all pass on this head; dependency check `depcheck: 39 roadmaps, 148 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/Suggested.lean` exits 0 with 20 `sorry` warnings and no other message. No signature changed, so the `#check @name` comparison of the previous review stands.
- Pull-request text against this head: title names the new roadmap; the description states the supplier addition (§10.4 at the end of Layer 10), the consumer sentence with its sections, the one changed comment line and that no declaration changes; the five suppliers it names are all on main; nothing outside the two folders changes. No sentence is contradicted and no change is left unstated.
- Padding and headline probes: not rerun; no declaration changed.

Overlap check: read LorentzianGeometry, CompressibleEulerEquationsPartII, CompressibleEulerEquations, SemiRiemannianFoundations, GeometricWaveEquations, EinsteinConstraintEquations; nothing shared with the changed passages. The Maxwell tensor's identities on spacetimes are owned here (§§10.2, 10.4) and cited by EinsteinEvolutionAndBlackHolesDictionary.

Source independence: changed passages only. 1 passage (the consumers sentence) compared with 0 sources: it cites none and names only a roadmap and section numbers; the comment line of the Lean file likewise. Largest share Bär–Ginoux–Pfäffle; no layer added, removed or reordered, so the contents were not compared again. §10.4's only locator, Hawking and Ellis Chapter 4, could not be read.

Research link: Layer 10 is the Maxwell theory of Pfenning (2009) and Sanders, Dappiaggi and Hack (2014); §10.4 gives its stress-tensor identities (Hawking and Ellis 1973) without global hyperbolicity, for the Einstein–Maxwell problems of Angelopoulos–Kehle–Unger and Hintz named by EinsteinEvolutionAndBlackHolesDictionary. Rests on the README and the consumer's README.

## Not verifiable

- Hawking and Ellis (1973), Chapter 4, the only locator of §10.4: no legal open copy.

## Source issues

- none

## For the human reviewers

- **Not tested.** §10.4's only locator, Hawking and Ellis (1973), Chapter 4, has no legal open copy: its wording and its support for the four items were not compared with the source. The identities were verified by computation instead.
