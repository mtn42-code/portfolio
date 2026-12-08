---
layout: project
title: Lightweight Pedestrian Truss Bridge Design
description: A 12 m aluminum pedestrian bridge developed through iterative design, hand analysis, virtual work, and constrained MATLAB mass optimization.
technologies:
  - MATLAB
  - Statics
  - Mechanics of Materials
  - Structural Optimization
featured: false
image: /assets/images/final-elevation.svg
imagealt: Original handwritten second-iteration design drawings of a four-panel variable-height Pratt truss pedestrian bridge.
---

## Executive Summary

For my ENGRD 2020 statics portfolio project, I developed a lightweight pedestrian bridge spanning 12 m and carrying a uniformly distributed 30 kN pedestrian load. My initial design was an eight-panel variable-height Camelback truss. After analyzing its member forces, investigating cross-sectional sizing, and evaluating the efficiency of its geometry, I moved toward a simpler four-panel variable-height Pratt truss.

The second iteration incorporated the findings from my original design while introducing the weight and structural considerations of the decking and transverse members. I developed a series of strength and deflection equations through hand calculations, then formulated an optimization problem in MATLAB to minimize the total bridge mass while accounting for axial stress, global deflection, local lower-chord bending, self-weight, and dimensional restrictions.

The final iteration consists of two aluminum 6061-T6 trusses, three square aluminum transverse members, and a solid Black Locust deck. The results below describe the simplified academic model, not a construction-ready bridge.

| Result | Value |
|---|---:|
| Mass of both longitudinal trusses | 38.754 kg |
| Total modeled bridge mass | **188.790 kg** |
| Midspan joint deflection (reconstructed) | 14.50 mm |
| Inner-panel midpoint deflection (reconstructed) | 25.00 mm |
| Minimum reported normal-stress yielding factor of safety | 4.276 |
| Pedestrian load / total bridge weight | 16.2 : 1 |
| Reduction in members per truss from first iteration | 55.2% |

The mass and stress results are taken from my MATLAB output. The deflection values are reconstructed from the reported section dimensions and equations. The second iteration was developed under revised academic design criteria that excluded buckling from the required optimization constraints.

## Design Objectives and Requirements

The objective was to minimize the material required to span a 12 m gap while maintaining a rigid, symmetric, pin-jointed structure with adequate strength and limited vertical deflection.

| Requirement | Specification |
|---|---|
| Span | 12 m |
| Truss height | 2–3 m nominal design envelope |
| Bridge width | 2 m, two longitudinal trusses |
| Pedestrian loading | 30 kN total, 15 kN per truss |
| Factor of safety | At least 2 against material yielding |
| Vertical deflection | No more than 25 mm |
| Supports | Pin at A, roller at H in the final design |
| Members | Straight, pin-connected, symmetric geometry |
| Self-weight | Included in final model |
| Additional components | Decking and transverse connecting members |

**Design assumptions:** I used planar, first-order truss equilibrium, ideal pins, linear elastic material behavior, and symmetric load sharing. Pedestrian loading was converted into equivalent joint forces. For the final optimization, all structural dead weight was redistributed uniformly along the lower chords. Crossbeams and decking were sized separately and their masses held constant.

Buckling was explored in the initial design but was no longer a required consideration under the revised criteria for the second iteration. Consequently, the final optimization focuses on material strength and deflection rather than compression-member stability.

## Concept Selection and Design Evolution

### Initial Design: Variable-Height Camelback

My initial choice was between the Warren and Pratt families of trusses. The Warren layout uses triangular panels with relatively few members, but some diagonals carry compression. I investigated a variable-height Camelback configuration because a deeper truss near midspan can reduce chord forces where the equivalent global bending moment is greatest.

The initial truss had eight 1.5 m panels and a top chord rising from 1.5 m at the first interior joints to 2.0 m and then 2.5 m at the central region. Its 16 joints and 29 members satisfy the planar determinacy count, with three support reactions.

Under the 15 kN load on one truss, the support reactions were 7.5 kN each. The end posts carried approximately 9.281 kN in compression, while the central lower chord carried 8.438 kN in tension. Five members (DE, DG, HI, KL and LM) carried zero axial force in this load case.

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

I initially selected hollow circular compression members, I-beam lower chords, and rectangular vertical and diagonal members. My hand calculations investigated axial yielding, Euler buckling, and member self-weight bending.

For example, with a pin-ended 2.121 m end post, the required inertia for a buckling factor of safety of 2 is about 123,000 mm⁴ using E = 69 GPa. I also explored changing the central height and grouping the web sections; no verified final mass for those trials is available in my supplied notes.

### Second Iteration: Four-Panel Pratt Truss

[![Original second-iteration bridge design and design objectives]({{ '/assets/images/IMG_7864.jpeg' | relative_url }})]({{ '/assets/images/IMG_7864.jpeg' | relative_url }})

*Figure 1. Original handwritten second-iteration design notes, documenting the lessons from the first iteration, revised design considerations, and preliminary front and top views of the four-panel Pratt truss. Click to enlarge.*

Based on my analysis of the first iteration, I identified three principal changes for the second design:

1. Buckling was no longer a required design consideration, allowing the cross-sectional optimization to focus on material strength and deflection.
2. The walkway and connecting members between the two longitudinal trusses needed to be included in the structural design and total mass.
3. The number of structural members could be reduced by simplifying the truss geometry.

The variable-height configuration had demonstrated useful structural characteristics, so I retained the concept of increasing truss depth toward midspan. However, I transitioned from the eight-panel Camelback configuration to a four-panel Pratt-type configuration to simplify the structure and eliminate zero-force members under the reference pedestrian load.

| Concept | Panels | Members per truss | Design consideration |
|---|---:|---:|---|
| Warren | 6 | 23 | Simpler triangular web; some diagonals carry compression |
| Variable-height Camelback | 8 | 29 | Shorter panels and deeper center, but five zero-force members under the reference load |
| Variable-height Pratt | 4 | 13 | Fewer members and joints, with all members carrying axial force under the final reference load |

Zero-force members are not inherently unnecessary: they can preserve stability and carry load under different loading conditions. My redesign changed the geometry and connectivity rather than simply deleting these members. The final layout retains the necessary triangulation.

I reduced the layout from 29 to 13 members per truss, a 55.2% reduction in member count. This reduced total centerline length from approximately 55.14 m to 41.70 m per truss.

The initial four-panel geometry used 2.25 m outer verticals and a 3 m center height. Under the reference pedestrian load, its two diagonals carried zero force.

Increasing the outer verticals to 2.5 m reduced the end-post compression from 9.375 to 8.787 kN and the lower-chord tension from 7.5 to 6.75 kN, while bringing the two diagonals into tension.

The sum of absolute member force multiplied by length, a strength-only material proxy, fell from 236.25 to 229.75 kN·m. This justified the revised geometry for the simplified strength model.

