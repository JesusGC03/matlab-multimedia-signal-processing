function [bloque] = iZigZag(valores)
%ZIGZAG recorre en zigzag inverso un vector de valores
%
% Parametros de entrada:
%   - valores:  vector fila de 64 valores. 
%
% Parametros salida
%   - valoresSEcuencia: Bloque de 8x8 valores siguiendo el orden en zigzag.
%

bloque = uint8(zeros(8,8));

bloque(1,1)=valores(1);
bloque(1,2)=valores(2);
bloque(2,1)=valores(3);
bloque(3,1)=valores(4);
bloque(2,2)=valores(5);
bloque(1,3)=valores(6);
bloque(1,4)=valores(7);
bloque(2,3)=valores(8);
bloque(3,2)=valores(9);
bloque(4,1)=valores(10);
bloque(5,1)=valores(11);
bloque(4,2)=valores(12);
bloque(3,3)=valores(13);
bloque(2,4)=valores(14);
bloque(1,5)=valores(15);
bloque(1,6)=valores(16);
bloque(2,5)=valores(17);
bloque(3,4)=valores(18);
bloque(4,3)=valores(19);
bloque(5,2)=valores(20);
bloque(6,1)=valores(21);
bloque(7,1)=valores(22);
bloque(6,2)=valores(23);
bloque(5,3)=valores(24);
bloque(4,4)=valores(25);
bloque(3,5)=valores(26);
bloque(2,6)=valores(27);
bloque(1,7)=valores(28);
bloque(1,8)=valores(29);
bloque(2,7)=valores(30);
bloque(3,6)=valores(31);
bloque(4,5)=valores(32);
bloque(5,4)=valores(33);
bloque(6,3)=valores(34);
bloque(7,2)=valores(35);
bloque(8,1)=valores(36);
bloque(8,2)=valores(37);
bloque(7,3)=valores(38);
bloque(6,4)=valores(39);
bloque(5,5)=valores(40);
bloque(4,6)=valores(41);
bloque(3,7)=valores(42);
bloque(2,8)=valores(43);
bloque(3,8)=valores(44);
bloque(4,7)=valores(45);
bloque(5,6)=valores(46);
bloque(6,5)=valores(47);
bloque(7,4)=valores(48);
bloque(8,3)=valores(49);
bloque(8,4)=valores(50);
bloque(7,5)=valores(51);
bloque(6,6)=valores(52);
bloque(5,7)=valores(53);
bloque(4,8)=valores(54);
bloque(5,8)=valores(55);
bloque(6,7)=valores(56);
bloque(7,6)=valores(57);
bloque(8,5)=valores(58);
bloque(8,6)=valores(59);
bloque(7,7)=valores(60);
bloque(6,8)=valores(61);
bloque(7,8)=valores(62);
bloque(8,7)=valores(63);
bloque(8,8)=valores(64);