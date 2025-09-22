% =======================================
% Penyelesaian Persamaan Non-Linear
% Metode Bisection & Regula-Falsi
% Soal:
% 1. x^2 + 4x - 21 = 0   (akar positif)
% 2. x^3 - 5x^2 - x + 5 = 0 (akar negatif)
% =======================================

clear; clc;

% ---------------------------
% Fungsi Soal 1
f1 = @(x) x.^2 + 4*x - 21;
a1 = 2; b1 = 4; tol = 1e-6;

% Bisection untuk soal 1
iter = 0;
while (abs(b1-a1)/2 > tol)
    c = (a1+b1)/2;
    if f1(c) == 0
        break;
    elseif f1(a1)*f1(c) < 0
        b1 = c;
    else
        a1 = c;
    end
    iter++;
end
root_bisection1 = c;

% Regula Falsi untuk soal 1
a1 = 2; b1 = 4; iter2 = 0;
while abs(f1(b1)) > tol
    c = b1 - f1(b1)*(a1-b1)/(f1(a1)-f1(b1));
    if f1(c) == 0
        break;
    elseif f1(a1)*f1(c) < 0
        b1 = c;
    else
        a1 = c;
    end
    iter2++;
    if iter2 > 1000, break; end
end
root_regulafalsi1 = c;

% ---------------------------
% Fungsi Soal 2
f2 = @(x) x.^3 - 5*x.^2 - x + 5;
a2 = -2; b2 = 0;

% Bisection untuk soal 2
iter = 0;
while (abs(b2-a2)/2 > tol)
    c = (a2+b2)/2;
    if f2(c) == 0
        break;
    elseif f2(a2)*f2(c) < 0
        b2 = c;
    else
        a2 = c;
    end
    iter++;
end
root_bisection2 = c;

% Regula Falsi untuk soal 2
a2 = -2; b2 = 0; iter2 = 0;
while abs(f2(b2)) > tol
    c = b2 - f2(b2)*(a2-b2)/(f2(a2)-f2(b2));
    if f2(c) == 0
        break;
    elseif f2(a2)*f2(c) < 0
        b2 = c;
    else
        a2 = c;
    end
    iter2++;
    if iter2 > 1000, break; end
end
root_regulafalsi2 = c;

% ---------------------------
% Tampilkan hasil
disp('=== HASIL PENYELESAIAN ===');
disp(['Soal 1 (x^2+4x-21=0), akar positif']);
disp(['  Bisection     : ', num2str(root_bisection1)]);
disp(['  Regula Falsi  : ', num2str(root_regulafalsi1)]);
disp(' ');
disp(['Soal 2 (x^3-5x^2-x+5=0), akar negatif']);
disp(['  Bisection     : ', num2str(root_bisection2)]);
disp(['  Regula Falsi  : ', num2str(root_regulafalsi2)]);

