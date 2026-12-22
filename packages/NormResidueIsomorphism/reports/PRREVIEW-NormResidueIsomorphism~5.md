# Review of NormResidueIsomorphism (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** Accepted: the small correction of the previous review is repaired, and the repair is sound. The route of the last item of §5.1 now passes through `L^res` of UnstableMotivicHomotopyTheory §0.3 and joins it to `X` by a global and a Nisnevich-local weak equivalence, which I checked on stalks; the title and description agree with this head. There is one small correction (the folder's `metadata.toml` lacks `core = true`), no format note, one question carried over, and nothing for a human to decide.

## Deferred findings

- D01 — stands

## C01 — `metadata.toml` names the topic `math.KT` and has no `core = true` line, so the roadmap is passed over by workers that choose their own work

TauCetiRoadmap/NormResidueIsomorphism/metadata.toml is the single line `topic = "math.KT"`. The roadmap builds étale motivic cohomology and the norm residue isomorphism, which is algebra and algebraic K-theory, a core area under "Filing a roadmap" of the repository's README on main; KTheoryFiniteLocalFields, its consumer in the same topic, has `core = true` on main. Add the line `core = true` after the topic.

## Questions for the author

- §7.4 passes to an imperfect `k` by a transfer along `X_{k′} → X` for `k′/k` finite purely inseparable. `X_{k′}` is not smooth over `k`, so this is not a finite correspondence in `Sm/k`. Is the push-forward of cycles on the Suslin–Voevodsky complexes meant, and which section states it? None on the *Needs:* line does (carried from the previous reviews; §7.4 is unchanged).

## Previous findings

- C01 — repaired: "the resolution `L^res = (L_*)^rad` of UnstableMotivicHomotopyTheory §0.3 takes values in simplicial objects whose terms are coproducts of representables taken in radditive presheaves"; the *Needs:* line and the supplier contract list §§0.3 and 1.1.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.1 route, `L_*X → L^res X` on connected schemes | `F = h_a ⊔ h_b`, `c` connected; `c ⊔ c` | `F(c) = Hom(c,a) ⊔ Hom(c,b) = Hom(c, a ⊔ b) = F^rad(c)`; on `c ⊔ c` the sides differ by `2·|Hom(c,a)|·|Hom(c,b)|` | isomorphism on connected objects only, as written | none |
| 5.1 route, reflection in general | any presheaf `F`, `C₀` = connected schemes | the inclusion `rad(C) ≃ PSh(C₀) → PSh(C)` is right Kan extension, `G ↦ ∏ G(cᵢ)`; its left adjoint is restriction, so `F^rad(c) = F(c)` for connected `c` | follows from §0.3 targets 2 and 3 | none |
| 5.1 route, stalks | `Spec O^h_{X,x}`, `X` smooth | Nisnevich neighbourhoods of `x`: the component through the lifted point is open, so connected ones are cofinal; the colimit of isomorphisms is one | stalkwise isomorphism, so local weak equivalence by §1.1 target 2 | none |
| 5.1 route, the zigzag | `X = h_U ⊔ h_V` (presheaf coproduct) | `X ← L_*X` global; `L_*X → L^res X` local, not global (sections over `U ⊔ V`: 2 kinds against 4) | `X ≅ L^res X` in the Nisnevich-local homotopy category, so in `H(k)` | none |
| 5.1 extension of `φᵢ` (cites the changed route) | `φᵢ(0)` | `φᵢ(0·z) = 0^{i+1}φᵢ(z) = 0`; kernels of restriction to the base point kept | holds | none |

