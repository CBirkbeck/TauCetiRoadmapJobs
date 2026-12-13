# Review of GeometricTopology (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 64 lines the folder changed since `d8eca89`. All of them come from merging `main`: three *Needs:* lines of Layer 4 now cite TypeAHeckeAlgebras as "Layers 1–2" where they said "H1–H2", and the generated status and progress files were refreshed; the pull request's own change to this folder is the same as at `d8eca89`. The three citations resolve and state what is used, the file elaborates and the dependency check is clean, so the folder is accepted. Two small corrections (both on untouched text) and four format notes remain, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: Scope and ownership, the Kirby–Siebenmann paragraph (line 10836), sends FourManifolds' `gap:tangent-microbundle-stable-classifier` to a Part II that declines it

The paragraph says that GeometricTopology, Part II is where that contract of FourManifolds is addressed. The open GeometricTopologyPartII lists the torus trick, topological microbundles, the Kirby–Siebenmann obstruction and the TOP/PL comparison as "not here" in its table of this roadmap's deferrals, and FourManifolds still uses the token. So the statement has no owner that accepts it, and the gap, which the roadmap already had on `main`, stands.

A separate pull request would either state the stable tangent microbundle of a topological manifold and its classifying map here, as a new section at the end of Layer 11 next to the PL structures, and have FourManifolds cite it, or say that these lie outside this roadmap and outside Part II. This change did not write the paragraph.

## C02 — Untouched text: the Check "The `+t` term" of 4.5.1 (lines 3739–3741) gives the value `0` for the wrong omitted term

The Check says that for `σ₁σ₂` the three-strand formula gives `1` and "without `+t` it gives `0`". With `e = 2` and `Δ = 1` the bracket is `t + t⁻¹ + 1 + t² − (1 + t + t²) = t⁻¹`, and `t·t⁻¹ = 1` as stated. Leaving out the summand `t` gives `t(t⁻¹ − t) = 1 − t²`; it is leaving out `t⁻¹` that gives `t·0 = 0`. Either way the result is not the unknot's value, so the Check still tells the formula from the variant; only the value or the name of the term is off. "Without `+t⁻¹` it gives `0`", or "without `+t` it gives `1 − t²`", would be right. This pull request did not write the Check; it stands in a section whose *Needs:* line the merge changed.

## N01 — In the fourth Check of 3.12 (line 1627), "flat" names the wrong property

The title "The cutoff must be flat" uses "flat" for "`t·|ρ′(t)|` is small". A flat function is one whose derivatives all vanish at a point, and the failing plain cutoff is already flat at `ε/2` and at `ε`. "The cutoff must vary slowly in `log t`" would say what the Check shows.

## N02 — The Checks of 3.12 and 3.13 use items their *Needs:* lines do not list

The Checks of 3.12 use §1.7.2, `Diffeomorph.nhdsFixingSubgroup` and `TauCeti.WatanabeTheorem`; those of 3.13 use `TauCeti.circleRotationHom` and `Diffeomorph.ofSmoothFamily`. Listing them in the two *Needs:* lines, marked as used by the Checks only, would complete those lines.

## N03 — Untouched text: in 3.4 (lines 1449–1450), "Layer 3" and "Layer 3.3" belong to two different roadmaps

"DiffeomorphismGroupsOfThreeManifolds Layer 3 proves the Smale conjecture by Hatcher's route from the restriction fibration of Layer 3.3": the restriction fibration is this roadmap's 3.3. "of Layer 3.3 above" would remove the doubt.

## N04 — Text from `main`: TypeAHeckeAlgebras is now cited under two numberings

The *Needs:* lines of 4.5.1, 4.6 and 4.6.3 (lines 3748, 4246, 4463) say "Layers 1–2", while the prose of 4.5.1, 4.6 and 4.6.3, the *Needs:* lines at 4618 and 6335 and the supplier contracts (lines 3719, 4197, 4438, 11560) still say "H1", "H2" and "H1–H4a". Both resolve, since TypeAHeckeAlgebras records that its Layers 1–3 were H1–H3 and §§4.6–4.17 were H4a, so nothing is broken; one numbering throughout would spare a reader the lookup. None of these lines is in this pull request's own change.

## Previous findings

- The previous report, of `d8eca89`, had no finding (no R01).
- Its C01 (the Kirby–Siebenmann paragraph and the inherited gap) — not repaired; untouched text, written again as C01.
- Its N01, N02 and N03 — not repaired; the passages are unchanged at lines 1627, 1608/1657 and 1449–1450, and the notes are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.6, Check "Normalized trace" (rests on the changed citation, TypeAHeckeAlgebras §2.4) | `N = 2`, `q = 2` over `ℚ` | weights `q^(N−1−2a)` = `2, 1/2`, sum `5/2 = [2]_q`; stabilization factor `q^N = 4`, trace `4·5/2 = 10`; `4⁻¹·10/(5/2) = 1` | true | none |
| 4.6 skein convention against TypeAHeckeAlgebras §2.3 | `a P(L₊) − a⁻¹P(L₋) = zP(L₀)` against `λ⁻¹F(L₊) − λF(L₋) = (q − q⁻¹)F(L₀)` | agree with `a = λ⁻¹`, `z = q − q⁻¹`; `Cλa_stab = 1` with `a_stab = q^N` gives `λ⁻¹ = q^N`, the supplier's §2.4 value | consistent | none |
| 4.5.1, Check "The `+t` term" (section of a changed *Needs:* line) | `σ₁σ₂`, `e = 2`, `Δ = 1`; drop `t`; drop `t⁻¹` | bracket `t⁻¹`, value `t·t⁻¹ = 1`; without `t`: `1 − t²`; without `t⁻¹`: `0` | formula true; the stated `0` belongs to `t⁻¹` | C02 |
| 4.6.3, Check "Whole-word relations" | `a²b²` and `(ab)²` in `B₃` | permutations: identity (3 cycles) and a 3-cycle (1 cycle); closures have 3 and 1 components | true | none |

