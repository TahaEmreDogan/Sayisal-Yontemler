% x degerini kullanicidan aliyoruz
x = input('x : ');

% kac terim kullanilacak
n = input('terim sayisi: ');

taylor = 0;  % sonucu tutacak degisken

% Taylor serisini hesaplandığı dongu
for i = 0:n-1
    
    % i. terim
    terim = (x^i) / factorial(i);
    
    % buldugumuz terimi toplama ekliyoruz
    taylor = taylor + terim;
    
end

% gercek degeri
gercek = exp(x);
 
fprintf('Taylor : %.4f\n', taylor);
fprintf('Gercek deger: %.4f\n', gercek);

hold on; % ustune cizim yapabilmek icin

% x in etrafinda aralik 
x_aralik = (x-2):0.1:(x+2);

% gercek e^x degerleri
y1 = exp(x_aralik);

% grafik
plot(x_aralik, y1, 'b');

% taylor sonucunu noktali hali
plot(x, taylor, 'ro');

xlabel('x');
ylabel('y');
title('e^x ve Taylor yaklasimi');
legend('gercek e^x', 'taylor sonucu');
grid on;