The rows for the untouched statements stand as in the previous review, of `01a1800`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | MotivicSteenrodOperations §§0.1, 5.5 | this pull request | yes | unchanged since `01a1800` |
| 5.1 | UnstableMotivicHomotopyTheory §0.2 | this pull request | yes | targets 3 and 4: `L_*`, `L_*F → F` a global weak equivalence |
| 5.1 | UnstableMotivicHomotopyTheory §0.3 | this pull request | yes | target 6: `L^res = (L_*)^rad` with coproducts in `rad(C)`; targets 2 and 3 give the reflection as restriction to connected schemes |
| 5.1 | UnstableMotivicHomotopyTheory §1.1 | this pull request | yes | target 2: local weak equivalences detected on stalks at henselian local rings |
| 5.1 | UnstableMotivicHomotopyTheory §§5.1, 5.2 | this pull request | yes | unchanged since `01a1800` |

- Source locators checked against the text this round: HW Example 12.14.3 (lines 7428–7438: the reflection is restriction to connected schemes followed by the product extension) and Construction 12.19 (lines 7487–7491). The seeded sample does not fall in the changed passage (§5.1 is not in it); nothing of it was re-read.
- Cross-roadmap citations resolved: the 5 rows above, all read at this head.
- Automatic checks: all passed. Dependency check: "depcheck: 82 roadmaps, 323 edges, 0 problem(s)", no UPWARD or CYCLE line. Section check: "sections: 0 finding(s)".
- Elaboration: `lake env lean` on TauCetiRoadmap/NormResidueIsomorphism/Suggested.lean gives the one warning "declaration uses `sorry`"; the file is unchanged since `01a1800`.
- Pull request text, read against this head: six roadmap folders are added, as it says; the sections of UnstableMotivicHomotopyTheory it lists for this roadmap (§§0.2, 0.3, 1.1, 5.1, 5.2) are those of the *Needs:* line of §5.1; the mutual citations with NormVarietiesAndRostVarieties (its §§1.2, 1.4 use §§0.5, 1.1, 1.6, 3.2, 3.3, 5.2, 6.2, 6.4 here; §§3.2, 3.3, 6.2, 6.4, 7.1 here use its §§0.2, 0.3, 1.1, 1.2, 5.4) match both READMEs line by line; the consumers' citations of §§0.5 and 7.3–7.5 are present in ArithmeticKTheory, LogicAndDefinabilityInNumberTheoryPartII and QuadraticFormInvariantsPartII. Nothing contradicted, nothing about this folder left unstated.
- Changes outside the roadmap folders: the pull request's own fingerprint-change record only; no unit of this folder changes fingerprint against the base.
- Filed text: none found.

Overlap check: read MotivesAndAlgebraicCycles (main), KTheoryFiniteLocalFields (main and this head), QuadraticFormInvariantsPartII (this head) and MotivicHomotopyAndCobordismDictionary (open) as in the previous review; the change adds no object; nothing shared. The resolutions and the local model structure stay with UnstableMotivicHomotopyTheory.

Source independence: changed passages only; 2 passages compared with 1 source (HW), none shared (longest run 4 words); largest share HW; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headlines are Voevodsky's norm residue and Beilinson–Lichtenbaum theorems (Voevodsky 2003, 2011; Haesemeyer–Weibel 2019; Suslin–Voevodsky 2000; Geisser–Levine 2001). KTheoryFiniteLocalFields, ArithmeticKTheory and QuadraticFormInvariantsPartII use them for Quillen–Lichtenbaum statements and the Milnor conjecture on quadratic forms. Rests on the README's Downstream consumers and the HW Introduction.

Scope: mainstream mathematics — algebraic K-theory and motivic cohomology; headlines in Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019 (authors' version read) and Voevodsky, Ann. of Math. 174 (2011), 401–438 (venue from HW's bibliography; arXiv text read), which also states the new §5.3 as its Theorem 2.1; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- That the statements of §§4.2–4.4 taken from HW, who state them for simplicial Noetherian schemes, hold with terms that are infinite disjoint unions: Voevodsky's *Motives over simplicial schemes*, where that generality is set up, was not read; Voe11 uses it in that generality.
- The venue of Voevodsky, *Motivic Eilenberg–MacLane spaces* (Publ. Math. IHÉS 112 (2010), as the README gives it): only the arXiv text was read.

## Source issues

- none

## For the human reviewers

- none
