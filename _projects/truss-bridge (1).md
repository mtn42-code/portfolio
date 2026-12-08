---
layout: project
title: Lightweight Pedestrian Truss Bridge Design
description: A 12 m aluminum pedestrian bridge developed through hand analysis, virtual work, and constrained MATLAB mass optimization.
technologies:
  - MATLAB
  - Statics
  - Mechanics of Materials
  - Structural Optimization
featured: false
image: /assets/images/final-elevation.svg
imagealt: Dimensioned four-panel variable-depth Pratt truss with a 12 m span, 3 m central height, and tension and compression members identified by color.
---

## Executive Summary

For my ENGRD 2020 statics portfolio project, I developed a lightweight pedestrian bridge spanning 12 m and carrying a uniformly distributed 30 kN pedestrian load. My initial design was an eight-panel variable-height Camelback truss. After analyzing its member forces, identifying zero-force members, and investigating cross-sectional sizing, I moved toward a simpler four-panel variable-depth Pratt-type truss. I then formulated an optimization problem in MATLAB to minimize mass while accounting for strength, global deflection, local lower-chord bending, self-weight, and dimensional restrictions.

The final iteration consists of two aluminum 6061-T6 trusses, three square aluminum transverse members, and a solid Black Locust deck. The results below describe the simplified academic model, not a construction-ready bridge.

| Result | Value |
|---|---:|
| Mass of both longitudinal trusses | 38.754 kg |
| Total modeled bridge mass | **188.790 kg** |
| Midspan joint deflection (reconstructed) | 14.50 mm |
| Inner-panel midpoint deflection (reconstructed) | 25.00 mm |
| Minimum reported normal-stress yielding factor of safety | 4.276 |
| Pedestrian load / total bridge weight | 16.2 : 1 |
| Euler buckling factor of safety, end posts (additional screening) | 0.046; fails |

The mass and stress results are taken from my MATLAB output. The deflection values and Euler screening are reconstructed from the reported section dimensions and equations; the latter demonstrates why the final optimization cannot be treated as a complete safety verification.

## Design Objectives and Requirements

The objective was to minimize the material required to span a 12 m gap while maintaining a rigid, symmetric, pin-jointed structure with adequate strength and limited vertical deflection.

| Requirement | Specification |
|---|---|
| Span | 12 m |
| Truss height | 2–3 m nominal design envelope |
| Bridge width | 2 m, two longitudinal trusses |
| Pedestrian loading | 30 kN total, 15 kN per truss |
| Factor of safety | At least 2 against yielding and buckling in a complete design |
| Vertical deflection | No more than 25 mm |
| Supports | Pin at A, roller at H in the final design |
| Members | Straight, pin-connected, symmetric geometry |
| Self-weight | Included in final model |

**Design assumptions:** I used planar, first-order truss equilibrium, ideal pins, linear elastic material behavior, and symmetric load sharing. Pedestrian loading was converted into equivalent joint forces. For the final optimization, all structural dead weight was redistributed uniformly along the lower chords. Crossbeams and decking were sized separately and their masses held constant. Buckling was explored in the initial design but excluded from the final optimization; this is a limitation, not a demonstrated satisfaction of the buckling requirement.

## Concept Selection

My initial choice was between the Warren and Pratt families of trusses. The Warren layout uses triangular panels with relatively few members, but some diagonals carry compression. I investigated a variable-height Camelback configuration because a deeper truss near midspan can reduce chord forces where the equivalent global bending moment is greatest.

![Warren, Camelback and final Pratt-type layouts]({{ '/assets/images/concept-evolution.svg' | relative_url }})

*Figure 1. Digitized concept evolution. Red indicates compression, blue tension, and dashed gray zero-force members in the Camelback load case. Warren is shown as an unsolved geometric concept.*

| Concept | Panels | Members per truss | Design consideration |
|---|---:|---:|---|
| Warren | 6 | 23 | Simpler triangular web; compression diagonals require stability checks |
| Variable-height Camelback | 8 | 29 | Shorter panels, deeper center, but five zero-force members under the reference load |
| Variable-depth Pratt-type | 4 | 13 | Fewer members and joints; longer compression members require particular attention to buckling |

Zero-force members are not inherently unnecessary: they can preserve stability and carry load in other load cases. My redesign changed the geometry and connectivity rather than simply deleting these members. The final layout retains the necessary triangulation.

## Design Approach

I first used the method of joints to determine axial forces under the pedestrian load, then grouped symmetric members and established section properties. I used the unit-load method to express deflection in terms of the member areas, and formulated the mass minimization problem around those expressions.

