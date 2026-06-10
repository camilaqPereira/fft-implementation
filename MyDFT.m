% ==========================================================
% Arquivo: MyDFT1.m
% Autor: Camila Boa Morte
% Data: Junho de 2026
%
% Descrição: Esta função implementa a Transformada Discreta
% de Fourier (DFT) com base na definição matemática
%
% Parametros de entrada:
% x: amostras do sinal complexo
%
% Parametros de saída:
% X: DFT calculada
% Sums: número de somas complexas realizadas
% Mults: número de multiplicações complexas realizadas


% ==========================================================

function [X, Sums, Mults] = MyDFT(x)
  % ===========================
  % DETERMINAÇÃO DE PARÂMETROS
  % ===========================

  N = length(x);    %Tamanho do vetor de amostras

  X = zeros(1, N);  % Vetor de saída complexo contendo X[k]
  n = 0:N-1;        % Vetor de índices de amostras (n = 0, ..., N-1)

  Sums = 0;
  Mults = 0;

  % ===========================
  % CÁLCULO DE X[k]
  % ===========================
  for index=1:N
    k = index-1;    %Correção de índice para o cálculo do fator de giro

    X(index) = sum(x .* exp((-2i * pi * k * n) / N));

    Mults = Mults + N;
    Sums = Sums + (N - 1);

  endfor
  return;
endfunction
