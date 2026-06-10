% ==========================================================
% Arquivo: main.m
% Autor: Camila Boa Morte
% Data: Junho de 2026
%
% Descrição: Este arquivo implementa a análise comparativa
% (tabular e gráfica) da DFT direta, FFT-DT e FFT-DF

% ==========================================================

% Limpeza de ambiente
close all; clear all; clc;


% ==========================================
% DEFINIÇÃO E AMOSTRAGEM DO SINAL DE TESTE
% ==========================================

fs = 5000;    % Frequência de amostragem
Ts = 1/fs;    % Período de amostragem

t = 0:Ts:1-Ts;  % Vetor de amostragem
x_n = cos(2*pi*100*t) + 3*sin(2*pi*250*t) + 5*cos(2*pi*750*t) + 7*sin(2*pi*1000*t) + 9*cos(2*pi*1500*t);

% ==========================================
% CÁLCULO DAS TRANSFORMADAS COM DIFERENTES
% JANELAMENTOS
% ==========================================

disp(' ');
disp('======================================================================');
disp('         COMPARATIVO DE COMPLEXIDADE COMPUTACIONAL             ');
disp('======================================================================');
disp(' Algoritmo       |   N  |   # Somas      | # Multiplicações   ');
disp('----------------------------------------------------------------------');