**Objective:** minimize total bridge mass, including the fixed mass of the deck and transverse members.

**Design variables:** truss geometry, member section type, and ultimately 18 cross-sectional dimensions distributed across seven symmetric groups.

**Analysis sequence:**

1. Select geometry and establish support reactions.
2. Solve member forces using equilibrium.
3. Select material and section families; derive minimum strength-based areas.
4. Express self-weight as a function of the section areas.
5. Apply the unit-load method for axial displacement and local bending.
6. Minimize mass with MATLAB `fmincon` using sequential quadratic programming (SQP).
7. Inspect the resulting geometry, refine dimensional constraints, and report the remaining failure modes.

The final MATLAB script is available [here]({{ '/Pratt_Truss_Optimization.m' | relative_url }}).

## Design Iterations

### Iteration 1: Variable-height Camelback

The initial truss had eight 1.5 m panels and a top chord rising from 1.5 m at the first interior joints to 2.0 m and then 2.5 m at the central region. Its 16 joints and 29 members satisfy the planar determinacy count, with three support reactions. The geometry was intended to follow the general shape of the global bending moment diagram.

Under the 15 kN load on one truss, the support reactions were 7.5 kN each. The end posts carried approximately 9.281 kN in compression, while the central lower chord carried 8.438 kN in tension. Five members (DE, DG, HI, KL and LM) carried zero axial force in this load case. I retained them in that model and considered the implications of their mass and structural role.

| Members | Length per member (m) | Pedestrian axial force (kN) |
|---|---:|---:|
| AB, NP | 2.121 | −9.281 |
| BD, DF, JL, LN | 1.581 | −8.894 |
| FH, HJ | 1.500 | −9.000 |
| AC, CE, MO, OP | 1.500 | +6.563 |
| EG, GI, IK, KM | 1.500 | +8.438 |
| BC, NO | 1.500 | +1.875 |
| FG, JK | 2.500 | +1.875 |
| DE, LM | 2.000 | 0 |
| HI | 2.500 | 0 |
| BE, MN | 2.121 | +2.652 |
| DG, KL | 2.500 | 0 |
| FI, IJ | 2.915 | +1.093 |

I initially selected hollow circular compression members, I-beam lower chords, and rectangular vertical and diagonal members. My hand calculations investigated axial yielding, Euler buckling, and member self-weight bending. For example, with a pin-ended 2.121 m end post, the required inertia for a buckling factor of safety of 2 is about 123,000 mm⁴ using E = 69 GPa. I also explored changing the central height and grouping the web sections; no verified final mass for those trials is available in my supplied notes.

### Iteration 2: Simplifying to four panels

I reduced the layout from 29 to 13 members per truss, a 55% reduction in member count. This reduced total centerline length from approximately 55.14 m to 41.70 m per truss. The initial four-panel geometry used 2.25 m outer verticals and a 3 m center height. Under the reference pedestrian load its two diagonals carried zero force.

Increasing the outer verticals to 2.5 m reduced the end-post compression from 9.375 to 8.787 kN and the lower-chord tension from 7.5 to 6.75 kN, while bringing the two diagonals into tension. The sum of absolute member force multiplied by length, a strength-only material proxy, fell from 236.25 to 229.75 kN·m. This justified the revised geometry for the simplified strength model, though it does not establish superiority when buckling is included.

| Four-panel geometry | Outer height | End-post compression | Lower-chord tension | Diagonal tension |
|---|---:|---:|---:|---:|
| Initial | 2.25 m | 9.375 kN | 7.500 kN | 0 |
| Revised | 2.50 m | 8.787 kN | 6.750 kN | 0.976 kN |

### Iteration 3: Cross-sectional selection and deflection

I selected hollow circular sections for the upper chord, verticals and diagonals, and I-beams for the lower chord. The lower chord must carry axial tension and local transverse bending. Its strong-axis moment of inertia therefore matters in addition to its area. The original unconstrained area optimization showed why strength and deflection constraints alone do not ensure realistic cross sections: it could reconstruct a nearly 498 mm tall inner I-beam with a flange only 0.23 mm wide after including fixed component mass.

### Iteration 4: Adding crossbeams and decking

Three 2 m long transverse aluminum bars connect the corresponding upper joints B, D and F. I sized these as solid square axial members for a nominal 8.787 kN design force and a yielding factor of safety of 3. The decking spans transversely across the full 2 m width and is supported continuously by the lower chords. I selected solid Black Locust wood because its low density and relatively high bending strength make it attractive for a weight-sensitive deck.

