# Review of EinsteinEvolutionAndBlackHolesDictionary (pull request #6692 at 1c0c435)

**Verdict:** accepted

**Summary.** Accepted with no findings, on an incremental re-review of the 3 lines changed since 7c26380 and of the pull request's title and description. The sentence of 1.2 on Kommemi's model now carries the potential ½m²s² and agrees with his equations (2)–(6), and the description now states its objects, its dependencies and the change to the supplier's folder; both earlier corrections are repaired. One small correction and one format note remain, neither blocking: the same commit edits a line of the supplier's `Suggested.lean` that is on main, which is more than a supplier addition, and the supplier's Layer 10 Dependencies still omit two sections §10.4 needs. The two facts left to the human reviewers stand as before.

## C01 — The pull request edits a line of WaveEquationsOnLorentzianManifolds' `Suggested.lean` that is on main, so its change to the supplier is no longer only an addition

A supplier addition leaves the supplier's existing text line for line; with this edit the pull request alters a roadmap on main beyond the section it adds, and the automatic check that accepts only additions in a supplier's folder now fails on both files of that folder.

In `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds/Suggested.lean`, line 261, the head has `/-! Contracts consumed from Tau Ceti and Mathlib -/` where main has `/-! ## Contracts consumed from Tau Ceti and Mathlib -/`. No declaration changes and the file elaborates as before (20 `sorry` warnings, the five `#check` outputs), and the description says openly that the line changed. The line heads the `#check` lines that pin library declarations; no review of that folder asked for the change.

The smallest repair is to restore that line as it is on main. If the heading is to change, that is a revision of WaveEquationsOnLorentzianManifolds and belongs in a pull request of its own.

## N01 — The Dependencies of Layer 10 of WaveEquationsOnLorentzianManifolds do not list LorentzianGeometry §§1.1–1.2

The needs line of the added §10.4 cites LorentzianGeometry §§1.1–1.2, while the layer's Dependencies paragraph (README line 1273 of that folder) names only LorentzianGeometry §7.3 from that roadmap. Adding "LorentzianGeometry §§1.1–1.2" there would make the two agree.

## Previous findings

- C01 — repaired: 1.2, lines 170–171, "the system of Kommemi with a real field and charge coupling 0 is (2, 0, V) with V(s) = ½m²s², m² ∈ ℝ his mass parameter, after the rescaling of the Conventions; it is (2, 0, 0) when m² = 0".
- C02 — repaired: the description now reads "The objects are those of Layers 1–6, listed in the README's opening summary", names the five suppliers "all on main", and says the diff outside the folder "changes only `TauCetiRoadmap/WaveEquationsOnLorentzianManifolds`".
- N01 — not repaired: Layer 10 Dependencies of the supplier still read "Layers 1 and 5–8; LorentzianGeometry §7.3; LocalVariationalFieldTheory §6.1; RelativisticQuantumFieldTheory §1.4; DifferentialGeometry Layer 6". Restated as N01.

The previous report had no findings (R-numbered remarks): none to account for.

## Verified sound

| target | tested | README says | computed | result |
|---|---|---|---|---|
| 1.2, Kommemi's triple (changed sentence) | Kommemi (2)–(6) with e = 0, Im φ = 0, ψ = (4π)^(1/2)φ | (κ, Λ, V) = (2, 0, ½m²s²); (2, 0, 0) at m² = 0 | 8πT^EM = 2(F_μαF_ν^α − ¼gF²); 8πT^KG = 2(dψ⊗dψ − (½\|dψ\|² + ½m²ψ²)g); ∇^μ∇_μψ = m²ψ = V′(ψ); ∇^νF_μν = 0 | agrees |
| 1.2 against the Conventions (Couplings bullet) | same substitution | Kommemi's field is (4π)^(−1/2) times the κ = 2 field; Raychaudhuri −4πrΩ⁻²(∂_vφ)² | −(κ/2)rΩ⁻²(∂_vψ)² with κ = 2, ψ² = 4πφ²: −4πrΩ⁻²(∂_vφ)² | agrees |
| 1.2 against 2.2, (R3)–(R4) with V | V = ½m²s², m² < 0 allowed | V any smooth potential; terms (Λ + κV)r² | V smooth for every m² ∈ ℝ; no sign condition on V is used in 1.2 or 2.2 | agrees |
| supplier consumers sentence (added) | sections this README cites | Conventions and §1.3; §§10.2, 10.4; §§11.1–11.3 | §1.3 cited by 1.1, 1.2, 3.1, 3.5; §10.2, §10.4 by 1.2; §11.2 by 5.1; §11.1–§11.3 by 5.4 | true |