| Four-panel geometry | Outer height | End-post compression | Lower-chord tension | Diagonal tension |
|---|---:|---:|---:|---:|
| Initial | 2.25 m | 9.375 kN | 7.500 kN | 0 |
| Revised | 2.50 m | 8.787 kN | 6.750 kN | 0.976 kN |

## Design Approach

I first used the method of joints to determine axial forces under the pedestrian load. I then selected materials and cross-sectional families, grouped symmetric members, and established minimum strength-based cross-sectional areas.

After expressing the self-weight of the truss as a function of these areas, I recalculated the internal forces and investigated the combined axial and bending stresses experienced by the lower chord. I used the unit-load method to derive the global deflection equations and combined these with the local bending deflection of the lower-chord members.

Finally, I designed the transverse connecting members and decking, incorporated their masses into the structural dead load, and implemented the resulting constraint system in MATLAB.

**Objective:** minimize total bridge mass, including the fixed mass of the deck and transverse members.

**Design variables:** truss geometry, member section type, and ultimately 18 cross-sectional dimensions distributed across seven symmetric groups.

**Analysis sequence:**

1. Select the revised geometry and establish support reactions.
2. Solve member forces using the method of joints.
3. Select materials and cross-sectional families.
4. Establish minimum strength-based cross-sectional areas.
5. Express self-weight as a function of the section areas and recalculate the internal forces.
6. Analyze local lower-chord bending and combined normal stress.
7. Apply the unit-load method to determine global and local deflection.
8. Design the transverse connecting members and decking.
9. Incorporate the additional component masses into the structural dead load.
10. Minimize mass with MATLAB `fmincon` using sequential quadratic programming (SQP).
11. Inspect the resulting cross sections and refine the dimensional constraints.

The final MATLAB script is available [here]({{ '/Pratt_Truss_Optimization.m' | relative_url }}).

## Detailed Analysis

### 1. Free-Body Diagrams and Internal Forces

[![Original free-body diagrams and method-of-joints calculations]({{ '/assets/images/IMG_7865.jpeg' | relative_url }})]({{ '/assets/images/IMG_7865.jpeg' | relative_url }})

*Figure 2. Original handwritten free-body diagrams, support reaction calculations, method-of-joints analysis, and internal member force table for the revised four-panel Pratt truss. Click to enlarge.*

The final truss has eight joints and thirteen members (13 + 3 = 2 × 8). The lower joints A, C, E, G and H occur at x = 0, 3, 6, 9 and 12 m. Upper joints B and F are 2.5 m above the deck; D is 3 m above it.

#### Support Reactions

The uniform pedestrian load on one longitudinal truss is 15/12 = 1.25 kN/m. Each interior lower joint receives 3.75 kN and each end joint receives 1.875 kN.

Taking moments about A gives

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mn>12</mn><msub><mi>H</mi><mi>y</mi></msub>
<mo>−</mo><mn>3.75</mn><mo>(</mo><mn>3</mn><mo>+</mo><mn>6</mn><mo>+</mo><mn>9</mn><mo>)</mo>
<mo>−</mo><mn>1.875</mn><mo>(</mo><mn>12</mn><mo>)</mo><mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

Thus, H<sub>y</sub> = A<sub>y</sub> = 7.5 kN, and A<sub>x</sub> = 0.

Including the final equivalent dead load, the vertical reactions become approximately 7.963 kN each per truss.

#### Member Forces

I assumed all unknown member forces acted in tension. A negative result indicates compression.

At joint A:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>∑</mo><msub><mi>F</mi><mi>y</mi></msub><mo>=</mo><mn>0</mn><mo>:</mo>
<mspace width="1em"/>
<mn>7.5</mn><mo>−</mo><mn>1.875</mn><mo>+</mo>
<mfrac>
<mn>2.5</mn>
<msqrt><mrow><msup><mn>3</mn><mn>2</mn></msup><mo>+</mo><msup><mn>2.5</mn><mn>2</mn></msup></mrow></msqrt>
</mfrac>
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
<mfrac>
<mn>3</mn>
<msqrt><mrow><msup><mn>3</mn><mn>2</mn></msup><mo>+</mo><msup><mn>2.5</mn><mn>2</mn></msup></mrow></msqrt>
</mfrac>
<msub><mi>N</mi><mtext>AB</mtext></msub><mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

These give N<sub>AB</sub> = −8.787 kN and N<sub>AC</sub> = +6.750 kN.

At C, vertical equilibrium gives N<sub>BC</sub> = 3.750 kN, and horizontal equilibrium gives N<sub>CE</sub> = N<sub>AC</sub>.

At B, the two remaining unknowns are obtained from the horizontal and vertical equations:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>−</mo>
<mfrac><mrow><mn>3</mn><msub><mi>N</mi><mtext>AB</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>+</mo>
<mfrac><mrow><mn>3</mn><msub><mi>N</mi><mtext>BD</mtext></msub></mrow><msqrt><mn>9.25</mn></msqrt></mfrac>
<mo>+</mo>
<mfrac><mrow><mn>3</mn><msub><mi>N</mi><mtext>BE</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>−</mo>
<mfrac><mrow><mn>2.5</mn><msub><mi>N</mi><mtext>AB</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>−</mo><msub><mi>N</mi><mtext>BC</mtext></msub>
<mo>+</mo>
<mfrac><mrow><mn>0.5</mn><msub><mi>N</mi><mtext>BD</mtext></msub></mrow><msqrt><mn>9.25</mn></msqrt></mfrac>
<mo>−</mo>
<mfrac><mrow><mn>2.5</mn><msub><mi>N</mi><mtext>BE</mtext></msub></mrow><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>=</mo><mn>0</mn>
</mrow>
</math>
</div>

This gives N<sub>BD</sub> = −7.603 kN and N<sub>BE</sub> = +0.976 kN.

At joint E, the horizontal forces cancel due to symmetry. Vertical equilibrium gives

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>N</mi><mtext>DE</mtext></msub>
<mo>=</mo><mn>3.75</mn>
<mo>−</mo><mn>2</mn><mo>(</mo><mn>0.976</mn><mo>)</mo>
<mfrac><mn>2.5</mn><msqrt><mn>15.25</mn></msqrt></mfrac>
<mo>≈</mo><mn>2.500</mn><mspace width="0.3em"/><mtext>kN</mtext>
</mrow>
</math>
</div>

Symmetry establishes the remaining forces.

| Members | Length each (m) | Pedestrian axial force (kN) | Type |
|---|---:|---:|---|
| AB, FH | 3.905 | −8.787 | Compression |
| BD, DF | 3.041 | −7.603 | Compression |
| AC, GH | 3.000 | +6.750 | Tension |
| CE, EG | 3.000 | +6.750 | Tension |
| BC, FG | 2.500 | +3.750 | Tension |
| DE | 3.000 | +2.500 | Tension |
| BE, EF | 3.905 | +0.976 | Tension |

Unlike the initial Camelback design, every member in the revised geometry carries a nonzero axial force under the reference pedestrian loading.

### 2. Material and Cross-Sectional Selection