The component masses were calculated independently and introduced into MATLAB as a fixed 150.036 kg. Their strength-only sizing does not verify their stiffness, stability, or connections.

### Iteration 5: Geometric constraints and final optimization

I replaced the area-only optimization with direct optimization of 18 section dimensions. Bounds on tube diameter and thickness, I-beam height and width, and section proportions eliminated the unrealistic tall and narrow profiles. The resulting truss mass was 38.754 kg, with a total bridge mass of 188.790 kg. These are continuous optimized dimensions rather than confirmed stock sizes.

## Final Design

![Dimensioned final Pratt truss elevation]({{ '/assets/images/final-elevation.svg' | relative_url }})

*Figure 2. Final truss centerline geometry. Member thicknesses are schematic; section dimensions are specified below.*

![Bridge assembly with three upper transverse bars and wooden deck]({{ '/assets/images/assembly.svg' | relative_url }})

*Figure 3. Conceptual assembly of the two trusses spaced 2 m apart. The transverse bars connect B–B′, D–D′ and F–F′. Decking is supported by the lower chords; connections are not modeled.*

The final truss has eight joints and thirteen members (13 + 3 = 2 × 8). The lower joints A, C, E, G and H occur at x = 0, 3, 6, 9 and 12 m. Upper joints B and F are 2.5 m above the deck; D is 3 m above it.

**Member schedule (one truss):** All members are nominal aluminum 6061-T6. CHS sizes are outside diameter × wall thickness; I-beam sizes are flange width × height × flange thickness × web thickness, in mm.

| Group | Members | Section (mm) | Qty | Length each (m) | Mass (kg) |
|---|---|---|---:|---:|---:|
| 1 | AB, FH | CHS 25 × 2 | 2 | 3.905 | 3.047 |
| 2 | BD, DF | CHS 25 × 2 | 2 | 3.041 | 2.373 |
| 3 | AC, GH | I 25 × 50 × 3 × 2 | 2 | 3.000 | 3.856 |
| 4 | CE, EG | I 25 × 52.367 × 3 × 2 | 2 | 3.000 | 3.932 |
| 5 | BC, FG | CHS 25 × 2 | 2 | 2.500 | 1.951 |
| 6 | DE | CHS 25 × 2 | 1 | 3.000 | 1.171 |
| 7 | BE, EF | CHS 25 × 2 | 2 | 3.905 | 3.047 |
| **Total** | | | **13** | | **19.377** |

![Optimized tube and I-beam cross sections]({{ '/assets/images/sections.svg' | relative_url }})

*Figure 4. Cross-sectional profiles drawn at a common scale; dimensions correspond to the MATLAB output.*

**Performance against requirements:**

| Requirement | Limit | Result | Status |
|---|---:|---:|---|
| Reported normal-stress yielding FoS | ≥ 2 | 4.276 minimum | Pass within modeled loading |
| Buckling FoS | ≥ 2 | 0.046 end post, pin-ended screening | **Fails** |
| Joint E deflection | ≤ 25 mm | 14.50 mm | Pass in model |
| Inner-panel midpoint deflection | ≤ 25 mm | ≈25.00 mm | At limit in model |
| Overall vertical deflection | ≤ 25 mm | Not fully checked | Unverified |
| Maximum truss height | 2–3 m | 3.0 m | Met |
| Self-weight | Included | 1.852 kN total | Included by approximation |

## Detailed Analysis

### Free-Body Diagrams

![Free-body diagram of one final truss under pedestrian loading]({{ '/assets/images/free-body.svg' | relative_url }})

*Figure 5. Equivalent pedestrian joint loads and support reactions, before structural dead load is added.*

### Support Reactions

The uniform pedestrian load on one longitudinal truss is 15/12 = 1.25 kN/m. Each interior lower joint receives 3.75 kN and each end joint receives 1.875 kN. Taking moments about A gives

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mn>12</mn><msub><mi>H</mi><mi>y</mi></msub>
<mo>−</mo><mn>3.75</mn><mo>(</mo><mn>3</mn><mo>+</mo><mn>6</mn><mo>+</mo><mn>9</mn><mo>)</mo>
<mo>−</mo><mn>1.875</mn><mo>(</mo><mn>12</mn><mo>)</mo><mo>=</mo><mn>0</mn><mo>.</mo>
</mrow>
</math>
</div>

Thus H_y = A_y = 7.5 kN, and A_x = 0. Including the final equivalent dead load, the vertical reactions become approximately 7.963 kN each per truss.

