% Script de comprobación completa de la Práctica 2
clear; close all; clc;

fprintf('=========================================================\n');
fprintf('  INGENIERÍA DE REDES Y SERVICIOS - PRÁCTICA 2\n');
fprintf('  Autores: Jesús Gay Canelada y María Mercader Rubio\n');
fprintf('=========================================================\n\n');

fprintf('>>> Ejecutando scripts de comprobación oficiales...\n');
script_test_p2_01;
script_test_p2_02;
script_test_p2_03;

fprintf('\n>>> Ejecutando pruebas de la memoria (Test_2_1 a Test_2_7)...\n');
Test_2_1;
Test_2_2;
Test_2_3;
Test_2_4;
Test_2_5;
Test_2_6;
Test_2_7;

fprintf('\n=========================================================\n');
fprintf('  Todas las pruebas finalizadas con éxito.\n');
fprintf('=========================================================\n');
