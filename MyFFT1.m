% ==========================================================
% Arquivo: MyFFT1.m
% Autor: Camila Boa Morte
% Data: Junho de 2026
%
% Descrição: Esta função implementa de forma recursiva a
% Transformada Rápida de Fourier de raiz 2 por meio da
% decimação no tempo. O número de decomposições é limitado
% em quatro.
%
% Parametros de entrada:
% x: amostras do sinal complexo
% level: nível de recursividade atual
%
% Parametros de saída:
% X: FFT calculada
% Sums: número de somas realizadas
% Mults: número de multiplicações realizadas


% ==========================================================


function [X, Sums, Mults] = MyFFT1(x, level)

  % Inicialização do contador de níveis
  if nargin < 2
    level = 1;
  endif

  N = length(x);  %Tamanho do vetor de amostras

  % Passo 1: Análise de casos base

  % Primeiro: quando o vetor contém apenas uma amostra
  if (N==1)
    X = x;
    Sums = 0;
    Mults = 0;
    return;
  endif

  X = zeros(1, N);    % Vetor de saída contendo os X[k]

  % Segundo: quando o número de decomposições atingiu quatro
  if (level > 4)
    [X, Sums, Mults] = MyDFT(x);
    return;
  endif

  % Passo 2: Separação dos coeficientes pares e ímpares
  x_even = x(1:2:end);  % Vetor com os coeficientes de índices pares
  x_odd = x(2:2:end);   % Vetor com os coeficientes de índices ímpares

  % Passo 3: Cálculo da FFT dos segmentos pares e ímpares
  %disp(['Decomposição ', num2str(level+1)]);
  [X_even, Sums_even, Mults_even] = MyFFT1(x_even, level + 1);
  [X_odd, Sums_odd, Mults_odd] = MyFFT1(x_odd, level + 1);

  % Passo 4:Junção dos valores calculados
  Sums = 0;
  Mults = 0;

  for index = 1 : N/2
    k = index - 1;
    odd_factor = exp((-2i * pi * k) / N) * X_odd(index);
    Mults = Mults + 1;

    X(index)= X_even(index) + odd_factor;
    X(index + N/2)= X_even(index) - odd_factor;
    Sums = Sums + 2;

  endfor

  Sums = Sums + Sums_even + Sums_odd;
  Mults = Mults + Mults_even + Mults_odd;


  return

endfunction
