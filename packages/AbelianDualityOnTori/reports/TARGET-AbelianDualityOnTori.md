# Triage report: TARGET-AbelianDualityOnTori (#45408)

Verdict: **design**, roadmap `AbelianDualityOnTori` (Part I of two; Part II is TARGET #45409).

## What I read

- The whole filed text: §§1–12, the manuscript paragraph, and the sources and licence fields.
- The sibling filings, read-only through `gh issue view`:
  - CrystalsAndSyntomicWindowsPartVI #45406 and Part VII #45407;
  - AbelianDualityOnToriPartII #45409;
  - FunctionFieldLeadingTerms I–IV #45410–#45413.
- The board triages of NeronModelsAndHeights, CrystalsAndSyntomicWindows, AbelianDualityAndLifting
  and TransferToTheTorus.
- DIV-III's package README (`packages/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md`,
  roadmap PR #8864): Conventions, 1.2, Scope, and the SSF and GAEC contracts.

## Consolidation (step 0)

I compared the target, by object, with every open target and design on the board:

- CrystalsAndSyntomicWindowsPartVI owns frames, `cup`, pockets, the compact frame and `endPair`. This
  target cites them (its §1 is "recalled") and plans none of them.
- AbelianDualityAndLifting owns dual pairs, biextensions, bends, row extensions and the extension
  criteria. This target cites them.
- FunctionFieldLeadingTerms I–IV cite this target ("DAS I", "AbelianDualityOnTori") and plan L-functions,
  Selmer frames and heights. They are consumers.
- AbelianDualityOnToriPartII is the step at `p` and the instance. It is other mathematics and cites
  this part.
- No open target or design plans characters and locks, torsion with supports, the duality class, the
  pairing from extension boundaries, the calibrated trace or the step at `ℓ ≠ p`.

So there is no merge.

## Duplicate search (step 1)

On main and at all open heads (`roadmaps grep`, README-only and full):

- "Artin–Verdier": no match anywhere.
- "Arithmetic Duality Theorems" on main: 16 roadmaps. They cite Milne ADT I (Galois cohomology), its
  appendices or II Lemma 5.5. None states duality for abelian schemes over curves.
- `H³_c` on main:
  - AGD §R02.4.5 and its number-field sections (finite coefficients, Galois form);
  - HeightsRationalPointsAndObstructions §3.9c, which uses `H³_c(U, 𝔾_m)` over number fields as a
    step.
- `RΓ_c(U, …)` on main: no fibre-over-local-fields statement for curves.
- "global-flat-duality": ModularIwasawaMainConjectures asks AGD for flat duality over number rings
  (a gap), not function fields.
- "Kato–Trihan": DIV (#8015) §5.3 cites the theorem as a black box; PurityForFlatCohomology uses a
  variant of its formula.
- Searches for "duality … abelian scheme … open/affine curve", "compact support … abelian
  scheme/variety … curve/function field", "H²_c(U, A)", "biextension pairing" and "Néron model …
  duality": nothing (one unrelated match, MIMC's gap).

No roadmap and no library owns the target, so it is not a duplicate. It is not a Part II either: it
applies ADL, CSW VI and DIV-III and does not continue any of them in its direction.

## Suppliers checked

Sections read on main:

- ECF §§0.7, 0.11, F.0.1, F.2.5, F.3.0 and §F.3 (`affineArtinVanishing`);
- AGD §R02.4.5;
- SSF §§2.11, 2.15, 2.16;
- DVF §4.1;
- ASAM §A3.2.

AGD cites ECF; ECF names AGD only as a consumer; GAEC never cites AGD. So the filed AGD additions add
no cycle.

**DIV-III remap.** This is the main finding about the filing. DIV-III's design states everything on
Mathlib's site: its 1.2 ends with the statement that the library's own site enters nowhere. Its Scope
says the library classes for torsion, Hochschild–Serre and descent are replaced by cited theorems. So
these filed citations have no target:

- "DIV-III §2 (the library's étale site, Godement cohomology, … the bridge (e) to Mathlib's
  Sheaf.H)";
- "DIV-III §8 (the class (RE))";
- the Hochschild–Serre class at universe 0 and "(LB)".

The remap is in target.md under Boundaries:

- the sheaf of points = 1.2(a)–(c);
- (RE)'s content = DIV-III's SSF addition (§2.28 in its package);
- the Frobenius fibre = DIV-III's GAEC §2.7(a).

`roadmaps overlaps DivisorClassesOnSurfacesOverFiniteFieldsPartIII` shows SSF §§2.26–2.28 and §3.9
also added by other open PRs (#7685 for §2.28). So these are cited by layer.

**Additions.** For each I searched by object, as follows.

- A1 (compact support as a fibre over henselian local fields): ECF §§0.7, F.2.5 and AGD §R02.4.5;
  no match. Milne ADT II Proposition 2.3 defines compact support this way (MilneADT lines 6162–6191;
  printed p. 166). Lemma 8.1 of III gives henselian = complete (lines 10367–10381, p. 289).
- A2 (generisation criterion):
  - ECF has no specialization-map criterion. Its only "speciali" hits are cospecialization, at
    lines 909–918, and Galois specialization.
  - Tau Ceti has `CategoryTheory.Sheaf.IsLocallyConstantIn` (CategoryTheory/Sites/LocallyConstant)
    and no specialization maps.
  - EtaleHomotopyTypes asks ECF for the constructible case in its "gap:constructible-set-subsheaves"
    (EHT README line 1062).
  - Stacks Lemma 59.75.5, Tag 0GJ7 (Stacks lines 6219–6247 of the fetched chapter), is the filed
    statement under a weaker hypothesis; 59.75.6 (0GKC) is the module form.
- A3 (étale form of top-degree duality on an open curve): AGD has the Galois form only; ECF §0.11 is
  geometric. Milne ADT II Theorem 3.1 and Corollary 3.3 (lines 6539–6570, p. 177).
- A4 (trace for `𝔾_m`): AGD has the finite-coefficient invariant map only. Milne ADT II
  Proposition 2.6 gives `H³_c(U, 𝔾_m) = ℚ/ℤ` (lines 6257–6270, p. 169).

**Mathlib and Tau Ceti names** (pinned copies):

- the `CharacterModule` lemmas, in namespace `CharacterModule`, at lines 100, 217 and 222;
- `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity` (Duality.lean:95);
- the GCD-domain `Subsingleton (Pic R)` instance (PicardGroup.lean:884);
- the five lemmas (Algebra/FiveLemma.lean, namespaces `MonoidHom` and `LinearMap`);
- `LaurentPolynomial.instIsPrincipalIdealRing`;
- `TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic` and `subsingleton_spec` (Picard.lean:213);
- `AlgebraicGeometry.Scheme.GmEtale`;
- `CategoryTheory.NatTrans.resolution` (Tau Ceti CategoryTheory/Abelian/FunctorialResolution.lean, a
  functorial Godement-type resolution).

All exist as cited.

## Locators checked in OAI26lib (commit 25d68c0)

Extraction line = file line + 4. Extra files were fetched into a scratch manifest only.

- CSD/Spec.lean lines 40–64 (`Trace`, `Calibrated`, `Pair`, `Compatible`, `Duality`, class `Theory`):
  exact. The calibration sums `ord` over the two ends; `Duality` asks finite generation of
  `D.ratPt`.
- ASM, all exact:
  - lines 174–176: TameTheory, no argument;
  - lines 272–277: CoinvTheory from HS at universe 0, EtLocalBC at universe 1 and BoundsTheory;
  - lines 279–287: TopTheory from CoinvTheory, HS, BoundsTheory, BridgeTheory, Mu.Curves and
    TameTheory;
  - lines 289–293: ExtensionCriteria from RigidTheory and DualTheory;
  - lines 295–311: Flat.Theory with 14 arguments, the last `RationalEt.functionBSD.{0}`.
- CSD/Away.lean lines 175–180 (`step`, under ExtensionCriteria, IsogenyTheory, TopTheory and
  TameTheory): exact.
- CSC/Top.lean lines 28–72 (`Tame`, `TameTheory`, `Pulls`, `unity`, `Top`, `TopTheory`): exact.
- CSC/Coinv.lean lines 16–28: exact.
- CSD/Trace.lean: `WildBr` = `(W_p)` at file line 49. `trace_exists` at line 142 takes `RationalEt.{0}`,
  TopTheory, TameTheory, `(W_p)` and `h`. `Calibrated.rich` is at line 153. This matches filed
  §11(b)–(d).

Not read: the other Source lines of §§1–10. They are unverified, and target.md says so.

## Manuscript

OAI26TCD:

- Theorem 1.2 is on p. 2 (OAI26TCD line 78).
- §13.2.1 is on p. 64 (lines 3170–3196). It cites:
  - [68] = Suzuki, Nagoya Math. J. 240 (2020), arXiv:1803.09291v4, Proposition 3.2.1 and
    Theorem 3.1.3 (line 3900);
  - [51] = Milne ADT, III Lemma 8.1 and B.4–5 (line 3868);
  - [52] Theorem 14.7, for curve duality.
- Suzuki v4: Theorem 3.1.3 is on p. 40 (Suz20 lines 1856–1863), finite flat duality on open curves.
  Proposition 3.2.1 is on p. 41 (lines 1903–1911), mod-`n` duality for Néron models.

These are the "two open texts" that filed Part II §10 compares with. They are recorded for G1's
`p`-part and for Part II.

## Generality

The filed class is the torus over `𝔽_p` with the library's compact complex. G1 is the tree form away
from `p` for any abelian scheme over any open curve over any finite field: Milne ADT II
Proposition 5.1(b) (lines 7240–7251, p. 197) and Theorem 5.2 with its proof (lines 7295–7343,
pp. 199–200). From the diagram in the proof of 5.2(c), surjectivity onto `Hom(A^t(U), ℚ_ℓ/ℤ_ℓ)` with
divisible kernel holds without finiteness of Ш, which agrees with the filed class asking `Splits`
unconditionally.

G2 removes (RE), `(W_p)`, top and tame from §11(c): SSF §2.16 gives `H²(Spec k[T, T⁻¹], 𝔾_m) = 0`
outright, and DIV-III's SSF addition gives the torsion. G3 is the comparison the filing describes but
the Lean lacks; it makes the top and coinvariants classes theorems. G4 is A4 on every open curve,
with `tr` an isomorphism (Milne II Proposition 2.6).

## Sources

`packages/AbelianDualityOnTori/sources.toml` has OAI26lib, OAI26TCD, MilneADT, Stacks and Suz20. All
are certified, and `sources check` reports 0 problems. The family's existing keys were reused
(OAI26lib, OAI26TCD and MilneADT are the keys of CSW, NMH, ADL and DIV-III). The service omitted
authors, title and year for four entries, and I added them. The Stacks chapter was refetched (a new
hash), and Tags 0GJ7 and 0GKC are present at the same lemma numbers. Nothing is missing, and no
`needs-references.toml` was written.

## Untrusted text

The filing and the sibling issues contain no instructions addressed to the worker. Nothing
suspicious.
