clc;
clear;
close all;

racine = fileparts(mfilename("fullpath"));

addpath(fullfile(racine, "interface"));
addpath(fullfile(racine, "methodes"));
addpath(fullfile(racine, "utils"));
addpath(fullfile(racine, "graphiques"));

graphics_toolkit("qt");

interface_principale();