The rows of the previous review for the untouched statements stand as in the previous review, of `7c26380`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | WaveEquationsOnLorentzianManifolds §1.3 | yes | yes | Hodge star, codifferential |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.2 | yes | yes | Maxwell tensor, globally hyperbolic setting |
| 1.2 | WaveEquationsOnLorentzianManifolds §10.4 | yes, added by this pull request | yes | dF = 0, δF = j; trace, dominant energy, divergence without global hyperbolicity |
| 1.2 | SemiRiemannianFoundations §2.5 | yes | yes | curvature identities |
| 1.2 | SemiRiemannianFoundations §2.6 | yes | yes | warped products |
| 1.2 | EinsteinConstraintEquations §11.3 | yes | yes | Einstein–Maxwell data, n = 3 (Checks) |

- Source locators checked against the text this round: 1 (Kom13 §1.1.2, equations (2)–(6), and §1.1.3 for the sign of m²; Kom13 lines 198–212).
- Library declarations opened at the pin: none; the change touches no Lean statement of this folder.
- Cross-roadmap citations resolved: the 6 of 1.2, by heading, on main and in the supplier's folder at this head.
- Elaboration of `TauCetiRoadmap/EinsteinEvolutionAndBlackHolesDictionary/Suggested.lean` at the head: 10 `declaration uses sorry` warnings, nothing else. The supplier's `Suggested.lean`: 20 such warnings and its `#check` outputs.
- Dependency check: `depcheck: 37 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass except the one on changes outside the folder, which is real and is C01.
- Diff outside the two folders of the pull request: none. In the supplier's folder since 7c26380: the consumers sentence (3 lines, true, names only the sections used) and the line of C01.
- Title and description read against the head: every sentence of the prose and of the summary block agrees with the README (the two named declarations exist; four forms of escape region, two readings of naked singularity, extension and gauge forms; the five suppliers; the three roadmaps named for comparison only).

Overlap check: read LorentzianGeometry, WaveEquationsOnLorentzianManifolds and EinsteinConstraintEquations on main; nothing shared. The change adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 source (Kom13 §1.1.2), nothing shared beyond the formula; largest share AKU26, as in the previous review; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: the README's Downstream consumers and the sources read: Layers 1–6 are the vocabulary in which Angelopoulos–Kehle–Unger (2026), Hintz (2018), Hintz–Vasy (2018), Chen–Klainerman (2026), Rodnianski–Shlapentokh-Rothman (2023), An (2025), Luk (2018) and Sbierski (2026) state stability, horizon-regularity, naked-singularity and weak-null-singularity theorems.

## Not verifiable

- AKU26 (2.3)–(2.4): the sign of the field and the orientation for which (2.4) returns e (README 1.2, Checks, "Charge signs"); the OCR text garbles both displays. Untouched by the change.
- SRVdM26 (1.4): the OCR text garbles the display. Untouched by the change.
- AKU26 (2.13)–(2.17): the displays are too damaged in the OCR text to compare coefficient by coefficient with (R1)–(R5). Untouched by the change.

## Source issues

- **Misprint** in Vis07 at §4, equations (32) and (34): the source says the change (34), x + iy = (r − ia)e^(iφ)sinθ, carries the form (3) to (32), whose rotational term is +a(y dx − x dy); it should be −a(y dx − x dy) in (32), since at θ = π/2, φ = 0, r = a = 1 the printed pair pulls the null form back to du − dr − dφ, not du + dφ; affects a stated result.
- **Gap** in RSR23 at Definition 1.1: the source says the transversal null vector is unique once future-directed with product −2 against the generator; it should also be required normal to the spheres S_v, since adding X + ¼\|X\|²L for X tangent to S_v gives others; affects nothing.

## For the human reviewers

- By its own statement (README lines 42–43) the roadmap proves no existence, stability or censorship theorem; its three Lean headlines are verifications on explicit solutions (field equations of the KNdS family, a mass conservation law, two affine lengths).
- AKU26 (the most-cited source), Hin26, SRVdM26 and Sbi26 were read as OCR text; AKU26's contents page was legible, the displays of AKU26 (2.3)–(2.4), (2.13)–(2.17) and SRVdM26 (1.4) were not.