for k = 6:10

  % Definição dos sinais truncados
  N = 2^k;
  x_wind = x_n(1:N);

  x_padded = [x_wind, zeros(1, N)];
  N_padded = length(x_padded);

  % Cálculo das respectivas DFT, FFT-DT e FFT-DF
  [dft_x, sums_dft, mults_dft] = MyDFT(x_wind);
  [dft_x_padded, sums_dft_padded, mults_dft_padded] = MyDFT(x_padded);

  [fft1_x, sums_fft1, mults_fft1] = MyFFT1(x_wind);
  [fft1_x_padded, sums_fft1_padded, mults_fft1_padded] = MyFFT1(x_padded);

  [fft2_x, sums_fft2, mults_fft2] = MyFFT2(x_wind);
  [fft2_x_padded, sums_fft2_padded, mults_fft2_padded] = MyFFT2(x_padded);

  % Centralizando os espectros em zero
  dft_x = fftshift(dft_x);
  dft_x_padded = fftshift(dft_x_padded);
  fft1_x = fftshift(fft1_x);
  fft1_x_padded = fftshift(fft1_x_padded);
  fft2_x = fftshift(fft2_x);
  fft2_x_padded = fftshift(fft2_x_padded);

  % Display da complexidade computacional
  fprintf(' DFT (Original)  | %-4d | %-16d | %-22d\n', N, sums_dft, mults_dft);
  fprintf(' DFT (Padding)   | %-4d | %-16d | %-22d\n', N_padded, sums_dft_padded, mults_dft_padded);
  disp('----------------------------------------------------------------------');
  fprintf(' FFT-DT (Orig.)  | %-4d | %-16d | %-22d\n', N, sums_fft1, mults_fft1);
  fprintf(' FFT-DT (Pad.)   | %-4d | %-16d | %-22d\n', N_padded, sums_fft1_padded, mults_fft1_padded);
  disp('----------------------------------------------------------------------');
  fprintf(' FFT-DF (Orig.)  | %-4d | %-16d | %-22d\n', N, sums_fft2, mults_fft2);
  fprintf(' FFT-DF (Pad.)   | %-4d | %-16d | %-22d\n', N_padded, sums_fft2_padded, mults_fft2_padded);
  disp('======================================================================');
  disp(' ');

  % Plot dos espectros de magnitude
  freq_hz = (-N/2 : (N/2) - 1) * (fs/N);
  freq_hz_pad = (-N_padded/2 : (N_padded/2) - 1) * (fs/N_padded);

  figure(k);
  subplot(3, 2, 1);
  plot(freq_hz, (abs(dft_x)));
  #stem(freq_hz, (abs(dft_x)), 'b', 'filled');
  title(sprintf('DFT - Sinal Original (N={%d})', N));
  xlabel('Frequência (Hz)'); ylabel('Magnitude'); grid on;

  subplot(3, 2, 3);
  plot(freq_hz, (abs(fft1_x)));
  #stem(freq_hz, (abs(fft1_x)), 'b', 'filled');
  title(sprintf('FFT DT - Sinal Original (N={%d})', N));
  xlabel('Frequência (Hz)'); ylabel('Magnitude'); grid on;

  subplot(3, 2, 5);
  plot(freq_hz, (abs(fft2_x)));
  #stem(freq_hz, (abs(fft2_x)), 'b', 'filled');
  title(sprintf('FFT DF - Sinal Original (N={%d})', N));
  xlabel('Frequência (Hz)'); ylabel('Magnitude'); grid on;


  subplot(3, 2, 2);
  plot(freq_hz_pad, (abs(dft_x_padded)));
  #stem(freq_hz_pad, (abs(dft_x_padded)), 'b', 'filled');
  title(sprintf('DFT - Com Zero-Padding (N={%d})', N_padded));
  xlabel('Frequência (Hz)'); ylabel('Magnitude'); grid on;

  subplot(3, 2, 4);
  plot(freq_hz_pad, (abs(fft1_x_padded)));
  #stem(freq_hz_pad, (abs(fft1_x_padded)), 'b', 'filled');
  title(sprintf('FFT DT - Com Zero-Padding (N={%d})', N_padded));
  xlabel('Frequência (Hz)'); ylabel('Magnitude'); grid on;

  subplot(3, 2, 6);
  plot(freq_hz_pad, (abs(fft2_x_padded)));
  #stem(freq_hz_pad, (abs(fft2_x_padded)), 'b', 'filled');
  title(sprintf('FFT DIF - Com Zero-Padding (N={%d})', N_padded));
  xlabel('Frequência (Hz)'); ylabel('Magnitude'); grid on;

  % Plot do espectro de fase
  figure(k-5);
  subplot(3, 2, 1);
  plot(freq_hz, rad2deg(angle(dft_x)));
  #stem(freq_hz, rad2deg(angle(dft_x)), 'b', 'filled');
  title(sprintf('Fase - DFT - Sinal Original (N={%d})', N));
  xlabel('Frequência (Hz)'); ylabel('Fase (°)'); grid on;

  subplot(3, 2, 3);
  plot(freq_hz, rad2deg(angle(fft1_x)));
  #stem(freq_hz, rad2deg(angle(fft1_x)), 'b', 'filled');
  title(sprintf('Fase - FFT DT - Sinal Original (N={%d})', N));
  xlabel('Frequência (Hz)'); ylabel('Fase (°)'); grid on;

  subplot(3, 2, 5);
  plot(freq_hz, rad2deg(angle(fft2_x)));
  #stem(freq_hz, rad2deg(angle(fft2_x)), 'b', 'filled');
  title(sprintf('Fase - FFT DF - Sinal Original (N={%d})', N));
  xlabel('Frequência (Hz)'); ylabel('Fase (°)'); grid on;


  subplot(3, 2, 2);
  plot(freq_hz_pad, rad2deg(angle(dft_x_padded)));
  #stem(freq_hz_pad, rad2deg(angle(dft_x_padded)), 'b', 'filled');
  title(sprintf('Fase - DFT - Com Zero-Padding (N={%d})', N_padded));
  xlabel('Frequência (Hz)'); ylabel('Fase (°)'); grid on;

  subplot(3, 2, 4);
  plot(freq_hz_pad, rad2deg(angle(fft1_x_padded)));
  #stem(freq_hz_pad, rad2deg(angle(fft1_x_padded)), 'b', 'filled');
  title(sprintf('Fase - FFT DT - Com Zero-Padding (N={%d})', N_padded));
  xlabel('Frequência (Hz)'); ylabel('Fase (°)'); grid on;

  subplot(3, 2, 6);
  plot(freq_hz_pad, rad2deg(angle(fft2_x_padded)));
  #stem(freq_hz_pad, (abs(fft2_x_padded)), 'b', 'filled');
  title(sprintf('Fase - FFT DIF - Com Zero-Padding (N={%d})', N_padded));
  xlabel('Frequência (Hz)'); ylabel('Fase (°)'); grid on;



endfor




