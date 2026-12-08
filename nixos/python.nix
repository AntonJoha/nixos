{ pkgs, inputs, lib, ... }:
{

 environment.systemPackages = with pkgs; [
   (python313.withPackages(ps: with ps;
   [
     ollama
     pyppeteer
      numpy
      jedi
      pillow
      tkinter
      termcolor
      jupyter
      requests
      pandas
      matplotlib
      torch
      pyqt5
      pytest
      seaborn
      pygame
      pybox2d
      pylint
      moviepy
      bsuite
      torchvision
      (opencv4.override { enableGtk3 = true; })
      h5py

      playwright

      beautifulsoup4

      transformers
      datasets

    ]))
  ];

}