[![Original material selection, cross-sectional geometry and strength calculations]({{ '/assets/images/IMG_7863.jpeg' | relative_url }})]({{ '/assets/images/IMG_7863.jpeg' | relative_url }})

*Figure 3. Original handwritten material properties, cross-sectional selection, area and moment-of-inertia equations, symmetric member grouping, and preliminary strength constraints. Click to enlarge.*

I selected aluminum 6061-T6 as the structural material for both longitudinal trusses and the transverse connecting members.

| Material property | Assumed value |
|---|---:|
| Density | 2700 kg/m³ |
| Elastic modulus | 69 GPa |
| Yield strength | 276 MPa |
| Required yielding factor of safety | 2 |
| Allowable normal stress | 138 MPa |

Actual design allowables depend on product form, material certification and fabrication.

Based on the findings from my first iteration, I selected I-beams for the lower chord and hollow circular sections for the upper chord, verticals and diagonals.

The I-beam lower chord was selected because these members must carry both axial tension and local transverse bending. Their strong-axis moment of inertia therefore matters in addition to their cross-sectional area.

Hollow circular sections were selected for the upper chord and internal members to simplify the overall design and provide symmetric cross-sectional properties.

#### Cross-Sectional Geometry

For a circular hollow section with outside diameter D and wall thickness t:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>A</mi><mo>=</mo><mi>π</mi><mi>t</mi><mo>(</mo><mi>D</mi><mo>−</mo><mi>t</mi><mo>)</mo>
<mo>,</mo><mspace width="2em"/>
<mi>I</mi><mo>=</mo>
<mfrac><mi>π</mi><mn>64</mn></mfrac>
<mo>[</mo><msup><mi>D</mi><mn>4</mn></msup><mo>−</mo>
<msup><mrow><mo>(</mo><mi>D</mi><mo>−</mo><mn>2</mn><mi>t</mi><mo>)</mo></mrow><mn>4</mn></msup>
<mo>]</mo>
</mrow>
</math>
</div>

For an I-beam with flange width b, height h, flange thickness t<sub>f</sub> and web thickness t<sub>w</sub>:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>A</mi><mo>=</mo><mn>2</mn><mi>b</mi><msub><mi>t</mi><mi>f</mi></msub>
<mo>+</mo><mo>(</mo><mi>h</mi><mo>−</mo><mn>2</mn><msub><mi>t</mi><mi>f</mi></msub><mo>)</mo>
<msub><mi>t</mi><mi>w</mi></msub>
<mo>,</mo><mspace width="2em"/>
<mi>I</mi><mo>=</mo>
<mfrac>
<mrow>
<mi>b</mi><msup><mi>h</mi><mn>3</mn></msup><mo>−</mo>
<mo>(</mo><mi>b</mi><mo>−</mo><msub><mi>t</mi><mi>w</mi></msub><mo>)</mo>
<msup><mrow><mo>(</mo><mi>h</mi><mo>−</mo><mn>2</mn><msub><mi>t</mi><mi>f</mi></msub><mo>)</mo></mrow><mn>3</mn></msup>
</mrow>
<mn>12</mn>
</mfrac>
</mrow>
</math>
</div>

#### Preliminary Strength Constraints

For a member experiencing purely axial loading, the minimum cross-sectional area can be determined from the allowable normal stress.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>σ</mi><mtext>allow</mtext></msub>
<mo>=</mo>
<mfrac><mrow><mo>|</mo><msub><mi>N</mi><mi>i</mi></msub><mo>|</mo></mrow><msub><mi>A</mi><mi>i</mi></msub></mfrac>
<mo>,</mo><mspace width="2em"/>
<msub><mi>A</mi><mi>i</mi></msub><mo>≥</mo>
<mfrac><mrow><mo>|</mo><msub><mi>N</mi><mi>i</mi></msub><mo>|</mo></mrow><mn>138</mn></mfrac>
</mrow>
</math>
</div>

I divided the thirteen members into seven groups based on the symmetry of their geometry and loading.

| Group | Members | Length each (m) | Axial force (kN) | Preliminary minimum area (mm²) |
|---|---|---:|---:|---:|
| A₁ | AB, FH | 3.905 | −8.787 | 63.67 |
| A₂ | BD, DF | 3.041 | −7.603 | 55.10 |
| A₃ | AC, GH | 3.000 | +6.750 | 48.91 |
| A₄ | CE, EG | 3.000 | +6.750 | 48.91 |
| A₅ | BC, FG | 2.500 | +3.750 | 27.17 |
| A₆ | DE | 3.000 | +2.500 | 18.12 |
| A₇ | BE, EF | 3.905 | +0.976 | 7.07 |

These preliminary areas were calculated using pedestrian loading alone. They were subsequently modified to account for structural self-weight and, in the case of the lower chord, combined axial and bending stress.

### 3. Self-Weight and Recalculated Axial Forces

[![Original self-weight derivation and recalculated axial force constraints]({{ '/assets/images/IMG_7862.jpeg' | relative_url }})]({{ '/assets/images/IMG_7862.jpeg' | relative_url }})

*Figure 4. Original handwritten derivation of truss mass, distributed self-weight, the load scaling factor, and the revised axial area constraints. Click to enlarge.*

The self-weight of the truss depends on the cross-sectional dimensions selected during optimization. Increasing the cross-sectional area of a member increases its strength and stiffness, but also increases the total structural load.

I therefore expressed the weight of the truss as a function of the seven grouped cross-sectional areas rather than treating it as a constant.

The volume of one truss can be expressed as

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>V</mi><mo>=</mo>
<munderover><mo>∑</mo><mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow><mn>13</mn></munderover>
<msub><mi>A</mi><mi>i</mi></msub>
<msub><mi>L</mi><mi>i</mi></msub>
</mrow>
</math>
</div>

Grouping symmetric members gives the following length-weighted area sum, using member lengths in meters and areas in mm²:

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
<mn>7.81</mn><msub><mi>A</mi><mn>7</mn></msub>
</mrow>
</math>
</div>

Using the density of aluminum, the mass of one truss is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>m</mi><mtext>truss</mtext></msub>
<mo>=</mo><mn>2700</mn><mo>×</mo>
<msup><mn>10</mn><mrow><mo>−</mo><mn>6</mn></mrow></msup><mi>R</mi>
<mo>=</mo><mn>0.0027</mn><mi>R</mi>
</mrow>
</math>
</div>

The mass of both longitudinal trusses is therefore 0.0054R kg.

The original handwritten self-weight derivation contains an inconsistent mass coefficient. The expression above distinguishes the mass of one truss from the mass of both trusses and is consistent with the final optimization formulation.

For the simplified structural model, I assumed the weight of each truss was distributed uniformly along its lower chord.

