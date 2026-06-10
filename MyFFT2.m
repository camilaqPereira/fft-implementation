% ==========================================================
% Arquivo: MyFFT2.m
% Autor: Camila Boa Morte
% Data: Junho de 2026
%
% Descrição: Esta função implementa de forma recursiva a
% Transformada Rápida de Fourier de raiz 2 por meio da
% decimação na frequência.
%
% Parametros de entrada:
% x: amostras do sinal complexo
%
% Parametros de saída:
% X: FFT calculada
% Sums: número de somas realizadas
% Mults: número de multiplicações realizadas


% ==========================================================


function [X, Sums, Mults] = MyFFT2(x)

  N = length(x);    %Tamanho do vetor de amostras
  M = N/2;    %Metade do tamanho do vetor de amostras

  % Passo 1: caso base quando o vetor contém apenas uma amostra
  if (N==1)
    X = x;
    Sums = 0;
    Mults = 0;
    return;
  endif

  % Passo 2: construção dos sinais intermediários
  S_even = zeros(1, M);   % Vetor do sinal intermediário par
  S_odd = zeros(1, M);    % Vetor do sinal intermediário ímpar

  Sums = 0;
  Mults = 0;

  for n=1:M

    W_factor = exp((-2i * pi * (n - 1)) / N);

    S_even(n) = x(n) + x(n + M);
    S_odd(n) = (x(n) - x(n + M)) * W_factor;

    Sums = Sums + 2;
    Mults = Mults + 1;
  endfor

  % Chamadas recursivas
  [X_even, Sums_even, Mults_even] = MyFFT2(S_even);
  [X_odd, Sums_odd, Mults_odd] = MyFFT2(S_odd);

  % Reconstrução do espectro
  X = zeros(1, N);
  X(1:2:end) = X_even;
  X(2:2:end) = X_odd;

  Sums = Sums + Sums_even + Sums_odd;
  Mults = Mults + Mults_even + Mults_odd;
  return;

endfunction