### Member Forces

I assumed all unknown member forces acted in tension. A negative result indicates compression. At joint A:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>∑</mo><msub><mi>F</mi><mi>y</mi></msub><mo>=</mo><mn>0</mn><mo>:</mo>
<mspace width="1em"/>
<mn>7.5</mn><mo>−</mo><mn>1.875</mn><mo>+</mo>
<mfrac><mn>2.5</mn><msqrt><mrow><msup><mn>3</mn><mn>2</mn></msup><mo>+</mo><msup><mn>2.5</mn><mn>2</mn></msup></mrow></msqrt></mfrac>
<msub><mi>N</mi><mtext>AB</mtext></msub><mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>∑</mo><msub><mi>F</mi><mi>x</mi></msub><mo>=</mo><mn>0</mn><mo>:</mo>
<mspace width="1em"/>
<msub><mi>N</mi><mtext>AC</mtext></msub><mo>+</mo>
<mfrac><mn>3</mn><msqrt><mrow><msup><mn>3</mn><mn>2</mn></msup><mo>+</mo><msup><mn>2.5</mn><mn>2</mn></msup></mrow></msqrt></mfrac>
<msub><mi>N</mi><mtext>AB</mtext></msub><mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

These give N_AB = −8.787 kN and N_AC = +6.750 kN. At C, vertical equilibrium gives N_BC = 3.750 kN, and horizontal equilibrium gives N_CE = N_AC. At B, the two remaining unknowns are obtained from the horizontal and vertical equations:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>−</mo><mfrac><mrow><mn>3</mn><msub><mi>N</mi><mtext>AB</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>+</mo><mfrac><mrow><mn>3</mn><msub><mi>N</mi><mtext>BD</mtext></msub></mrow><msqrt><mn>9.25</mn></msqrt></mfrac>
<mo>+</mo><mfrac><mrow><mn>3</mn><msub><mi>N</mi><mtext>BE</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>−</mo><mfrac><mrow><mn>2.5</mn><msub><mi>N</mi><mtext>AB</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>−</mo><msub><mi>N</mi><mtext>BC</mtext></msub>
<mo>+</mo><mfrac><mrow><mn>0.5</mn><msub><mi>N</mi><mtext>BD</mtext></msub></mrow><msqrt><mn>9.25</mn></msqrt></mfrac>
<mo>−</mo><mfrac><mrow><mn>2.5</mn><msub><mi>N</mi><mtext>BE</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

This gives N_BD = −7.603 kN and N_BE = +0.976 kN. The center vertical carries 2.500 kN in tension by equilibrium at D. Symmetry establishes the remaining forces.

| Members | Pedestrian only (kN) | Including dead load (kN) | Type |
|---|---:|---:|---|
| AB, FH | −8.787 | −9.329 | Compression |
| BD, DF | −7.603 | −8.073 | Compression |
| AC, GH | +6.750 | +7.167 | Tension |
| CE, EG | +6.750 | +7.167 | Tension |
| BC, FG | +3.750 | +3.982 | Tension |
| DE | +2.500 | +2.654 | Tension |
| BE, EF | +0.976 | +1.037 | Tension |

### Stress, Buckling, and Section Selection

The assumed aluminum properties are E = 69 GPa, yield strength 276 MPa, and density 2700 kg/m³. Actual design allowables depend on product form, material certification and fabrication. The modeled allowable normal stress is 138 MPa for a factor of safety of 2.

For a circular hollow section with outside diameter D and wall thickness t:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>A</mi><mo>=</mo><mi>π</mi><mi>t</mi><mo>(</mo><mi>D</mi><mo>−</mo><mi>t</mi><mo>)</mo>
<mo>,</mo><mspace width="2em"/>
<mi>I</mi><mo>=</mo><mfrac><mi>π</mi><mn>64</mn></mfrac>
<mo>[</mo><msup><mi>D</mi><mn>4</mn></msup><mo>−</mo>
<msup><mrow><mo>(</mo><mi>D</mi><mo>−</mo><mn>2</mn><mi>t</mi><mo>)</mo></mrow><mn>4</mn></msup><mo>]</mo><mo>.</mo>
</mrow>
</math>
</div>

