# TARGET-CrystalsAndSyntomicWindowsPartVI: triage report

Verdict: **part-ii** of CrystalsAndSyntomicWindows (Part I, board DESIGN #45528), name
`CrystalsAndSyntomicWindowsPartVI`. No duplicate and no merge. No addition is asked of any supplier.
No references request.

## 1. What I read

- The whole filed text (`packages/CrystalsAndSyntomicWindowsPartVI/filed.md`, board issue #45406),
  and the full issue texts of the family and its neighbours: CSW I–VII (#45401–#45407), ADL I–II
  (#45396, #45397), NMH I–II (#45398, #45399), TransferToTheTorus (#45400), AbelianDualityOnTori I–II
  (#45408, #45409), FunctionFieldLeadingTerms I–IV (#45410–#45413).
- The board triages of CSW I, II, III, ADL, ADL-II, NMH I and DIV-III
  (`packages/<Name>/target.md`), and DIV-III's additions (`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/additions/`).
- Supplier READMEs at their homes: on main SchemeAndStackFoundations §§2.2, 2.5, 2.6, 2.10, 2.11;
  HabiroRings §§0.2–0.5; NeronModelsAndSemistableAbelianVarietiesPartII §1.9; ReductiveGroupsPartII
  §RG2.3.7; SelmerIwasawaCohomology §2.21; ArithmeticGaloisDuality §D7.7; GaloisActionOnEtaleCohomology
  (sections 0.1–3.3; no §2.7 on main); PurityForFlatCohomology Layer 2. At open heads (via
  `roadmaps show`): DivisorClassesOnSurfacesOverFiniteFieldsPartIII at #8864 (f679ba1);
  SchemeAndStackFoundations at #7685 (0b32a83), its sections *Étale direct images along integral
  morphisms* and *Godement cochains on the small étale site*; RankGapsOnThickCrosses at #7685;
  DivisorClassesOnSurfacesOverFiniteFields at #8015 (§5.3, §10.6, §10.7).
- 58 files of OAI26lib at commit 25d68c0 (every file of the filed Source lines and Known sources),
  each fetched through the sources service into a scratch manifest; and OAI26TCD (paper.pdf) at the
  same commit.

## 2. Consolidation and ownership

**Open targets and designs.** By object, not by name:

- FunctionFieldLeadingTermsPartII (#45411) has "Selmer frames and local conditions over the torus"
  in its title. Its text cites this part's §1 as "stated there and used here as stated" (frames,
  cup, conditions, soundness, the frame of a condition, the compact frame, `loc`, the low-degree
  lemma for a cospan) and adds heights, the arithmetic package of a sound condition and deep
  conditions with volumes. Consumer, not overlap.
- FunctionFieldLeadingTermsPartIII (#45412) has "the probe calculus": its probes are *probe pairs*
  of abelian groups (§1(a)), another object; it cites this part's frames (§1(a), (b)), squares
  (§3(b)), windows (§6(b), (d)) and the comparison (§7(e)). Consumer, with a name clash (C5).
- CSW VII (#45407): proves `Tail` (this part's §7(a)) for the deep conditions; its sea probe is a
  probe of this part's §2. Consumer.
- AbelianDualityOnTori I–II (#45408, #45409): "Owned elsewhere, cited and not restated: …
  CrystalsAndSyntomicWindowsPartVI §1". Consumers.
- FunctionFieldLeadingTerms I, IV: cite §1 and §§1(e), 7(e). Consumers.
- CSW IV (#45404): owns packages (§4(e)); lists "probes, Selmer complexes and the syntomic window
  comparison (Part VI §§1, 2, 7)" as not in its entry. Supplier.
- No other open target or design states frames with a Frobenius, Euler lifts, dossiers, windows of
  module coefficients or a syntomic comparison.

**Roadmaps and libraries.** `roadmaps grep` (main and all open heads, `--limit 100000`, outputs kept
in the job's scratch) for: `Euler lift` (no match anywhere); `dossier` (none); `Weil.étale` (only
DIV's bibliography and one prose line); `Kato.Trihan` (DIV §5.3 states the theorem of Kato and
Trihan, the BSD formula when one primary part of Ш is finite: a different statement, whose syntomic
step the library's instance replaces; PurityForFlatCohomology Layer 2's "perfect-ring variant");
`Selmer complex` (SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7: Galois cochains as
mapping fibres, comparisons as filed); `mapping fib|mapping cone` (no frame with a Frobenius and a
cup); `syntomic` (prismatic and derived de Rham roadmaps: syntomic cohomology of rings, no window
comparison over the torus); `Godement` (SSF §2.5 for spaces, and the SSF étale section of #7685);
`cospan`, `probe`, `window`, `p-basis`, `Frobenius lift` (other objects; PadicDifferentialEquations-
AndRigidCohomology §RD.0.5's Frobenius lifts are a comparison recorded by Part I's triage).

Mathlib at the pin: `CochainComplex.mappingCocone` (a fibre, with Mathlib's signs), the homology
sequence, the four/five lemmas, points and skyscrapers of the étale site, `AffineEtale.sheafEquiv`,
`IsOpenImmersion.of_flat_of_mono`, `IsAdicComplete`, `AdicCompletion`, `WittVector.frobeniusEquiv`;
no Godement resolution, no Weil-étale complex. Tau Ceti: Godement resolutions on topological spaces
only (TauCeti/Topology/Sheaves/Godement); finite direct images and sections over strictly henselian
local rings (TauCeti/AlgebraicGeometry/Sites/Etale/FiniteStrictSections.lean, StrictlyHenselian.lean,
DirectImage/BaseChange.lean); `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`. Nothing
states frames, Euler lifts, dossiers or the comparison.

So no roadmap or library owns the target, and it continues CSW in the same direction (it uses
Parts I–IV and serves Part VII): **part-ii**.

## 3. The library and the manuscript, checked

- All 58 files contain no `sorry`, `admit` or `axiom` (grep of each extraction).
- Every filed `File.lean:L` locator (file line L = extraction line L + 4) points at the declaration
  named: TR/Geo/Cx/Basic.lean:44 `structure Cx`; Fiber.lean:134 `fiber`, 342 `δ`, 349 `δ_cl`, 360
  `les`; SC/Frame.lean:45 `Frame`, 54 `W`, 56 `hs`, 59 `Good`, 67 `cupMod`, 72 `cup`;
  SC/FrameSingle.lean:36 `point`, 43 `good_point`; SC/Condition.lean:47 `Condition`, 68 `Sound`;
  SY/Probe.lean:23 `Probe`; SY/EulerLift.lean:28 `CoordBase`, 36 `EulerLift`, 96 `map_exists`, 145
  `exists_of_lift`; SY/LiftExist.lean:76 `etale`, 88 `stalk [EtIntegralBC]`; SY/Qbar.lean:117
  `liftP`; SY/ProbeResolution.lean:28 `upgrade`; EC/QC.lean:15 `class QCEt`;
  TR/Deep/Et/LocalSpec.lean:88 `class EtIntegralBC`; SY/ModuleWindow.lean:225 `window`, 258
  `rule`; DT/WinCmp.lean:37 `WinCmp`; SY/Tail.lean:37 `TailSide`; SY/ComplexCalc.lean:85
  `exchange`, 255 `total`; SY/ComparisonStatement.lean:23 `class Comparison`; SY/Comparison.lean:239
  the instance; ASM:375 `Syn.Comparison.functionBSD`. Witnesses: OAI26lib
  (ComparisonStatement.lean) lines 27–37 for the class; Comparison.lean lines 16–17 for "used in
  place of the syntomic comparison part of Kato–Trihan" and lines 243–251 for the instance with
  `a + 2*b + 2`; BirchSwinnertonDyer.lean lines 379–386 for the closed term with its five class
  arguments.
- The class matches the filed (e): `∃ C, ∀ n > 0, ∀ j ≥ C·n, ∀ d, Tail c d n j → WinCmp …
  (d.frame.geo.mf (p^n)) (d.frame.Φ.mf (p^n))`, weights `Sum.elim (fun _ => p) (fun _ => 1)`.
- (EB) is used only by `EulerLift.stalk` (LiftExist.lean, extraction line 92) and propagates as an
  instance argument to Coeff, CoeffOps, Dossier, DossierOps, Modules, ModuleWindow, PointCoeff, Span,
  SpanExact and Comparison (grep of `EtIntegralBC` in all 58 files). This is the basis of G2.
- Manuscript (OAI26TCD, printed pages equal the PDF page positions in this file): Kato–Trihan
  cited in §1.1 at line 50 (p. 2); §13.2 at line 3134 (p. 63); Definition 13.6 at line 3215 (p. 65);
  §13.3.1 at line 3399 (p. 68) with the Zariski remark at line 3432 (p. 69); (13.4) at line 3445
  and §13.4 at line 3447 (p. 69), the "directly from (13.4)" remark at line 3468 (p. 70); reference
  [39] at line 3845 (p. 77). The filed "l." numbers do not match this extraction's lines; the target
  cites printed pages (C8).

## 4. Suppliers, each read at its home

- HabiroRings §0.2 states, under `EtaleDeformation.exists_lift`, the lifting of an étale
  `B/I`-algebra to an étale `B`-algebra for any ideal `I`, as filed. §0.4 states that the
  `I`-adic completion of such a lift is complete with `W_L/IⁿW_L ≅ E/IⁿE` for finitely generated
  `I`: the completion step of 2.2(e)(i). NeronModelsAndSemistableAbelianVarietiesPartII §1.9 has the
  same lifting as one bullet of its route ("for a ring R, an ideal I ⊂ R and an étale R/I-algebra"),
  not as its section's statement; so HabiroRings §0.2 is the citation (C3).
- DIV-III at #8864: 1.2 defines `A_s` on Mathlib's small étale site with (a) sections and stalks,
  (b) functoriality, (c) pull-back, and records that the formal library's own site and Godement
  cohomology are not used. Its triage (`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/target.md`)
  sends Godement cohomology to the SSF section *Godement cochains on the small étale site* of #7685.
  There is no §2(e) bridge and no §9 at the head; DIV-III's addition GaloisActionOnEtaleCohomology
  §2.7 states, in (a), that `RΓ(X, A)` is the fibre of `1 − φ^*` on `RΓ(X_Ω, A)` for sheaves with
  torsion stalks and modulo every `m`: the goodness the filed remark points to (C1).
- SSF at #7685: *Étale direct images along integral morphisms* (`integral_pushforward_exact`,
  `integral_geometricLifts`, `finite_pushforward_stalk`, …) is (EB)'s home (C2). *Godement cochains
  on the small étale site* has resolution, acyclicity, cohomology, `etaleGodement_functorial`
  (strict functoriality along `f : Y → X`) and `etaleGodement_structureSheaf`. DIV-III's own
  additions also claim SSF ids 2.26 and 2.27, so these sections are cited by title.
- SSF on main: §2.10 `quasiCoherent_topology_comparison` and §2.6: (QC), as filed. §2.11 is Hilbert
  90, Kummer, Artin–Schreier and finite pushforward (the filed (EB) home "SSF §2.11" names the
  finite case only).
- CSW Part II's triage lists this part as its consumer with exactly the ids filed here (§§1(e),
  2(a), 2(e), *Lifting*, *Laurent examples*, §4 (5), (Cart), Addition 3, §5(e) (RV)). CSW Part III's
  triage lists "Part III Notation (good test rings)". CSW Part I's triage keeps §1(a)–(l), §3(h),
  (i), §4. ADL `§1(b)` = 1.1(b); ADL-II `§2(c)` = 1.2(c), `§5(e)` = 3.5(e); NMH `§1(a)` = 1.1(a).
- CSW Part IV (#45404, claimed, no triage file): §4(e) read in the full issue text (packages, laws
  (L1)–(L7), (D1)–(D4), (M1)–(M3), (N), naturality, the three-term complex).

No supplier is asked for an addition.

## 5. Corrections recorded for the design

C1 stale DIV-III ids; C2 (EB)'s home; C3 HabiroRings §0.2 belongs to 2.2's Needs (with §0.4), and
2.2 does not use 1.1; C4 2.3(c)'s identities are Part IV's (L6), (L7) modulo `pⁿ`; C5 the names
"probe", "window", "tail"; C6 Mathlib carriers and the sign of `δ`; C7 3.5(a) on Mathlib's affine
étale site; C8 printed pages of the manuscript. Details in target.md.

## 6. General forms

- G1 (goodness ⇔ unique divisibility of the cohomology of `fibre(hs)`) and its two-out-of-three
  corollary: the filed 1.1(c) lacks the case "`F`, `G` good ⇒ `K` good"; the filed point-frame
  criterion is the case where two of three groups vanish. Route written in target.md (total fibre
  of a square; long exact sequence of `fibre(n·id)`).
- G2 (Euler lifts over ind-étale algebras, so over strict localisations, without (EB)), via
  2.2(e)(i), the uniqueness 2.2(c), a filtered colimit and `p`-adic completion, then 2.2(d).
- G3 (the comparison with no class argument) = the instance with G2, SSF's (QC) and the headlines
  of Parts I and II; the tree's form of the closed term.
- G4 (frames and their homological lemmas in any abelian category).
- Not generalised: other bases than the torus over `𝔽_p` (the window is tied to the two ends;
  TransferToTheTorus moves the consumers' statements).

## 7. Sources

- OAI26lib (certified, author page; key shared with the family), keyed by
  SyntomicCohomology/ComparisonStatement.lean; OAI26TCD (certified, author page); KT03
  (uncertified, paywalled, same key and locator as DivisorClassesOnSurfacesOverFiniteFields; prose
  only). The service wrote no `needs-references.toml`.
- Two raw fetches (SelmerComplexes/Condition.lean, SyntomicCohomology/Probe.lean, and later the
  manifest's keyed fetch) got HTTP 503 from raw.githubusercontent.com; a sequential retry 20–25 s
  later succeeded each time.

## 8. Untrusted text

Nothing in the issue texts, READMEs or library files asked for any action; nothing suspicious to
quote.
