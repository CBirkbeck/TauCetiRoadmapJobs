# Review of PadicLocalLanglandsForGL2Qp (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `36dba3e`. The one changed line is the `*Needs:*` line of §0.3, which now names five Tau Ceti declarations in place of "LocalFieldsRamification Layers 0–3"; all five exist at the pin under the names given, on every nonarchimedean local field (equal characteristic included), and they cover what §0.3 uses, including the tame character and wild inertia that the former citation did not reach. No finding; one small correction (two sentences of the supplier text still give the retired citation), no format note, nothing for a human to decide.

## C01 — The supplier paragraphs still cite "LocalFieldsRamification, Layers 0–3" for the inertia and tame input that §0.3 now takes from five Tau Ceti declarations

A reader who follows the scope paragraph (line 2376: "**LocalFieldsRamification**, Layers 0–3, supplies inertia and tame ramification") or the BCDT sentence of the supplier contracts (line 2530) is sent to layer numbers that LocalFieldsRamification no longer has: its README has Layers 0–2, and its table of former layer numbers places inertia, wild inertia and the tame character of the absolute Galois group under former Layer 4, not Layers 0–3. The changed `*Needs:*` line of §0.3 (line 133) is right and says something different, so the README now gives the same input in two ways.

The smallest change: in those two sentences name what line 133 names (`TauCeti.differentExponent`, `TauCeti.unitFiltration`, `TauCeti.normalizedValuation`, `TauCeti.inertiaTameCharacter`, `TauCeti.wildInertiaSubgroup`, realising LocalFieldsRamification), or cite the roadmap's present units (*Absolute Galois group*, *Units*, *Different and discriminant*).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 `*Needs:*` (changed): tame inertia quotient on any nonarchimedean local field | `K=ℚ_p`, `K=𝔽_q((t))` | `TauCeti.inertiaTameCharacter K : inertiaSubgroup K →ₜ* PrimeToPTateModule (ringChar 𝓀[K]) …` assumes only `IsNonarchimedeanLocalField K`; surjective; kernel = `wildInertiaSubgroup` | covers the use | none |
| §0.3 Check `ω₂^(p+1)=ω` | p=2, 3, general | orders: `ω₂` has `p²−1`, `ω` has `p−1`; `(p²−1)/(p+1)=p−1`. p=2: 3/3=1, `ω` trivial; p=3: 8/4=2 | true | none |
| §0.3 Check, trace pairing over `ℚ_p(√p)`, p odd | `x=(2√p)⁻¹`, `y=a+b√p` | `Tr(xy)=Tr(a/(2√p)+b/2)=b∈ℤ_p`; `x∉O`; different `(√p)`, exponent `1=e−1` | class nonzero and in the kernel: true | none |
| §0.3 Check, unit class of 4 over `ℚ₃` | cubes of units mod 9 | `1,8,1,8,1,8` for `1,2,4,5,7,8`; `4≢±1` | class nonzero: true | none |
| §0.3 Check, unit class of 5 over `ℚ₂` | `X²−X−1` mod 2 | values at 0,1: `1,1`; no root, separable (derivative `1`) | unramified quadratic: true | none |
| §0.3 Check, `p=2` niveau two | `𝔽₄^×` | order 3; `𝔽₂^×` order 1 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.3 | ClassFieldTheory Layers 5 and 7 | yes, on main (Layer 5 local duality and invariant; Layer 7 absolute local Artin map) | yes | unchanged by the diff |
| 0.3 | LocalGaloisGroups Layers 0–3 and 5–7 | yes, completed roadmap on main, Layers 0–8 | yes | unchanged by the diff |
| 0.3 | Tau Ceti `TauCeti.differentExponent`, `TauCeti.unitFiltration`, `TauCeti.normalizedValuation`, `TauCeti.inertiaTameCharacter`, `TauCeti.wildInertiaSubgroup` | yes, at the pin | yes | realise LocalFieldsRamification (completed) |

- Source locators checked against the text: 0 (the changed line cites no source; no target of the seeded sample falls in the changed or affected text).
- Library declarations opened at the pin: 8 — `TauCeti.differentExponent` (`NumberTheory/LocalField/Different/Basic.lean`), `TauCeti.unitFiltration` (`NumberTheory/LocalField/UnitFiltration/Basic.lean`), `TauCeti.normalizedValuation` (`NumberTheory/LocalField/NormalizedValuation.lean`), `TauCeti.inertiaTameCharacter`, `TauCeti.inertiaTameCharacter_surjective`, `TauCeti.ker_inertiaTameCharacter` (`NumberTheory/LocalField/Tame/Character.lean`), `TauCeti.wildInertiaSubgroup` (`NumberTheory/LocalField/WildInertia/Basic.lean`), `TauCeti.inertiaSubgroup` (`NumberTheory/LocalField/Unramified/Inertia/Basic.lean`).
- Cross-roadmap citations resolved: 3 (ClassFieldTheory, LocalGaloisGroups, and LocalFieldsRamification's table of former layer numbers).
- README at the merge base against the head: 7 layers, none removed, retitled or added; no heading and no Lean declaration removed or added.
- Dependency check: `depcheck: 36 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 108 and 147), nothing else; the 4 elaborated signatures are unchanged by the pull request.
- Pull request text: "replace retired citations with native declarations" and "adds no roadmap targets and introduces no new mathematical statements" agree with this folder's change; 20 folders changed, as stated.
- Headline theorems and downstream use: not re-examined (review of a change; no statement, headline or declaration changed).

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, PadicLocalLanglandsForGL2QpPartII, LocalGaloisDeformationRings, ModpRepresentationsOfGL2OverLocalFields; nothing shared by the change (the fundamental-character dictionary stays §0.3's, cited by the others; the one other open pull request touching this folder merges cleanly).

Source independence: changed passages only; 1 passage compared with 0 sources (the changed line is a list of library names and cites no source), none shared; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap plans the p-adic local Langlands correspondence for `GL₂(ℚ_p)` (Colmez; Paškūnas 2013; Paškūnas–Tung) and its use for Breuil–Mézard and BCDT admittance; README statement of purpose and its references. §0.3 supplies the residual ramification dictionary of BCDT01 §1.3 and Serre 1987.

## Not verifiable

- none

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged three files of generated goal lists and diagnostics; they are regenerated from the READMEs this pull request corrects, as its description says, and hold no roadmap text.

## Source issues

- none

## For the human reviewers

- none
