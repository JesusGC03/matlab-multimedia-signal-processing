# MATLAB & Simulink Multimedia Signal Processing Suite

<div align="center">

![MATLAB](https://img.shields.io/badge/MATLAB-R2026a-0076A8?style=for-the-badge&logo=mathworks&logoColor=white)
![Simulink](https://img.shields.io/badge/Simulink-DVB--C_PHY-D95319?style=for-the-badge&logo=mathworks&logoColor=white)
![DSP](https://img.shields.io/badge/Domain-Image_%26_Video_DSP-2E8B57?style=for-the-badge)

</div>

Digital image processing, video compression algorithms, real-time chroma keying, and **DVB-C** physical-layer telecommunications simulation developed in **MATLAB** and **Simulink**.

Developed as part of the **Network & Service Engineering (IRyS)** curriculum at **Escuela Politécnica Superior (Universidad de Alcalá)**, complementing official **MathWorks** certifications in MATLAB programming.

---

## 🎯 Key Signal Processing Competencies

* **Color Spaces & Chroma Subsampling:** Matrix-based RGB $\leftrightarrow$ YCbCr conversion and chrominance decimation/interpolation (`4:4:4`, `4:2:2`, `4:2:0`).
* **JPEG/MPEG Transform Coding:** 2D Discrete Cosine Transform (`dct2`/`idct2`), luminance/chrominance quantization tables (`matrizQ`), ZigZag block scanning, and Run-Length Encoding (`codRLC`/`decodRLC`).
* **Chroma Keying Algorithms:** Static and adaptive dynamic background segmentation (`chromaStaticProcessor`, `chromaDynamicProcessor`) over video frame sequences.
* **Cable Digital Broadcasting (DVB-C PHY):** End-to-end Simulink model (`irysdvbc.slx`) simulating Reed-Solomon FEC, convolutional interleaving, 64-QAM modulation, AWGN channel degradation, and MER/BER/EVM performance metrics.

---

## 📁 Repository Structure

```text
matlab-multimedia-signal-processing/
├── 01-chroma-subsampling/           # RGB <-> YCbCr conversion & 4:4:4 / 4:2:2 / 4:2:0 resampling
├── 02-video-compression-dct-rlc/    # 2D-DCT, quantization, ZigZag ordering, RLC codec & YUV tools
├── 03-chroma-keying/                # Static & dynamic video chroma keying processors & MP4 pipeline
└── 04-dvbc-simulink-modulation/     # DVB-C Simulink PHY model (`irysdvbc.slx`), init script & Live Script
```

---

## 🔬 Module Breakdown

### 1. Color Space Conversion & Subsampling (`01-chroma-subsampling`)
- **`RGB2YCbCr.m` / `YCbCr2RGB.m`:** ITU-R BT.601 color space transformations.
- **`conv444to420.m`, `conv444to422.m`, `conv420to444.m`, `conv422to444.m`:** Chrominance subsampling and multi-method upsampling (`nearest`, `bilinear`, `bicubic`) with validation suite (`Test_1_1.m`–`Test_1_7.m`).

### 2. DCT & Run-Length Video Compression (`02-video-compression-dct-rlc`)
- **`dct2.m`, `idct2.m`, `dctQ.m`, `idctQ.m`:** Block-wise 8$\times$8 2D-DCT and quantization scaling.
- **`ZigZag.m` / `iZigZag.m` & `codRLC.m` / `decodRLC.m`:** Entropy preparation and lossless Run-Length Coding with compression ratio estimation (`estimaTamanoCodificacion.m`, `estimaBytes.m`).
- **Raw Video I/O:** `readRGB.m`, `writeRGB.m`, `readYUV420.m`, `writeYUV420.m`, `playSequence.m`.

### 3. Static & Dynamic Chroma Keying (`03-chroma-keying`)
- **`chromaStaticProcessor.m`:** Fixed threshold green/blue-screen keying in YCbCr chroma space.
- **`chromaDynamicProcessor.m`:** Adaptive segmentation refining edge blending and foreground extraction across frames (`convertMP4ToRGB.m`, `run_chroma.m`).

### 4. DVB-C Communications Simulation (`04-dvbc-simulink-modulation`)
- **`irysdvbc.slx` & `irysdvbc_init.m`:** Simulink transceiver model implementing QAM constellation mapping, channel noise injection, and receiver synchronization.
- **`IRyS_P4_VOLUNTARIA_DVBC.mlx`:** Interactive analysis of bit error rate (BER), constellation diagrams, and channel capacity.

---

## 👤 Author

**Jesús Gay Canelada**  
Telematics Engineering Student @ Universidad de Alcalá (UAH)  
- LinkedIn: [linkedin.com/in/jesus-gay](https://www.linkedin.com/in/jesus-gay)  
- GitHub: [@JesusGC03](https://github.com/JesusGC03)  
- Email: [jgaycanelada@gmail.com](mailto:jgaycanelada@gmail.com)