For an I-beam with flange width b, height h, flange thickness t_f and web thickness t_w:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>A</mi><mo>=</mo><mn>2</mn><mi>b</mi><msub><mi>t</mi><mi>f</mi></msub>
<mo>+</mo><mo>(</mo><mi>h</mi><mo>−</mo><mn>2</mn><msub><mi>t</mi><mi>f</mi></msub><mo>)</mo><msub><mi>t</mi><mi>w</mi></msub>
<mo>,</mo><mspace width="2em"/>
<mi>I</mi><mo>=</mo>
<mfrac>
<mrow><mi>b</mi><msup><mi>h</mi><mn>3</mn></msup><mo>−</mo>
<mo>(</mo><mi>b</mi><mo>−</mo><msub><mi>t</mi><mi>w</mi></msub><mo>)</mo>
<msup><mrow><mo>(</mo><mi>h</mi><mo>−</mo><mn>2</mn><msub><mi>t</mi><mi>f</mi></msub><mo>)</mo></mrow><mn>3</mn></msup></mrow>
<mn>12</mn>
</mfrac><mo>.</mo>
</mrow>
</math>
</div>

The axial yielding check is FS_y = 276A/|N|. For the lower chord, the reported diagnostic combined normal stress is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>σ</mi><mtext>max</mtext></msub><mo>=</mo>
<mfrac><mrow><mo>|</mo><mi>N</mi><mo>|</mo></mrow><mi>A</mi></mfrac>
<mo>+</mo><mfrac><mrow><msub><mi>M</mi><mtext>max</mtext></msub><mi>h</mi></mrow><mrow><mn>2</mn><mi>I</mi></mrow></mfrac>
<mo>,</mo><mspace width="2em"/>
<msub><mi>M</mi><mtext>max</mtext></msub><mo>=</mo>
<mfrac><mrow><msub><mi>w</mi><mi>s</mi></msub><msubsup><mi>L</mi><mi>p</mi><mn>2</mn></msubsup></mrow><mn>8</mn></mfrac><mo>.</mo>
</mrow>
</math>
</div>

Here w_s is the equivalent distributed dead load and L_p = 3000 mm. The lower-chord combined stress was reported but not imposed as an optimization constraint. The final reported results are:

| Members | Area (mm²) | I (mm⁴) | Axial stress (MPa) | Bending stress (MPa) | Normal-stress FoS |
|---|---:|---:|---:|---:|---:|
| AB, FH | 144.51 | 9,628 | 64.554 | 0 | 4.276 |
| BD, DF | 144.51 | 9,628 | 55.862 | 0 | 4.941 |
| AC, GH | 238.00 | 97,147 | 30.112 | 22.341 | 5.262 |
| CE, EG | 242.73 | 108,120 | 29.525 | 21.024 | 5.460 |
| BC, FG | 144.51 | 9,628 | 27.551 | 0 | 10.018 |
| DE | 144.51 | 9,628 | 18.367 | 0 | 15.027 |
| BE, EF | 144.51 | 9,628 | 7.173 | 0 | 38.479 |

**Buckling limitation:** For ideal pinned members, P_cr = π²EI/L². Applying this as an additional screening check to the final 25 × 2 mm tubes gives approximately 0.430 kN for AB/FH and 0.709 kN for BD/DF, compared with compressive forces of 9.329 and 8.073 kN. Their Euler factors of safety are approximately 0.046 and 0.088. The presence of zero-force members or transverse bars does not eliminate this risk. The final sizing therefore requires substantial redesign before it can satisfy the full strength and stability requirements.

### Deflection (Unit-Load Method)

For a downward unit load at joint j, I calculated the virtual axial force n in each member and used

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mi>j</mi></msub><mo>=</mo>
<munder><mo>∑</mo><mi>i</mi></munder>
<mfrac>
<mrow><msub><mi>N</mi><mi>i</mi></msub><msub><mi>n</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub><msub><mi>L</mi><mi>i</mi></msub></mrow>
<mrow><mi>E</mi><msub><mi>A</mi><mi>i</mi></msub></mrow>
</mfrac><mo>.</mo>
</mrow>
</math>
</div>

The following table records the normalized virtual forces for the final geometry (values are per individual member):

| Member | Unit load at C | Unit load at E | Unit load at G |
|---|---:|---:|---:|
| AB | −1.171537 | −0.781025 | −0.390512 |
| BD | −0.506897 | −1.013794 | −0.506897 |
| DF | −0.506897 | −1.013794 | −0.506897 |
| FH | −0.390512 | −0.781025 | −1.171537 |
| AC | 0.9 | 0.6 | 0.3 |
| CE | 0.9 | 0.6 | 0.3 |
| EG | 0.3 | 0.6 | 0.9 |
| GH | 0.3 | 0.6 | 0.9 |
| BC | 1 | 0 | 0 |
| DE | 0.166667 | 0.333333 | 0.166667 |
| FG | 0 | 0 | 1 |
| BE | −0.520683 | 0.520683 | 0.260342 |
| EF | 0.260342 | 0.520683 | −0.520683 |

