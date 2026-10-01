# Thesis Layout: PDA-Based Volatile Memristors
**Last updated**: 2026-06-29
**Status**: Revised Layout reflecting GTIIT results & writing structure

---

## Thesis Structure

| Section | Title | Status |
|---------|-------|--------|
| I/ | Introduction | Reframed (4 subsections) |
| II/ | Objectives | Aligned with contributions |
| III/ | Materials and Methods | Expanded (B1500A & XPS added) |
| IV/ | Results and Discussion | Restructured (6 subsections) |
| V/ | Conclusion and Perspectives | Summary-style |
| VI/ | Appendices | Updated (A: E-chem; B: Unstable; C: Pulsed; D: Spectroscopic) |
| VII/ | References | Expanded |

---

## I/ Introduction (~3-4 pages, 2 figures)

> **Goal**: Funnel from high-level computer architecture limitations down to PDA's redox-controlled volatile switching mechanism and our specific contributions.

### Sections
| Section | Title | Description |
|---------|-------|-------------|
| 1.1 | Motivation: neuromorphic computing and memristors | Von Neumann bottleneck, IMC, volatile vs. non-volatile memristors |
| 1.2 | Organic Materials for Memristive Switching | OMIECs, advantages, zwitterionic properties, mixed ionic-electronic transport |
| 1.3 | Literature Review: PDA-Based Memristors | Pure PDA vs. PDA-modified. Non-volatile vs. volatile devices. The Gap. |
| 1.4 | Our Approach and Contributions | pH-modulated oxidation control, 10⁶ endurance, C barrier, XPS validation |

### Figures for I/ Introduction
1. **Fig 1.1: PDA structure and device architecture**
   - (a) Catechol/semiquinone/quinone triad + PCET redox equation.
   - (b) Schematic cross-section of the Cu/C/PDA/ITO crossbar structure.
2. **Fig 1.2: Literature comparison table/chart** (optional)
   - Performance comparison of pure organic PDA memristors in literature vs. this work.

---

## II/ Objectives

Single paragraph matching our 4 core contributions:
1. Electrochemical optimization of PDA oxidation states (catechol vs. quinone) via pH-modulated chronoamperometry.
2. Fabrication of Cu/C/PDA/ITO crossbar devices using photolithographic ITO and e-beam PVD with carbon barrier interlayers.
3. Characterization of pulsed endurance (up to 10⁶ cycles) and short-term synaptic plasticity (STP-decay) dynamics using Keysight B1500A.
4. Investigation of chemical states (C 1s/O 1s Voigt deconvolution) to correlate quinone state stabilization with volatile switching performance.

---

## III/ Materials and Methods

### Sectionsprintprint
| Section | Title |
|---------|-------|
| 3.1 | Materials |
| 3.2 | Sample Preparation (electropolymerization and pH-doping) |
| 3.3 | Physical Vapor Deposition (e-beam carbon barrier and copper contact) |
| 3.4 | DC Electrical Characterization |
| 3.5 | Pulse Characterization (Keysight B1500A WGFMU setup & batch protocol) |
| 3.6 | X-ray Photoelectron Spectroscopy (XPS deconvolution details) |
| 3.7 | Raman Spectroscopy |
| 3.8 | Atomic Force Microscopy |
| 3.9 | UV-Vis Spectroscopy |

*Note: LabVIEW Measurement Platform details are moved to Appendix A.*

---

## IV/ Results and Discussion

### Sections
| Section | Title | Key Figures | Key Narrative |
|---------|-------|-------------|---------------|
| 4.1 | Electrochemical and Spectroscopic Validation | Fig 4.1: CV on ITO & CA doping; Fig 4.3: XPS & Raman | CV growth, CA redox control, Raman & XPS bond conversion validation |
| 4.2 | Device Fabrication and Morphological Characterization | Fig 4.2: OM crossbar layout & AFM topography/thickness | Carbon/Cu contact deposition, crossbar area verification, AFM height profile |
| 4.3 | DC Resistive Switching Characteristics | Fig 4.4: 600-cycle stable DC loop (Cu/C/PDA(q)/ITO) | Bipolar sweeps, asymmetry analysis, SCLC conduction, unstable configs |
| 4.4 | Pulsed Electrical Characterization | Fig 4.5: 10⁶ cycles; Fig 4.6/4.7: Edge dynamics & potentiation | Pulsed endurance, WGFMU relaxation step, capacitive displacement, potentiation |
| 4.5 | Proposed Switching Mechanism | Fig 4.8: Hybrid switching model | Cu nanoparticle dynamics through Carbon barrier defects, Gibbs-Thomson relaxation |
| 4.6 | (Merged into 4.1–4.5) | - | - |

---

## V/ Conclusion and Perspectives

> **Goal**: Single cohesive summary of achievements and future outlook.

- Achievements: interface control (roughness), oxidation-state stability (quinone), custom pulse characterization, 10⁶ cycles endurance.
- Literature context: Comparison with bulk-limited models and lower endurance organic devices.
- Perspectives: Conduction modeling (Schottky/Poole-Frenkel), scaling, bio-interfacing.

---

## VI/ Appendices

| Appendix | Title | Contents |
|----------|-------|----------|
| A | Electrochemical Optimization | CV pH-investigation curves (GCE), CA transients (matrix), and EIS Nyquist sweeps |
| B | Unstable Device Configurations | Full DC I-V curves of unoptimized stacks (Cu/C/PDA(n), Cu/Ta/PDA(n/q)) |
| C | Pulsed Relaxation Dynamics | Transient current decay relaxation curves |
| D | Spectroscopic Characterization | Raman overlay and UV-Vis absorption spectra |

---

## VII/ References

Harvard alphabetical system per AMSN guidelines.