The equivalent distributed self-weight of one truss is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>w</mi><mi>s</mi></msub>
<mo>=</mo>
<mfrac><mrow><mn>9.81</mn><mo>(</mo><mn>0.0027</mn><mi>R</mi><mo>)</mo></mrow><mn>12</mn></mfrac>
<mo>=</mo><mn>0.00220725</mn><mi>R</mi>
<mspace width="0.3em"/><mtext>N/m</mtext>
</mrow>
</math>
</div>

Because the pedestrian load and the equivalent self-weight share the same idealized spatial distribution, the original axial member forces can be multiplied by a common scaling factor.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>λ</mi><mo>=</mo>
<mfrac>
<mrow><mn>15000</mn><mo>+</mo><msub><mi>W</mi><mtext>truss</mtext></msub></mrow>
<mn>15000</mn>
</mfrac>
<mo>=</mo><mn>1</mn><mo>+</mo>
<mn>1.7658</mn><mo>×</mo>
<msup><mn>10</mn><mrow><mo>−</mo><mn>6</mn></mrow></msup><mi>R</mi>
</mrow>
</math>
</div>

Thus, the recalculated axial force in each member is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>N</mi><mi>i</mi></msub>
<mo>=</mo><mi>λ</mi>
<msub><mi>N</mi><mrow><mi>i</mi><mo>,</mo><mtext>pedestrian</mtext></mrow></msub>
</mrow>
</math>
</div>

This allowed the strength and deflection constraints to be expressed directly in terms of the optimization variables without repeatedly solving the complete truss equilibrium problem.

The five enforced axial area inequalities in the final MATLAB formulation are

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>A</mi><mn>1</mn></msub><mo>≥</mo><mn>63.67</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>2</mn></msub><mo>≥</mo><mn>55.10</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>5</mn></msub><mo>≥</mo><mn>27.17</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>6</mn></msub><mo>≥</mo><mn>18.10</mn><mi>λ</mi><mo>,</mo><mspace width="1em"/>
<msub><mi>A</mi><mn>7</mn></msub><mo>≥</mo><mn>7.07</mn><mi>λ</mi>
</mrow>
</math>
</div>

The lower-chord areas were treated separately because those members experience both axial tension and transverse bending.

### 4. Lower-Chord Bending and Combined Stress

[![Original lower-chord free-body, shear force and bending moment diagrams]({{ '/assets/images/IMG_7861.jpeg' | relative_url }})]({{ '/assets/images/IMG_7861.jpeg' | relative_url }})

*Figure 5. Original handwritten lower-chord free-body diagram, shear and bending moment diagrams, maximum bending moment derivation, and combined normal-stress constraints. Click to enlarge.*

Unlike the upper chord and internal truss members, the lower-chord members directly support the decking and the equivalent distributed structural dead load.

Consequently, their loading cannot be modeled exclusively through axial tension. I treated each 3 m lower-chord member as a simply supported beam subjected to a uniformly distributed transverse load in addition to its axial force.

With local coordinate x measured along a panel of length L<sub>p</sub>, the shear force and bending moment are

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>V</mi><mo>(</mo><mi>x</mi><mo>)</mo><mo>=</mo>
<msub><mi>w</mi><mi>s</mi></msub>
<mo>(</mo>
<mfrac><msub><mi>L</mi><mi>p</mi></msub><mn>2</mn></mfrac>
<mo>−</mo><mi>x</mi><mo>)</mo>
</mrow>
</math>
</div>

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>M</mi><mo>(</mo><mi>x</mi><mo>)</mo><mo>=</mo>
<mfrac><msub><mi>w</mi><mi>s</mi></msub><mn>2</mn></mfrac>
<mi>x</mi><mo>(</mo><msub><mi>L</mi><mi>p</mi></msub><mo>−</mo><mi>x</mi><mo>)</mo>
</mrow>
</math>
</div>

The maximum bending moment occurs at the midpoint of the member, where the shear force is zero.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>M</mi><mtext>max</mtext></msub><mo>=</mo>
<mfrac>
<mrow><msub><mi>w</mi><mi>s</mi></msub><msubsup><mi>L</mi><mi>p</mi><mn>2</mn></msubsup></mrow>
<mn>8</mn>
</mfrac>
</mrow>
</math>
</div>

The maximum combined normal stress is therefore the sum of the axial tensile stress and the maximum tensile bending stress:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>σ</mi><mtext>max</mtext></msub><mo>=</mo>
<mfrac><mrow><mo>|</mo><mi>N</mi><mo>|</mo></mrow><mi>A</mi></mfrac>
<mo>+</mo>
<mfrac><mrow><msub><mi>M</mi><mtext>max</mtext></msub><mi>h</mi></mrow><mrow><mn>2</mn><mi>I</mi></mrow></mfrac>
</mrow>
</math>
</div>

For a yielding factor of safety of 2, the maximum combined normal stress should not exceed 138 MPa.

Rearranging the combined stress equation gives the minimum required area for a lower-chord member:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>A</mi><mo>≥</mo>
<mfrac>
<mrow><mn>6750</mn><mi>λ</mi></mrow>
<mrow>
<mn>138</mn><mo>−</mo>
<mfrac>
<mrow><msub><mi>M</mi><mtext>max</mtext></msub><mi>h</mi></mrow>
<mrow><mn>2</mn><mi>I</mi></mrow>
</mfrac>
</mrow>
</mfrac>
</mrow>
</math>
</div>

This relationship demonstrates that the minimum cross-sectional area of the lower chord depends on its moment of inertia and height, rather than solely on its axial force.

Although this combined-stress constraint was derived during the handwritten analysis, the final MATLAB implementation reported the combined normal stresses diagnostically rather than imposing them directly as optimization constraints.

The final reported lower-chord stresses remained below the modeled allowable normal stress.

### 5. Deflection Analysis: Unit-Load Method

[![Original unit-load method calculations and deflection constraints]({{ '/assets/images/IMG_7860.jpeg' | relative_url }})]({{ '/assets/images/IMG_7860.jpeg' | relative_url }})

*Figure 6. Original handwritten unit-load method formulation, axial and bending deformation sketches, joint displacement equations, and final displacement constraints. Click to enlarge.*

The displacement of the bridge consists of two principal contributions:

- Global deformation resulting from the axial elongation and contraction of the truss members.
- Local bending deformation of the lower-chord members under transverse loading.

I used the principle of virtual work to express these contributions in terms of the cross-sectional areas and moments of inertia of the members.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>δ</mi><mo>=</mo>
<munder><mo>∑</mo><mi>i</mi></munder>
<msubsup><mo>∫</mo><mn>0</mn><msub><mi>L</mi><mi>i</mi></msub></msubsup>
<mfrac>
<mrow><msub><mi>N</mi><mi>i</mi></msub><msub><mi>n</mi><mi>i</mi></msub></mrow>
<mrow><mi>E</mi><msub><mi>A</mi><mi>i</mi></msub></mrow>
</mfrac>
<mi>d</mi><mi>x</mi>
<mo>+</mo>
<munder><mo>∑</mo><mi>i</mi></munder>
<msubsup><mo>∫</mo><mn>0</mn><msub><mi>L</mi><mi>i</mi></msub></msubsup>
<mfrac>
<mrow><msub><mi>M</mi><mi>i</mi></msub><msub><mi>m</mi><mi>i</mi></msub></mrow>
<mrow><mi>E</mi><msub><mi>I</mi><mi>i</mi></msub></mrow>
</mfrac>
<mi>d</mi><mi>x</mi>
</mrow>
</math>
</div>

