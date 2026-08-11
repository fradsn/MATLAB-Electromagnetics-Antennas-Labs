# 📡 MATLAB Electromagnetic Wave Propagation & Antenna Theory Suite

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![University](https://img.shields.io/badge/University-Universit%C3%A0%20della%20Calabria-blue)](https://www.unical.it/)
[![Language](https://img.shields.io/badge/Language-MATLAB-orange.svg)](https://www.mathworks.com/products/matlab.html)

A comprehensive suite of 14 MATLAB laboratory projects developed for the **Antennas and Propagation** course (MSc in Telecommunication Engineering, A.Y. 2025/2026).  
**Author:** Francesco Desando  

---

## 📌 Repository Overview

This repository provides full theoretical formulations, analytical models, MATLAB scripts, and 2D/3D graphical outputs covering fundamental electrodynamics, plane wave reflection/refraction, wire antennas, ground plane interaction via Image Theory, mutual impedance coupling, and aperture antenna beam steering.

---

## 📑 Table of Contents

| Part | Section & Topic | Core Physical / Mathematical Concepts |
| :---: | :--- | :--- |
| **I** | **[01. Scalar Potential & Gradient](#1-scalar-potential--gradient)** | Vector calculus, $\nabla V$, `surf` & `quiver` spatial mapping |
| | **[02. Normal Incidence on Media Interface](#2-normal-incidence-on-an-interface)** | Fresnel reflection ($\Gamma$) & transmission ($\tau$) coefficients |
| | **[03. Wave Propagation & Dynamic Animation](#3-propagation--animation)** | Standing waves, phase velocity $v_p$, spatial wavelength $\lambda$ shift |
| | **[04. Normal Incidence on Lossy Media](#4-normal-incidence-on-a-dissipative-medium)** | Complex permittivity $\epsilon_c$, attenuation constant $\alpha$, skin effect |
| | **[05. Oblique Incidence & Brewster's Angle](#5-oblique-incidence--brewsters-angle)** | TE/TM polarization, Snell's Law, Brewster angle $\theta_B$, 2D phase maps |
| **II** | **[06. Infinitesimal Dipole Pattern](#6-radiation-pattern-of-the-infinitesimal-dipole)** | Far-field spherical radiation, E-plane (figure-of-8) & H-plane (circle) |
| | **[07. Finite Wire Antenna Radiation](#7-radiation-pattern-of-a-wire-antenna)** | Sinusoidal current distribution, L'Hôpital singularity removal, $L/\lambda$ scaling |
| | **[08. Dipole Over Infinite PEC Ground Plane](#8-infinitesimal-dipole-over-a-pec-ground-plane)** | Image Theory, Array Factor $AF(\theta)$, multipath interference lobes |
| | **[09. Radiation Resistance vs. Height](#9-radiation-resistance-as-a-function-of-height)** | Mutual coupling dynamics, asymptotic limits ($h \to 0 \implies 2R_0$, $h \to \infty \implies R_0$) |
| | **[10. 3D Radiation Solid Comparison](#10-3d-radiation-solid-comparison)** | Isotropic source (sphere) vs. Hertzian dipole (toroid) directivity gain |
| | **[11. Directivity & Maximum Directivity](#11-directivity-and-maximum-directivity)** | Numerical Poynting vector integration, dBi gain scaling vs. electrical length |
| | **[12. Mutual Impedance in Coupled Networks](#12-mutual-impedance-in-coupled-antenna-networks)** | Lorentz Reciprocity ($Z_{12}=Z_{21}$), Cosine/Sine integrals, parasitic elements |
| **III**| **[13. Aperture Tapering Effects](#13-aperture-antennas---tapering-effects)** | Fourier Transform relation, Main-lobe width vs. Side-Lobe Level (SLL) trade-off |
| | **[14. Aperture Beam Steering via Phase Taper](#14-aperture-antennas---beam-steering)** | Electronic beam steering ($\theta_0 = 45^\circ$), progressive phase shift, HPBW/FNBW |

---

## 📐 Part I: Electromagnetic Fundamentals & Wave Propagation

### 1. Scalar Potential & Gradient
Computes the vector gradient field $\nabla V(x,y,z) = \frac{\partial V}{\partial x}\hat{x} + \frac{\partial V}{\partial y}\hat{y} + \frac{\partial V}{\partial z}\hat{z}$ for $V(x,y,z) = 3yx^2 - yz$. Visualizes the potential surface (`surf`) and directional gradient vectors (`quiver`) at $z=0$.

### 2 & 3. Normal Incidence & Dynamic Wave Animation
Models plane wave propagation across a dielectric boundary ($z=0$). Calculates intrinsic impedances ($\eta_1, \eta_2$), reflection ($\Gamma$), and transmission ($\tau$) coefficients. Implements time-domain animations to demonstrate standing wave formation in Medium 1 and wavelength compression across media.

### 4. Normal Incidence on Dissipative Media
Extends the interface model to lossy conductors ($\sigma > 0$) using complex permittivity $\epsilon_{2c} = \epsilon_2 - j\frac{\sigma}{\omega}$ and propagation constant $k_{2c} = \beta_2 - j\alpha_2$. Demonstrates exponential amplitude decay $e^{-\alpha z}$ and phase shifts in $\Gamma$ and $\tau$.

### 5. Oblique Incidence, Polarization & Brewster's Angle
Analyzes TE (perpendicular) and TM (parallel) oblique wave reflection/refraction on soil ($\epsilon_{r2}=4$). Evaluates Snell's Law and determines Brewster's angle $\theta_B = \arctan(n_2/n_1)$ where $\Gamma_\parallel = 0$. Includes 2D spatial phase mapping of wavefronts.

$$\theta_B = \arcsin\left(\frac{n}{\sqrt{n^2+1}}\right), \quad n = \sqrt{\frac{\epsilon_2}{\epsilon_1}}$$

---

## 🛈 Part II: Wire Antennas, Image Theory & Coupled Networks

### 6 & 7. Infinitesimal & Finite Wire Antennas
Computes far-field radiation patterns for Hertzian dipoles ($I_0 \Delta z$) and finite-length wire antennas carrying a sinusoidal current distribution $I(z') = I_0 \sin[k(l - |z'|)]$. Uses numerical singularity handling via L'Hôpital's rule at $\theta = 0, \pi$:

$$\lim_{\theta \to 0} h(\theta) = \frac{k l^2}{2}$$

### 8 & 9. Dipole Above PEC Plane & Radiation Resistance
Applies **Image Theory** to model a dipole at height $h$ above a PEC ground plane, forming a 2-element array factor $AF(\theta) = 2 \cos(kh \cos\theta)$. Evaluates the damped oscillatory behavior of radiation resistance $R_r(h)$:

$$R_r(h) = 2R_0 \left[ \frac{1}{3} - \frac{\cos(2kh)}{(2kh)^2} + \frac{\sin(2kh)}{(2kh)^3} \right]$$

* **Minimal clearance ($h \to 0$):** $R_r \to 2R_0$ (constructive mutual coupling).
* **Infinite separation ($h \to \infty$):** $R_r \to R_0$ (isolated free-space resistance).

### 10 & 11. Directivity & 3D Spatial Comparison
Compares isotropic spherical patterns against toroidal dipole solids. Computes maximum directivity $D_M$ via numerical Poynting vector integration over $4\pi$ steradians:

$$D_M = \frac{4\pi r^2 S_{\max}}{P_{rad}}, \quad P_{rad} = 2\pi r^2 \int_0^\pi S(\theta) \sin\theta \, d\theta$$

### 12. Mutual Impedance in Coupled Antenna Networks
Evaluates mutual resistance $R_{12}$ and reactance $X_{12}$ between parallel $\lambda/2$ dipoles using Cosine $Ci(u)$ and Sine $Si(u)$ integrals. Applies the Lorentz Reciprocity Theorem ($Z_{12} = Z_{21}$) and models parasitic element excitation ($I_2 = -I_1 \frac{Z_{12}}{Z_{22}}$).

---

## 🪟 Part III: Aperture Antennas, Tapering & Beam Steering

### 13 & 14. Aperture Distributions, Tapering Trade-Off & Beam Steering
Analyzes a 1D continuous linear aperture ($a = 10\lambda$) across 6 field distributions $E_a(x)$: **Uniform, Elliptic, Parabolic, Cosine, Triangular, and Raised Cosine**. Evaluates the fundamental spatial Fourier Transform relationship:

$$E(r,\theta) = -\hat{y} e^{-jkr} \int_{-a/2}^{a/2} E_a(x) e^{-jkx \sin\theta} \, dx$$

#### Key Findings (Aperture Performance Comparison):
* **Uniform Distribution:** Narrowest beamwidth ($\text{HPBW} = 5.23^\circ$, $\text{FNBW} = 11.53^\circ$) but highest side-lobes ($\text{SLL} = -13.26\text{ dB}$).
* **Tapered Distributions:** Smoothing the field to zero at the edges dramatically suppresses side-lobes (down to $\text{SLL} = -31.47\text{ dB}$ for Raised Cosine) at the expense of main-lobe broadening ($\text{HPBW} = 8.29^\circ$).
* **Beam Steering:** Applying a linear phase taper $E'_a(x) = E_a(x) e^{j k x \sin\theta_0}$ electronically steers the main beam to $\theta_0 = 45^\circ$ without physical rotation.

---

## 🛠️ Usage & Prerequisites

* **Environment:** MATLAB R2021a or newer (Symbolic Math Toolbox recommended).
* **Execution:** Open any `.m` file in its respective directory and run. User inputs for frequency, media parameters, and antenna dimensions are prompted via the Command Window.