Grouping symmetric members gives the following expressions (areas in mm², downward displacements in mm):

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mi>C</mi></msub><mo>=</mo><mi>λ</mi><mo>(</mo>
<mfrac><mn>776.7803</mn><msub><mi>A</mi><mn>1</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>339.7678</mn><msub><mi>A</mi><mn>2</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>3</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>4</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>135.8696</mn><msub><mi>A</mi><mn>5</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>18.1159</mn><msub><mi>A</mi><mn>6</mn></msub></mfrac><mo>−</mo>
<mfrac><mn>14.3848</mn><msub><mi>A</mi><mn>7</mn></msub></mfrac><mo>)</mo>
</mrow>
</math>
</div>

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mi>E</mi></msub><mo>=</mo><mi>λ</mi><mo>(</mo>
<mfrac><mn>776.7803</mn><msub><mi>A</mi><mn>1</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>679.5357</mn><msub><mi>A</mi><mn>2</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>3</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>4</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>36.2319</mn><msub><mi>A</mi><mn>6</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>57.5393</mn><msub><mi>A</mi><mn>7</mn></msub></mfrac><mo>)</mo><mo>.</mo>
</mrow>
</math>
</div>

Since lower chord members carry transverse dead load, I also considered local bending between their pin-connected ends. With local coordinate x measured along a 3 m panel,

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>V</mi><mo>(</mo><mi>x</mi><mo>)</mo><mo>=</mo>
<msub><mi>w</mi><mi>s</mi></msub><mo>(</mo><msub><mi>L</mi><mi>p</mi></msub><mo>/</mo><mn>2</mn><mo>−</mo><mi>x</mi><mo>)</mo>
<mo>,</mo><mspace width="2em"/>
<mi>M</mi><mo>(</mo><mi>x</mi><mo>)</mo><mo>=</mo>
<mfrac><msub><mi>w</mi><mi>s</mi></msub><mn>2</mn></mfrac>
<mi>x</mi><mo>(</mo><msub><mi>L</mi><mi>p</mi></msub><mo>−</mo><mi>x</mi><mo>)</mo><mo>.</mo>
</mrow>
</math>
</div>

A virtual midpoint unit load gives m(x) = x/2 in the left half and (L_p − x)/2 in the right half. Integrating the bending virtual work yields

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mtext>local</mtext></msub><mo>=</mo>
<msubsup><mo>∫</mo><mn>0</mn><msub><mi>L</mi><mi>p</mi></msub></msubsup>
<mfrac>
<mrow><mi>M</mi><mo>(</mo><mi>x</mi><mo>)</mo><mi>m</mi><mo>(</mo><mi>x</mi><mo>)</mo></mrow>
<mrow><mi>E</mi><mi>I</mi></mrow>
</mfrac>
<mspace width="0.2em"/><mi>d</mi><mi>x</mi><mo>=</mo>
<mfrac>
<mrow><mn>5</mn><msub><mi>w</mi><mi>s</mi></msub><msubsup><mi>L</mi><mi>p</mi><mn>4</mn></msubsup></mrow>
<mrow><mn>384</mn><mi>E</mi><mi>I</mi></mrow>
</mfrac><mo>.</mo>
</mrow>
</math>
</div>

The total inner-panel midpoint displacement equals the average endpoint displacement plus this local contribution. The final MATLAB model retains the handwritten coefficient 35.81, although direct substitution of E = 69 GPa and the stated self-weight coefficient gives 33.7385. I preserve the actual solver equation for reproducibility rather than silently changing it.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mtext>mid</mtext></msub><mo>=</mo>
<mfrac><mrow><msub><mi>δ</mi><mi>C</mi></msub><mo>+</mo><msub><mi>δ</mi><mi>E</mi></msub></mrow><mn>2</mn></mfrac>
<mo>+</mo>
<mfrac><mrow><mn>35.81</mn><msub><mi>R</mi><mtext>total</mtext></msub></mrow><msub><mi>I</mi><mn>4</mn></msub></mfrac><mo>.</mo>
</mrow>
</math>
</div>

Using the screenshot values gives δ_C = δ_G ≈ 12.34 mm, δ_E ≈ 14.50 mm and δ_mid ≈ 25.00 mm. The inner-panel midpoint criterion governs the reported optimization. The maximum over the full panel may occur away from the midpoint; it has not been constrained. Indeed, the unequal endpoint displacements imply that the maximum is slightly greater than the midpoint value in this simplified model.