#### Global Truss Deflection

For a downward unit load at joint j, I calculated the virtual axial force n in each member. Since the axial forces are constant along each idealized truss member, the axial contribution simplifies to

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mi>j</mi></msub><mo>=</mo>
<munder><mo>∑</mo><mi>i</mi></munder>
<mfrac>
<mrow>
<msub><mi>N</mi><mi>i</mi></msub>
<msub><mi>n</mi><mrow><mi>i</mi><mi>j</mi></mrow></msub>
<msub><mi>L</mi><mi>i</mi></msub>
</mrow>
<mrow><mi>E</mi><msub><mi>A</mi><mi>i</mi></msub></mrow>
</mfrac>
</mrow>
</math>
</div>

The following table records the normalized virtual forces for the final geometry, with values given per individual member:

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

Grouping symmetric members gives the following expressions, with areas in mm² and downward displacements in mm.

For joints C and G:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mi>C</mi></msub><mo>=</mo>
<msub><mi>δ</mi><mi>G</mi></msub><mo>=</mo><mi>λ</mi><mo>(</mo>
<mfrac><mn>776.7803</mn><msub><mi>A</mi><mn>1</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>339.7678</mn><msub><mi>A</mi><mn>2</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>3</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>4</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>135.8696</mn><msub><mi>A</mi><mn>5</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>18.1159</mn><msub><mi>A</mi><mn>6</mn></msub></mfrac><mo>−</mo>
<mfrac><mn>14.3848</mn><msub><mi>A</mi><mn>7</mn></msub></mfrac>
<mo>)</mo>
</mrow>
</math>
</div>

For joint E:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mi>E</mi></msub><mo>=</mo><mi>λ</mi><mo>(</mo>
<mfrac><mn>776.7803</mn><msub><mi>A</mi><mn>1</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>679.5357</mn><msub><mi>A</mi><mn>2</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>3</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>352.1739</mn><msub><mi>A</mi><mn>4</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>36.2319</mn><msub><mi>A</mi><mn>6</mn></msub></mfrac><mo>+</mo>
<mfrac><mn>57.5393</mn><msub><mi>A</mi><mn>7</mn></msub></mfrac>
<mo>)</mo>
</mrow>
</math>
</div>

#### Local Bending Deflection

The global truss displacement equations determine the vertical displacement of the joints, but they do not account for the additional bending deformation occurring between the joints.

I therefore considered the lower-chord members CE and EG, where the largest combined displacement was expected to occur.

A virtual midpoint unit load gives m(x) = x/2 in the left half and (L<sub>p</sub> − x)/2 in the right half.

Integrating the bending virtual work gives the maximum local deflection of a simply supported beam under a uniformly distributed load:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mtext>local</mtext></msub><mo>=</mo>
<msubsup><mo>∫</mo><mn>0</mn><msub><mi>L</mi><mi>p</mi></msub></msubsup>
<mfrac>
<mrow><mi>M</mi><mo>(</mo><mi>x</mi><mo>)</mo><mi>m</mi><mo>(</mo><mi>x</mi><mo>)</mo></mrow>
<mrow><mi>E</mi><mi>I</mi></mrow>
</mfrac>
<mi>d</mi><mi>x</mi>
<mo>=</mo>
<mfrac>
<mrow><mn>5</mn><msub><mi>w</mi><mi>s</mi></msub><msubsup><mi>L</mi><mi>p</mi><mn>4</mn></msubsup></mrow>
<mrow><mn>384</mn><mi>E</mi><mi>I</mi></mrow>
</mfrac>
</mrow>
</math>
</div>

The total inner-panel midpoint displacement equals the average endpoint displacement plus this local contribution.

The final MATLAB model retains the handwritten coefficient 35.81, although direct substitution of E = 69 GPa and the stated self-weight coefficient gives 33.7385. I preserve the actual solver equation for reproducibility rather than silently changing it.

After incorporating the masses of the decking and transverse members, the final midpoint displacement equation becomes

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>δ</mi><mtext>mid</mtext></msub><mo>=</mo>
<mfrac>
<mrow><msub><mi>δ</mi><mi>C</mi></msub><mo>+</mo><msub><mi>δ</mi><mi>E</mi></msub></mrow>
<mn>2</mn>
</mfrac>
<mo>+</mo>
<mfrac>
<mrow><mn>35.81</mn><msub><mi>R</mi><mtext>total</mtext></msub></mrow>
<msub><mi>I</mi><mn>4</mn></msub>
</mfrac>
</mrow>
</math>
</div>

#### Deflection Constraints

Based on this analysis, I constrained the displacement at joint E and the combined axial and bending displacement at the midpoint of the inner lower-chord panels.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>|</mo><msub><mi>δ</mi><mi>E</mi></msub><mo>|</mo>
<mo>≤</mo><mn>25</mn><mspace width="0.3em"/><mtext>mm</mtext>
</mrow>
</math>
</div>

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mfrac>
<mrow><msub><mi>δ</mi><mi>C</mi></msub><mo>+</mo><msub><mi>δ</mi><mi>E</mi></msub></mrow>
<mn>2</mn>
</mfrac>
<mo>+</mo>
<mfrac>
<mrow><mn>35.81</mn><msub><mi>R</mi><mtext>total</mtext></msub></mrow>
<msub><mi>I</mi><mn>4</mn></msub>
</mfrac>
<mo>≤</mo><mn>25</mn><mspace width="0.3em"/><mtext>mm</mtext>
</mrow>
</math>
</div>

The inner-panel midpoint criterion ultimately governs the reported optimization.

### 6. Crossbeams and Decking

[![Original crossbeam and decking design calculations]({{ '/assets/images/IMG_7859.jpeg' | relative_url }})]({{ '/assets/images/IMG_7859.jpeg' | relative_url }})

*Figure 7. Original handwritten transverse connecting member and decking calculations, including material selection, free-body diagrams, bending stress analysis, component masses, and the decision to incorporate their weights into the final MATLAB optimization. Click to enlarge.*

One of the principal improvements over the first iteration was the inclusion of the structural components connecting the two longitudinal trusses and providing a pedestrian walking surface.

#### Transverse Connecting Members

Three 2 m long transverse aluminum bars connect the corresponding upper joints B, D and F.

Because the simplified loading model considers only vertical forces, it does not establish the actual axial demands on these transverse members. As a conservative nominal sizing assumption within the academic model, I used the largest axial force experienced by an individual longitudinal truss member, approximately 8.787 kN.

I selected solid square aluminum 6061-T6 sections and a yielding factor of safety of 3.