The rows of the previous review for untouched statements (3.12, 3.13, 3.4 and the supplier contracts' Tau Ceti names) stand as in the previous review, of `d8eca89`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5.1 | TypeAHeckeAlgebras Layers 1–2 | yes (its README, lines 113 and 516) | yes: finite Hecke algebras (§1.1), split semisimplicity (§1.2), the Ocneanu trace (§2.1) | former labels H1, H2 are recorded there (line 59) |
| 4.5.1 | TemperleyLieb Layers 4–5 | yes (lines 717 and 853) | yes: the algebras, tower and Markov trace; semisimplicity | item unchanged |
| 4.6 | TypeAHeckeAlgebras Layer 1, Layer 2 | yes | yes: the braid-closure invariant and its skein identity (§2.3), the weighted Jimbo trace (§2.4) | — |
| 4.6.3 | TypeAHeckeAlgebras Layers 1–2 | yes | yes: the trace, braid invariant and both stabilization constants (§§2.1, 2.3) | the prose's "H1–H4a" also resolves |
| Downstream consumers | InverseGaloisAndArithmeticFundamentalGroupsPartII §§2.1, 2.5 | yes (its README, lines 772 and 971) | yes: cites §3.12 (lines 817, 822, 881) and §3.13 (782, 847, 986) | unchanged since `d8eca89` in what it uses |

- What changed: `README.md` 3 lines (the three citations above), `STATUS.md` and `PROGRESS.md` (generated, refreshed from `main`). The pull request's own diff of the README against `main` is identical to the one at `d8eca89` (same patch, 165 insertions and 12 deletions); `Suggested.lean`, the manifest and the toolchain are unchanged.
- Cross-roadmap citations resolved: 5 (the table). TypeAHeckeAlgebras' own list of consumers names GeometricTopology Layer 4 as consuming its Layers 1–2 and §2.4.
- Source locators checked against the text: 0. The seeded sample (1.3, 2.2, 4.2.4, 4.3, 4.4.5, 4.5.2, 4.5.4, 4.7.2, 4.10, 4.11.3, 5.1, 7.4, 8.2, 9.1, 9.1.1) falls in no changed passage; the changed lines carry no source locator.
- Record: 11 layers at the merge base, none removed, retitled or added; no heading changed since `d8eca89`.
- Description read against the head: its sentences on this folder (§§3.12, 3.13, the corrected Tau Ceti names in §§9.1 and 6.2.1, the Layer 3 Examples sentence, the Scope bullet) still describe the change; the merge added nothing the description must state. No file outside the pull request's own folders changes against `main`.
- Dependency check: `depcheck: 35 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; one supplier gap inherited from `main` (C01). Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 38 warnings, each "declaration uses `sorry`"; no `set_option`, no sorried data.
- The two other open pull requests that change this roadmap merge cleanly with this head.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, GraphManifolds, SurfacesInFourManifolds and DiffeomorphismGroupsOfThreeManifolds (open), and FourManifolds, TeichmullerGeometry and KhovanovHomology (main), as in the previous review, whose result the change does not touch: the contractibility of `Diff(D², ∂D²)` is owned here (§3.4 and §3.12), `Diff(M, P; s)` is owned here (§3.13); the Hecke algebras and the Ocneanu trace are owned by TypeAHeckeAlgebras and cited; nothing else shared.

Source independence: changed passages only; the 3 changed lines are citations of another roadmap and carry no prose from a source, so 0 passages were compared with 0 sources, none shared; no layer is added, removed or reordered, so contents were not compared.

Research link: 3.12 and 3.13 supply the disc diffeomorphism groups through which InverseGaloisAndArithmeticFundamentalGroupsPartII §2.1 identifies braid groups with mapping class groups of marked discs; Layer 3's headlines are Smale (1959), Hatcher (1983) and Watanabe (2018). Rests on the README (§3.4, Downstream consumers) and the consumer's §2.1.

## Not verifiable

- Hirsch, *Differential Topology*, Chapter 4 §6 (uniqueness of collars, used by 3.12's point case through §1.1): settled as uncertified, text not readable.
- Farb–Margalit, *A Primer on Mapping Class Groups*, Proposition 2.4 (the annulus, behind 3.12's second Check through §1.7.2): settled as uncertified, text not readable.

## Source issues

- none

## For the human reviewers

- none
