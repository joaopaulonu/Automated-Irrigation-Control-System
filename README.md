# ⚙️ Digital Systems Design Projects (Quartus & VHDL)

![Language](https://img.shields.io/badge/Language-VHDL-blue)
![Tool](https://img.shields.io/badge/Tool-Quartus%20Prime%20Lite-lightgrey)
![Category](https://img.shields.io/badge/Category-Digital%20Systems-brightgreen)
![Status](https://img.shields.io/badge/Status-In%20Progress-yellow)
![FPGA](https://img.shields.io/badge/FPGA-Intel%20Altera-purple)

---

## 📄 Overview

This repository contains the development of an **Automated Irrigation Control System**, a digital logic project designed to manage water distribution based on soil dryness levels.

The system processes a 3-bit input configuration—representing a 2-bit integer and a 1-bit decimal (0.5 increments)—to determine the irrigation duration. It features a real-time visual interface including a countdown timer and a loading animation to indicate the remaining operational time.

[cite_start]This project was developed for the **Digital Systems Design** course in the **Computer Engineering program at Pontifical Catholic University of Campinas (PUC-Campinas)**[cite: 5, 6].

---

## 🧠 What is Quartus Prime Lite?

**Quartus Prime Lite** is a free FPGA development environment provided by **Intel (formerly Altera)**.  
It is used to design, simulate, and synthesize digital circuits for FPGA devices.

### Quartus Prime allows you to:

- Design digital circuits using **schematic diagrams** - Write hardware descriptions using **VHDL or Verilog** - Compile and synthesize hardware logic  
- Simulate circuits using **ModelSim / QuestaSim** - Generate FPGA configuration files (bitstreams)  
- Analyze timing, logic utilization, and hardware constraints  

---

## 🚀 Key Skills Demonstrated

The irrigation system project demonstrates:

- **Input Logic Processing:** Handling multi-bit inputs to represent physical states (dryness levels).
- **Sequential Logic Design:** Implementing counters and state machines for the countdown timer and loading animation.
- **Visual Feedback Modeling:** Designing logic for 7-segment displays or LED matrices to show real-time progress.
- **Hardware-Software Abstraction:** Translating environmental requirements into RTL hardware models.
- **Timing Analysis:** Mapping specific dryness levels to distinct clock-driven time intervals.

---

## 🛠️ Technologies & Tools

| Category | Detail |
| :--- | :--- |
| **HDL Language** | VHDL |
| **FPGA Toolchain** | Quartus Prime Lite |
| **Simulator** | ModelSim-Altera |
| **Documentation** | Markdown |
| **Logic Type** | Combinational & Sequential |

---

## 💡 Concepts Covered

- **Dryness Level Mapping:** 2-bit integer + 0.5 decimal input logic.
- **Dynamic Counters:** Countdown systems that adjust speed/duration based on input values.
- **Loading Animations:** Sequential LED/Display logic to represent "Time Remaining" visually.
- **FSM (Finite State Machines):** Managing the transitions between IDLE, IRRIGATING, and COMPLETED states.
- **FPGA Resource Management:** Efficient use of logic gates and registers to maintain synchronization.

---

## 🎓 Course Information

| Detail | Value |
| :--- | :--- |
| **Course** | Digital Systems Design (Projetos de Sistemas Digitais) |
| **Institution** | [cite_start]Pontifical Catholic University of Campinas (PUC-Campinas) [cite: 4] |
| **Program** | Computer Engineering |
| **Semester** | [cite_start]1st Semester 2026 [cite: 6] |

---

## 🚀 How to Run the Projects

1. Install **Quartus Prime Lite** from Intel’s official website.  
2. Open the project folder in Quartus.  
3. Compile the project (`Processing > Start Compilation`).  
4. Run simulations using **ModelSim** to verify the countdown and animation logic.  
5. Observe the waveform analysis to ensure time intervals match the dryness levels.  

---

## 📬 Contact Me

<div align="center"> 
  <a href="https://www.linkedin.com/in/nunes-andrade" target="_blank"><img src="https://img.shields.io/badge/-LinkedIn-%230077B5?style=for-the-badge&logo=linkedin&logoColor=white"></a>
  <a href="https://instagram.com/jp_nunes.andrade" target="_blank"><img src="https://img.shields.io/badge/-Instagram-%23E4405F?style=for-the-badge&logo=instagram&logoColor=white"></a>
  <a href="mailto:jpnunesandrade26@gmail.com"><img src="https://img.shields.io/badge/-Gmail-%23333?style=for-the-badge&logo=gmail&logoColor=white"></a>
  <a href="https://www.alura.com.br/indica-dev/jpnunesandrade26" target="_blank"><img src="https://img.shields.io/badge/Alura-0077B5?style=for-the-badge&logo=alura&logoColor=white"></a> 
</div>