The allowable axial stress is therefore

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>σ</mi><mtext>allow</mtext></msub>
<mo>=</mo><mfrac><mn>276</mn><mn>3</mn></mfrac>
<mo>=</mo><mn>92</mn><mspace width="0.3em"/><mtext>MPa</mtext>
</mrow>
</math>
</div>

The minimum cross-sectional area is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>A</mi><mtext>min</mtext></msub>
<mo>=</mo><mfrac><mn>8787</mn><mn>92</mn></mfrac>
<mo>=</mo><mn>95.51</mn><mspace width="0.3em"/><msup><mtext>mm</mtext><mn>2</mn></msup>
</mrow>
</math>
</div>

This corresponds to a solid square side length of 9.77 mm. I rounded this to 10 mm, giving an axial yielding factor of safety of approximately 3.14.

The total mass of the three transverse members is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>m</mi><mtext>cross</mtext></msub>
<mo>=</mo><mn>3</mn><mo>(</mo><mn>2</mn><mo>)</mo>
<msup><mrow><mo>(</mo><mn>0.01</mn><mo>)</mo></mrow><mn>2</mn></msup>
<mo>(</mo><mn>2700</mn><mo>)</mo>
<mo>=</mo><mn>1.620</mn><mspace width="0.3em"/><mtext>kg</mtext>
</mrow>
</math>
</div>

#### Decking Material Selection

I selected solid Black Locust wood because of its relatively high bending strength, natural rot resistance, and suitability for a weight-sensitive outdoor structure.

The decking spans transversely across the full 2 m width and is supported continuously by the lower chords.

| Material property | Assumed value |
|---|---:|
| Density | 773 kg/m³ |
| Modulus of rupture | 133.8 MPa |
| Required bending factor of safety | 2 |
| Modeled allowable bending stress | 66.9 MPa |

The modulus of rupture is a bending failure strength rather than a true material yield stress. The values used here are representative academic design assumptions, not verified design allowables for graded structural lumber.

#### Decking Strength Analysis

I divided the deck into 1 m wide strips spanning the 2 m bridge width.

The uniformly distributed pedestrian pressure is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>q</mi><mo>=</mo>
<mfrac><mn>30000</mn><mrow><mn>12</mn><mo>×</mo><mn>2</mn></mrow></mfrac>
<mo>=</mo><mn>1250</mn>
<mspace width="0.3em"/><mtext>N/</mtext><msup><mtext>m</mtext><mn>2</mn></msup>
</mrow>
</math>
</div>

For a 1 m wide strip of decking with thickness t<sub>d</sub> in meters, the total distributed load includes both pedestrian loading and the self-weight of the wood.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>w</mi><mo>=</mo><mn>1250</mn><mo>+</mo>
<mn>7583.13</mn><msub><mi>t</mi><mi>d</mi></msub>
<mspace width="0.3em"/><mtext>N/m</mtext>
</mrow>
</math>
</div>

The maximum bending moment occurs at the midpoint of the simply supported strip.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>M</mi><mtext>max</mtext></msub><mo>=</mo>
<mfrac><mrow><mi>w</mi><msup><mi>L</mi><mn>2</mn></msup></mrow><mn>8</mn></mfrac>
<mo>=</mo><mn>625</mn><mo>+</mo>
<mn>3791.565</mn><msub><mi>t</mi><mi>d</mi></msub>
</mrow>
</math>
</div>

With a rectangular cross section and a strip width of 1 m, the bending-stress condition is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mfrac>
<mrow><mn>3750</mn><mo>+</mo><mn>22749.39</mn><msub><mi>t</mi><mi>d</mi></msub></mrow>
<msubsup><mi>t</mi><mi>d</mi><mn>2</mn></msubsup>
</mfrac>
<mo>≤</mo><mn>66.9</mn><mo>×</mo><msup><mn>10</mn><mn>6</mn></msup>
<mspace width="0.3em"/><mtext>Pa</mtext>
</mrow>
</math>
</div>

Solving the resulting quadratic inequality produces a minimum thickness of approximately 7.66 mm, which I rounded to 8 mm.

The total deck mass is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>m</mi><mtext>deck</mtext></msub>
<mo>=</mo><mn>773</mn><mo>(</mo><mn>0.008</mn><mo>)</mo>
<mo>(</mo><mn>12</mn><mo>)</mo><mo>(</mo><mn>2</mn><mo>)</mo>
<mo>=</mo><mn>148.416</mn><mspace width="0.3em"/><mtext>kg</mtext>
</mrow>
</math>
</div>

The resulting simplified bending factor of safety is approximately 2.18.

Deflection, concentrated loads, wood grade, moisture, durability and connection details require further checks. This thickness is not a practical decking specification without those checks.

#### Incorporating Additional Component Masses

At this stage of the design, I recognized that the mass of the decking and transverse members had not been included in my earlier truss self-weight calculations.

Rather than repeating the entire handwritten analysis, I incorporated these component masses directly into the MATLAB optimization formulation.

| Component | Mass (kg) |
|---|---:|
| Transverse connecting members | 1.620 |
| Black Locust decking | 148.416 |
| **Total fixed component mass** | **150.036** |

These component masses were held constant during the optimization of the longitudinal trusses.

## MATLAB Optimization

### Objective Function

After deriving the strength, self-weight and deflection relationships through hand calculations, I implemented the resulting constraint system in MATLAB.

The objective was to minimize the total bridge mass by selecting the cross-sectional dimensions of the seven symmetric member groups.

The length-weighted area sum derived previously is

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
<mn>7.81</mn><msub><mi>A</mi><mn>7</mn></msub>
</mrow>
</math>
</div>

The fixed component mass is 150.036 kg, so I introduced an equivalent total length-weighted area term:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>R</mi><mtext>total</mtext></msub>
<mo>=</mo><mi>R</mi><mo>+</mo>
<mfrac><mn>150.036</mn><mn>0.0054</mn></mfrac>
</mrow>
</math>
</div>

The resulting objective function is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mo>min</mo><mi>m</mi>
<mo>=</mo><mn>0.0054</mn><msub><mi>R</mi><mtext>total</mtext></msub>
</mrow>
</math>
</div>

The total structural dead weight is shared equally by the trusses and distributed over their 12 m spans.

This gives the updated load multiplier and dead load per lower chord:

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<mi>λ</mi><mo>=</mo><mn>1</mn><mo>+</mo>
<mn>1.7658</mn><mo>×</mo>
<msup><mn>10</mn><mrow><mo>−</mo><mn>6</mn></mrow></msup>
<msub><mi>R</mi><mtext>total</mtext></msub>
</mrow>
</math>
</div>

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>w</mi><mi>s</mi></msub><mo>=</mo>
<mn>2.20725</mn><mo>×</mo>
<msup><mn>10</mn><mrow><mo>−</mo><mn>6</mn></mrow></msup>
<msub><mi>R</mi><mtext>total</mtext></msub>
<mspace width="0.3em"/><mtext>N/mm</mtext>
</mrow>
</math>
</div>

