# Review of GenericQuantumGroupTensorCategories (pull request #5373 at 8127174)

**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `a78e95f`. Accepted: no finding, no small correction, no format note. The change rewrites three source sentences of the README (0.2, 1.1 and the Jantzen entry of the References): the previous format note is repaired, and the new description of Jantzen's diagonal function (any `f` with the two root-lattice translation rules, `b⁻¹` being one admissible choice) was recomputed in rank one and is correct. For the humans: Jantzen's book still could not be read, so its locators and the attribution of the translation rules to Theorem 7.3 rest on the author's reading.

## Previous findings

- none: the previous report (of `a78e95f`) had no finding.
- N01 of that report — repaired: 0.2 now reads "Sources: Jantzen §5.5…"; 1.1 "the extension to every q of infinite order via §§6.26 and 8.30 is consumed through QuantumGroupsAtRootsOfUnity §2.1"; References "Chapters 8/8A (PBW) are consumed through the quantum-group suppliers."
- The question of that report (is Jantzen's `f` the specific `b⁻¹` or any function with the translation rules) — answered in the text: 1.1 now states both rules for `ν` in the root lattice and calls `f=b⁻¹` "one admissible choice".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 (changed): any `f` with `f(λ+ν,μ)=q^(−(ν,μ))f(λ,μ)`, `f(λ,μ+ν)=q^(−(λ,ν))f(λ,μ)` (`ν` in the root lattice) makes `Θ∘f∘flip` a module map | `A₁`, `V(ω)⊗V(ω)`, README coproduct, `Θ'=1−(q−q⁻¹)F⊗E`; `(q,a)=(3,5/7),(2/5,−3)` | rules force `f=(a,qa,qa,a)` on weights `(++,+−,−+,−−)`, `a` free; `Θ'∘f∘τ` commutes with `Δ(E),Δ(F),Δ(K)` for both `a` | true; the family is one-parameter here, so "any f" is right | none |
| 1.1 (changed): wrong models the rules exclude | same | opposite sign `f=(a,a/q,a/q,a)`: fails `Δ(E),Δ(F)`; `f=(a,qa,qa,2a)`: fails `Δ(E),Δ(F)`; all three with `Θ=1+(q−q⁻¹)F⊗E`: fail | the sign `q^(−…)` and both rules are needed | none |
| 1.1 (changed): "one admissible choice is `f=b⁻¹`" | Conventions' `b(λ,μ)=t^{M(λ,μ)}`, `t^M=q`; `A₁` | `b⁻¹(λ+ν,μ)=t^{−M(ν,μ)}b⁻¹(λ,μ)=q^{−(ν,μ)}b⁻¹(λ,μ)` since `(ν,μ)∈ℤ`; `A₁`: `b⁻¹=(q^{−1/2},q^{1/2},q^{1/2},q^{−1/2})`, i.e. `a=q^{−1/2}` | true; `b` itself (`a`-pattern inverted) is excluded | none |
| 1.1 (changed): the extension to every `q` of infinite order is consumed through QuantumGroupsAtRootsOfUnity §2.1 | supplier on main, Layer 2 heading and §2.1 | Layer 2 is "any field containing `s`, any `q`"; §2.1 has `Θ_ν ∈ U_A^-⊗U_A^+` and linearity and hexagons in the integral completions, "so they specialize to every `k`" | the supplier covers `q=2` and characteristic `p` | none |
| References (changed): PBW consumed through the quantum-group suppliers | suppliers on main | QuantumEnvelopingAlgebras §3.2 (integral PBW basis and base change); QuantumGroupsAtRootsOfUnity §5.3 (PBW bases) | both exist and state it | none |

The rows for the untouched statements stand as in the previous review, of `a78e95f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | QuantumGroupsAtRootsOfUnity §§1.2, 1.7, 3.1–3.3 | yes, on main | yes | characters, change of root datum, simplicity, complete reducibility, multiplicities; sentence changed in wording only |
| 0.2 | QuantumEnvelopingAlgebras §2.3 | yes, on main | yes | category O, Casimir, character formula |
| 0.2 | KacMoodyPartII §§1.2–1.3 | yes, on main | yes | `V(λ)`, complete reducibility |
| 1.1 | QuantumGroupsAtRootsOfUnity §§2.1–2.2 | yes, on main | yes | `Θ₀=1⊗1`, integrality, hexagons specializing to every `k`; braiding |
| 1.1 | QuantumEnvelopingAlgebras §§1.4–1.5 | yes, on main | yes | nilpotent and Borel pairings |
| 1.1 | HopfBraidingAndDoubles §§1.1–1.3 | yes, on main | yes | conventions only, as 1.1 says |
| References | NonsymmetricTannakaReconstruction §§1.1, 3.2 | yes, at its open head | yes | unchanged line; the description lists it as a supplier still open |

- Source locators checked against the text: 0 (Jantzen unreadable; the change adds no new locator beyond naming Theorem 7.3 and §7.9 again).
- Library declarations opened at the pin: 0 (the change touches none).
- Cross-roadmap citations resolved: 7 rows above, none unresolved.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed (the bare `import Mathlib` is a note about form only). Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: exit 0, no error, no warning; it declares nothing and is unchanged, so there is no signature to compare and no one-tactic probe.
- The record: no heading, layer or Lean declaration added or removed since the merge base; nothing changed outside the folder.
- The pull request's text against the head: README-only (true); its second paragraph describes exactly the three changed passages; the head it names is this head. No sentence contradicts the head.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, ConcreteFusionCategories (main) and NonsymmetricTannakaReconstruction (open) as in the previous review; the change moves no ownership; shared: coend reconstruction and the R-form are NonsymmetricTannakaReconstruction's (cited), generic braidings QuantumGroupsAtRootsOfUnity's (cited). The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 3 changed passages, none could be put beside its source (Jantzen unreadable); they are locators, two formulas the mathematics forces and scope sentences; largest share Jantzen, 16 of 32 locators; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 2 is the quantum function algebra `k_q[G]` of Jantzen 1996 (Chapter 7) and Etingof–Gelaki–Nikshych–Ostrik 2015 (Definitions 5.8.5, 8.3.19) with its coquasitriangular form, extended to arbitrary fields and reductive data, on the generic representation theory of Lusztig 1993; rests on the README's sources as it cites them.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*, Theorem 7.3 p. 131 (that its hypothesis on `f` is the pair of translation rules as now written) and §7.9 p. 136, with the other Jantzen locators of 0.2, 1.1 and 2.1: no legal open copy (the publisher's page refuses automated reading; the sources service found none). The rules as written are the ones the mathematics requires (table above).
- The description's statement that printed pp. 131 and 136 were compared with a locally held copy: the author's own process; no record to check.

## Source issues

- none

## For the human reviewers

- **Not tested.** Jantzen's book carries the largest share of the README's locators (16 of 32) and could not be read: theorem numbers, pages, the stated hypotheses and the wording were not checked against it.
- **Licence.** The description says Jantzen pp. 131 and 136 were compared with a locally held textbook; the README shows no passage recognisable as copied, but this could not be confirmed against the book.