### Crossbeams and Decking

For the three upper transverse bars, the allowable axial stress is 276/3 = 92 MPa. The minimum area for the nominal 8.787 kN force is 95.51 mm², corresponding to a solid square side of 9.77 mm. I rounded this to 10 mm, giving an axial yielding factor of safety of approximately 3.14 and a total bar mass of 1.620 kg.

For the deck, I used representative Black Locust density 773 kg/m³ and modulus of rupture 133.8 MPa (a bending failure strength, not a true yield stress). A 1 m wide strip spanning 2 m carries pedestrian pressure 1250 N/m² plus its own weight. With thickness t_d in meters and strip width 1 m, the bending-stress condition is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mfrac>
<mrow><mn>3750</mn><mo>+</mo><mn>22749.39</mn><msub><mi>t</mi><mi>d</mi></msub></mrow>
<msubsup><mi>t</mi><mi>d</mi><mn>2</mn></msubsup>
</mfrac>
<mo>≤</mo><mn>66.9</mn><mo>×</mo><msup><mn>10</mn><mn>6</mn></msup><mspace width="0.2em"/><mtext>Pa</mtext><mo>.</mo>
</mrow>
</math>
</div>

This produces a minimum thickness of approximately 7.66 mm, rounded to 8 mm. The resulting nominal deck mass is 148.416 kg and the simplified bending factor of safety is 2.18. Deflection, concentrated loads, wood grade, moisture, durability and connection details require further checks; this thickness is not a practical decking specification without those checks.

### MATLAB Optimization Constraint System

My handwritten formulation defines the length-weighted area sum (rounded lengths in meters, areas in mm²):

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>R</mi><mo>=</mo>
<mn>7.81</mn><msub><mi>A</mi><mn>1</mn></msub><mo>+</mo>
<mn>6.082</mn><msub><mi>A</mi><mn>2</mn></msub><mo>+</mo>
<mn>6</mn><msub><mi>A</mi><mn>3</mn></msub><mo>+</mo>
<mn>6</mn><msub><mi>A</mi><mn>4</mn></msub><mo>+</mo>
<mn>5</mn><msub><mi>A</mi><mn>5</mn></msub><mo>+</mo>
<mn>3</mn><msub><mi>A</mi><mn>6</mn></msub><mo>+</mo>
<mn>7.81</mn><msub><mi>A</mi><mn>7</mn></msub><mo>.</mo>
</mrow>
</math>
</div>

The fixed component mass is 150.036 kg, so

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>R</mi><mtext>total</mtext></msub><mo>=</mo><mi>R</mi><mo>+</mo>
<mfrac><mn>150.036</mn><mn>0.0054</mn></mfrac>
<mo>,</mo><mspace width="2em"/>
<mo>min</mo><mi>m</mi><mo>=</mo><mn>0.0054</mn><msub><mi>R</mi><mtext>total</mtext></msub><mo>.</mo>
</mrow>
</math>
</div>

The self-weight is shared equally by the trusses and distributed over 12 m, giving the load multiplier and dead load per lower chord:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>λ</mi><mo>=</mo><mn>1</mn><mo>+</mo>
<mn>1.7658</mn><mo>×</mo><msup><mn>10</mn><mrow><mo>−</mo><mn>6</mn></mrow></msup><msub><mi>R</mi><mtext>total</mtext></msub>
<mo>,</mo><mspace width="2em"/>
<msub><mi>w</mi><mi>s</mi></msub><mo>=</mo>
<mn>2.20725</mn><mo>×</mo><msup><mn>10</mn><mrow><mo>−</mo><mn>6</mn></mrow></msup><msub><mi>R</mi><mtext>total</mtext></msub>
<mspace width="0.2em"/><mtext>N/mm</mtext><mo>.</mo>
</mrow>
</math>
</div>

The five enforced axial area inequalities are

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>A</mi><mn>1</mn></msub><mo>≥</mo><mn>63.67</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>2</mn></msub><mo>≥</mo><mn>55.10</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>5</mn></msub><mo>≥</mo><mn>27.17</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>6</mn></msub><mo>≥</mo><mn>18.10</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>7</mn></msub><mo>≥</mo><mn>7.07</mn><mi>λ</mi><mo>.</mo>
</mrow>
</math>
</div>

The two enforced displacement constraints are δ_E ≤ 25 mm and δ_mid ≤ 25 mm. The final geometric bounds were:

| Section | Dimension bounds (mm) | Proportion bounds |
|---|---|---|
| CHS | 25 ≤ D ≤ 150; 2 ≤ t ≤ 10 | 6 ≤ D/t ≤ 40 |
| I-beam | 25 ≤ b ≤ 100; 50 ≤ h ≤ 200; 3 ≤ t_f ≤ 12; 2 ≤ t_w ≤ 10 | 1 ≤ h/b ≤ 3; 1 ≤ t_f/t_w ≤ 2.5 |

Positive section geometry is maintained by these bounds (D > 2t, h > 2t_f and b > t_w). MATLAB evaluates areas and inertia directly from the 18 dimensions at each iteration. It uses SQP to seek a feasible minimum; global optimality is not established.

[![Original MATLAB command-window output]({{ '/assets/images/matlab-results.webp' | relative_url }})]({{ '/assets/images/matlab-results.webp' | relative_url }})

*Figure 6. Original MATLAB results supplied for this project. Click to enlarge. The screenshot documents the mass, section dimensions, axial constraints and diagnostic normal stresses.*

### Total Mass

| Component | Mass (kg) |
|---|---:|
| Upper chord, both trusses | 10.841 |
| Lower chord, both trusses | 15.576 |
| Verticals, both trusses | 6.243 |
| Diagonals, both trusses | 6.095 |
| **Both longitudinal trusses** | **38.754** |
| Three transverse bars | 1.620 |
| Black Locust decking | 148.416 |
| **Total modeled bridge** | **188.790** |

The deck accounts for about 78.6% of the modeled mass. The total bridge weight is 1852.033 N, and the load multiplier is 1.061734444. This increases the idealized truss forces by about 6.17% compared with the pedestrian-only load case. Connection plates, fasteners, railings, and further lateral bracing are not included.

## Recommendations and Next Steps

1. **Reintroduce buckling as an enforced constraint.** Increase the compression-member inertia and investigate effective lengths and intermediate bracing. The current end-post Euler screening fails substantially.
2. **Verify the real load path and full deflection profile.** A continuously supported deck transfers pedestrian load along the lower chord; the current model treats pedestrian load as nodal and applies only dead load to local bending. Include both, check all panel locations and evaluate shear and combined yielding.
3. **Redesign and verify decking and transverse restraint.** Check concentrated loads, wood serviceability, moisture and grading, and transverse-member stability. The strength-only dimensions do not establish satisfactory performance.
4. **Design connections and out-of-plane bracing.** Check pins, plates, net sections, bearing, shear and global lateral stability, and include their mass.
5. **Assess thermal movement and vibration.** Verify roller travel, support restraints and dynamic response to foot traffic before selecting final stock sections.

The main lesson from this project was that minimizing mass is meaningful only when the constraint system represents the relevant failure modes and realistic geometry. The final MATLAB result is a useful preliminary optimization, but the buckling and serviceability findings establish that another design iteration is necessary.

## References

1. ENGRD 2020, Fall 2026, portfolio project brief (course-provided requirements).
2. Original handwritten design notes, linked below.
3. [Final MATLAB optimization script]({{ '/Pratt_Truss_Optimization.m' | relative_url }}) and [original MATLAB output]({{ '/assets/images/matlab-results.webp' | relative_url }}).
4. [USDA Forest Products Laboratory, Wood Handbook](https://research.fs.usda.gov/treesearch/62200), general reference for wood engineering properties. The numerical Black Locust inputs are the representative assumptions used in the project, not verified graded-lumber design values.
5. [MathWorks, fmincon documentation](https://www.mathworks.com/help/optim/ug/fmincon.html).

**Original handwritten work:** [Concept selection]({{ '/assets/images/notes-7713.webp' | relative_url }}) · [Camelback FBD and equilibrium]({{ '/assets/images/notes-7714.webp' | relative_url }}) · [Member forces and beam selection]({{ '/assets/images/notes-7716.webp' | relative_url }}) · [Section properties and failure analysis]({{ '/assets/images/notes-7717.webp' | relative_url }}) · [Unit-load method]({{ '/assets/images/notes-7718.webp' | relative_url }}) · [Optimization constraints]({{ '/assets/images/notes-7720.webp' | relative_url }}).

**AI assistance disclosure:** ChatGPT was used during the design dialogue to generate and revise MATLAB code, interpret numerical results, and prepare this portfolio narrative and vector drawings from the supplied notes and output. The figures are reconstructed schematics, not CAD or fabrication drawings. The original notes and MATLAB output are provided as supporting evidence.