### Initial Cross-Sectional Optimization

The initial area-based optimization demonstrated that strength and deflection constraints alone do not ensure realistic cross-sectional dimensions.

After incorporating the fixed component masses, the optimization could reconstruct a nearly 498 mm tall inner I-beam with a flange only 0.23 mm wide.

Although mathematically advantageous for increasing the moment of inertia relative to cross-sectional area, these proportions were not realistic.

This motivated a revision of the optimization formulation in which the individual cross-sectional dimensions were optimized directly rather than reconstructing the dimensions from optimized areas.

### Geometric Constraints and Final Optimization

I replaced the area-only optimization with direct optimization of 18 cross-sectional dimensions.

The five hollow circular section groups each have two independent dimensions: outside diameter and wall thickness.

The two I-beam groups each have four independent dimensions: flange width, section height, flange thickness and web thickness.

| Section | Dimension bounds (mm) | Proportion bounds |
|---|---|---|
| CHS | 25 ≤ D ≤ 150; 2 ≤ t ≤ 10 | 6 ≤ D/t ≤ 40 |
| I-beam | 25 ≤ b ≤ 100; 50 ≤ h ≤ 200; 3 ≤ t<sub>f</sub> ≤ 12; 2 ≤ t<sub>w</sub> ≤ 10 | 1 ≤ h/b ≤ 3; 1 ≤ t<sub>f</sub>/t<sub>w</sub> ≤ 2.5 |

Positive section geometry is maintained by these bounds and proportions (D > 2t, h > 2t<sub>f</sub> and b > t<sub>w</sub>).

The five axial area constraints and two displacement constraints were evaluated during each iteration. The lower-chord combined normal stresses were also calculated and reported for assessment of the resulting design.

MATLAB evaluates the cross-sectional areas and moments of inertia directly from the 18 dimensions at each iteration.

I used `fmincon` with sequential quadratic programming (SQP) to seek a feasible minimum. Global optimality is not established.

The resulting truss mass was 38.754 kg, with a total bridge mass of 188.790 kg.

These are continuous optimized dimensions rather than confirmed stock sizes.

The complete MATLAB optimization script is available [here]({{ '/Pratt_Truss_Optimization.m' | relative_url }}).

## Final Design and Results

### Final Geometry

The final bridge consists of two symmetric four-panel variable-height Pratt trusses separated by a distance of 2 m, with three transverse connecting members and a solid Black Locust walking surface.

| Geometric characteristic | Final value |
|---|---:|
| Bridge span | 12 m |
| Bridge width | 2 m |
| Maximum truss height | 3 m |
| Outer vertical height | 2.5 m |
| Panel length | 3 m |
| Panels per truss | 4 |
| Members per truss | 13 |
| Joints per truss | 8 |
| Transverse connecting members | 3 |
| Modeled decking thickness | 8 mm |

### Optimized Member Dimensions

All longitudinal truss members are nominal aluminum 6061-T6.

CHS sizes are outside diameter × wall thickness. I-beam sizes are flange width × height × flange thickness × web thickness, in mm.

| Group | Members | Section (mm) | Qty per truss | Length each (m) | Mass per truss (kg) |
|---|---|---|---:|---:|---:|
| 1 | AB, FH | CHS 25 × 2 | 2 | 3.905 | 3.047 |
| 2 | BD, DF | CHS 25 × 2 | 2 | 3.041 | 2.373 |
| 3 | AC, GH | I 25 × 50 × 3 × 2 | 2 | 3.000 | 3.856 |
| 4 | CE, EG | I 25 × 52.367 × 3 × 2 | 2 | 3.000 | 3.932 |
| 5 | BC, FG | CHS 25 × 2 | 2 | 2.500 | 1.951 |
| 6 | DE | CHS 25 × 2 | 1 | 3.000 | 1.171 |
| 7 | BE, EF | CHS 25 × 2 | 2 | 3.905 | 3.047 |
| **Total** | | | **13** | | **19.377** |

The final optimized circular hollow sections all reached their minimum allowed dimensions.

The inner lower-chord I-beams required a slightly greater height than the outer lower-chord I-beams to satisfy the governing displacement constraint.

### Final Internal Forces

The final bridge weight is 1852.033 N, giving a load multiplier of 1.061734444.

This increases the idealized truss forces by approximately 6.17% compared with the pedestrian-only load case.

| Members | Pedestrian only (kN) | Including dead load (kN) | Type |
|---|---:|---:|---|
| AB, FH | −8.787 | −9.329 | Compression |
| BD, DF | −7.603 | −8.073 | Compression |
| AC, GH | +6.750 | +7.167 | Tension |
| CE, EG | +6.750 | +7.167 | Tension |
| BC, FG | +3.750 | +3.982 | Tension |
| DE | +2.500 | +2.654 | Tension |
| BE, EF | +0.976 | +1.037 | Tension |

### Final Stress Results

The modeled normal-stress yielding factor of safety is calculated using the assumed aluminum yield strength of 276 MPa and the maximum reported normal stress in each member group.

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>FS</mi><mi>y</mi></msub>
<mo>=</mo>
<mfrac><mn>276</mn><msub><mi>σ</mi><mtext>max</mtext></msub></mfrac>
</mrow>
</math>
</div>

For purely axial members, the maximum normal stress is the magnitude of the axial force divided by the cross-sectional area. For the lower chord, the reported diagnostic stress includes both axial tension and local bending.

| Members | Area (mm²) | I (mm⁴) | Axial stress (MPa) | Bending stress (MPa) | Normal-stress FoS |
|---|---:|---:|---:|---:|---:|
| AB, FH | 144.51 | 9,628 | 64.554 | 0 | 4.276 |
| BD, DF | 144.51 | 9,628 | 55.862 | 0 | 4.941 |
| AC, GH | 238.00 | 97,147 | 30.112 | 22.341 | 5.262 |
| CE, EG | 242.73 | 108,120 | 29.525 | 21.024 | 5.460 |
| BC, FG | 144.51 | 9,628 | 27.551 | 0 | 10.018 |
| DE | 144.51 | 9,628 | 18.367 | 0 | 15.027 |
| BE, EF | 144.51 | 9,628 | 7.173 | 0 | 38.479 |

The minimum reported normal-stress yielding factor of safety is 4.276, occurring in the compression members AB and FH.

All reported normal stresses are below the modeled allowable stress of 138 MPa. The optimization is therefore governed primarily by the displacement and minimum dimensional constraints rather than the axial strength constraints.

### Final Deflection Results

Using the final MATLAB section dimensions and the previously derived deflection equations gives the following reconstructed displacement values:

| Location | Downward displacement (mm) |
|---|---:|
| Joint C | 12.34 |
| Joint E | 14.50 |
| Joint G | 12.34 |
| Midpoint of CE | ≈25.00 |
| Midpoint of EG | ≈25.00 |

The combined axial and local bending displacement of the inner lower-chord panels governs the reported optimization.

The maximum displacement over the full panel may occur away from the midpoint and was not directly constrained. The unequal endpoint displacements imply that the maximum is slightly greater than the midpoint value in this simplified model.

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

The deck accounts for approximately 78.6% of the modeled bridge mass.

The total bridge weight is 1852.033 N, while the bridge is designed for a modeled pedestrian load of 30,000 N. This corresponds to a pedestrian load to bridge weight ratio of approximately 16.2 : 1.

Connection plates, fasteners, railings, and further lateral bracing are not included in the modeled mass.

### Performance Against Design Requirements

| Requirement | Limit | Result | Status |
|---|---:|---:|---|
| Normal-stress yielding FoS | ≥ 2 | 4.276 minimum | Pass within modeled loading |
| Joint E deflection | ≤ 25 mm | 14.50 mm | Pass in model |
| Inner-panel midpoint deflection | ≤ 25 mm | ≈25.00 mm | At limit in model |
| Overall vertical deflection | ≤ 25 mm | Not fully checked | Unverified |
| Maximum truss height | 2–3 m | 3.0 m | Met |
| Bridge width | 2 m | 2.0 m | Met |
| Bridge span | 12 m | 12.0 m | Met |
| Self-weight | Included | 1.852 kN total | Included by approximation |
| Decking and transverse members | Included | 150.036 kg | Included |
| Buckling | Excluded from revised academic criteria | Not enforced | Outside optimization scope |

## Engineering Limitations and Further Development

The final design represents an optimized solution to the simplified academic problem. Although the modeled normal stresses and specified displacement constraints provide useful measures of performance, additional considerations would be necessary before developing the design into a practical pedestrian bridge.

### Compression-Member Stability

Buckling was considered during my first iteration but was removed from the required design criteria for the second iteration.

For a practical structural design, however, compression-member stability remains an essential consideration.

For an ideal pinned compression member, the Euler critical load is

<div style="overflow-x:auto;margin:1em 0;">
<math display="block" xmlns="http://www.w3.org/1998/Math/MathML">
<mrow>
<msub><mi>P</mi><mtext>cr</mtext></msub><mo>=</mo>
<mfrac>
<mrow><msup><mi>π</mi><mn>2</mn></msup><mi>E</mi><mi>I</mi></mrow>
<msup><mi>L</mi><mn>2</mn></msup>
</mfrac>
</mrow>
</math>
</div>

Applying this as an additional screening check to the final 25 × 2 mm tubes gives approximately 0.430 kN for AB/FH and 0.709 kN for BD/DF, compared with compressive forces of 9.329 and 8.073 kN.

| Compression members | Euler critical load (kN) | Modeled compressive force (kN) | Euler FoS |
|---|---:|---:|---:|
| AB, FH | 0.430 | 9.329 | 0.046 |
| BD, DF | 0.709 | 8.073 | 0.088 |

These results demonstrate that the optimized compression members would require substantial redesign before the bridge could satisfy practical stability requirements.

This additional screening is outside the revised academic optimization criteria but illustrates the importance of including all relevant failure modes when developing a real structure.

### Recommendations and Next Steps

1. **Reintroduce buckling as an enforced constraint for practical structural development.** Increase the compression-member inertia and investigate effective lengths and intermediate bracing.

2. **Verify the real load path and full deflection profile.** A continuously supported deck transfers pedestrian load along the lower chord; the current model treats pedestrian load as nodal and applies only dead load to local bending. Include both, check all panel locations, and evaluate shear and combined yielding.

3. **Redesign and verify decking and transverse restraint.** Check concentrated loads, wood serviceability, moisture and grading, and transverse-member stability. The strength-only dimensions do not establish satisfactory performance.

4. **Design connections and out-of-plane bracing.** Check pins, plates, net sections, bearing, shear and global lateral stability, and include their mass.

5. **Assess thermal movement and vibration.** Verify roller travel, support restraints and dynamic response to foot traffic before selecting final stock sections.

6. **Investigate alternative material and decking configurations.** Since the decking accounts for approximately 78.6% of the modeled bridge mass, improvements to the deck design could provide substantial opportunities for further mass reduction.

## Project Takeaways

This project allowed me to develop a structural design through multiple iterations, using the results of each analysis to inform subsequent engineering decisions.

The transition from the initial eight-panel Camelback truss to the four-panel Pratt truss demonstrated how changes in structural geometry can reduce member count, total member length, and internal force demands.

Grouping members according to symmetry simplified the optimization formulation, while expressing self-weight as a function of the cross-sectional dimensions allowed the relationship between structural mass and internal forces to be incorporated directly into the analysis.

The unit-load method provided a means of quantifying global truss deformation, while the lower-chord bending analysis demonstrated the importance of considering deformation between joints rather than solely at the joints themselves.

Finally, implementing the handwritten constraint system in MATLAB demonstrated the advantages of computational optimization, as well as the need to establish realistic geometric bounds and carefully evaluate which physical limitations are represented by the mathematical model.

The main lesson from this project was that minimizing mass is meaningful only when the constraint system represents the relevant failure modes and realistic geometry. The final MATLAB result is a useful preliminary optimization, but additional stability and serviceability considerations would need to be incorporated before developing a practical bridge design.

## References

1. ENGRD 2020, Fall 2026, portfolio project brief (course-provided requirements).
2. Original handwritten second-iteration design notes, reproduced throughout this project and linked individually below.
3. [Final MATLAB optimization script]({{ '/Pratt_Truss_Optimization.m' | relative_url }}).
4. [USDA Forest Products Laboratory, Wood Handbook](https://research.fs.usda.gov/treesearch/62200), general reference for wood engineering properties. The numerical Black Locust inputs are the representative assumptions used in the project, not verified graded-lumber design values.
5. [MathWorks, fmincon documentation](https://www.mathworks.com/help/optim/ug/fmincon.html).

### Original Handwritten Design Documentation

- [Second-iteration design objectives and bridge geometry]({{ '/assets/images/IMG_7864.jpeg' | relative_url }})
- [Free-body diagrams and internal force analysis]({{ '/assets/images/IMG_7865.jpeg' | relative_url }})
- [Material and cross-sectional selection]({{ '/assets/images/IMG_7863.jpeg' | relative_url }})
- [Self-weight and recalculated axial forces]({{ '/assets/images/IMG_7862.jpeg' | relative_url }})
- [Lower-chord bending moment and stress constraints]({{ '/assets/images/IMG_7861.jpeg' | relative_url }})
- [Unit-load method and deflection constraints]({{ '/assets/images/IMG_7860.jpeg' | relative_url }})
- [Crossbeams and decking]({{ '/assets/images/IMG_7859.jpeg' | relative_url }})

**AI assistance disclosure:** ChatGPT was used during the design dialogue to generate and revise MATLAB code, interpret numerical results, and prepare this portfolio narrative from the supplied handwritten notes and MATLAB output. The original handwritten design calculations are reproduced throughout the project as supporting evidence.
