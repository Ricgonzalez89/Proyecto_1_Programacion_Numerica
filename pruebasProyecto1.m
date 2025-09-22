clear

# Pruebas para proyecto 1.

uif = uifigure("name", "Pruebas para Proyecto #1", "position", [70 60 1110 620],...
              "createfcn", "disp('Pantalla creada!')", "deletefcn",...
              "disp('Pantalla eliminada!')");

p1 = uipanel("parent", uif, "title", "Ingreso de datos", "titleposition", ...
            "centertop", "position", [0 0 0.4 1], "backgroundcolor", "#888",...
            "bordertype", "none", "fontweight", "bold");

p2 = uipanel("parent", uif, "title", "Grafico de resultados", "titleposition",...
            "centertop", "position", [0.4 0.4 0.6 0.6], "backgroundcolor", "#ddd",...
            "bordertype", "none", "fontweight", "bold");

axh = axes("parent", p2, "outerposition", [0 0 1 1], "deletefcn", @elimEjes);

bg = uibuttongroup("parent", p1, "position", [0.05 0.05 0.9 0.9], "bordertype",...
                  "line", "borderwidth", 1, "backgroundcolor", "#888");

opTxt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Seleccione el metodo:", "position", [10 500 130 30],...
                  "backgroundcolor", "#888");

op = uicontrol("parent", bg, "style", "popupmenu", "position", [150 500 130 30],...
              "string", {"Biseccion", "Newton", "Secante"}, "value", 1);

inp1Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Escriba la funcion:", "position", [10 450 130 30],...
                  "backgroundcolor", "#888");

inp1 = uicontrol("parent", bg, "style", "edit", "position", [150 450 130 30]);

inp2Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Limite inferior (Dom.):", "position", [10 400 130 30],...
                  "backgroundcolor", "#888");

inp2 = uicontrol("parent", bg, "style", "edit", "position", [150 400 130 30], "string", "-2");

inp3Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Limite superior (Dom.):", "position", [10 350 135 30],...
                  "backgroundcolor", "#888");

inp3 = uicontrol("parent", bg, "style", "edit", "position", [150 350 130 30], "string", "2");

inp4Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Indique la tolerancia:", "position", [10 300 135 30],...
                  "backgroundcolor", "#888");

inp4 = uicontrol("parent", bg, "style", "edit", "position", [150 300 130 30]);

inp5Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                    "string", "Valor inicial (x0):", "position", [10 250 130 30],...
                    "backgroundcolor", "#888");

inp5 = uicontrol("parent", bg, "style", "edit", "position", [150 250 130 30],...
                "enable", "off");
#{
tab = uitable("parent", uif, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8], "units", "normalized",...
              "position", [0.4 0 0.6 0.4], "columnname", {"Iteracion"; "xl";...
             "xu"; "xr"; "ε"}, "columnwidth", {126, 135, 135, 135, 135},...
             "columnformat", {"numeric", "numeric", "numeric", "numeric", "numeric"},...
             "rowname", {});
#}
ejBtn = uicontrol("parent", bg, "style", "pushbutton", "position", [150 50 80 30],...
                  "string", "Ejecutar", "backgroundcolor", "#888",...
                  "callback", {@ejecutarMetodo, op, inp1, inp2, inp3, inp5, axh, uif});

set(op, "callback", {@verifInput, inp5})

function verifInput (op, buttondownfcn, in5)

  valOp = get(op, "value");

  if (valOp == 2) | (valOp == 3)
    set(in5, "enable", "on")
  else
    set(in5, "enable", "off")
  endif

endfunction

function elimEjes (axh, deletefcn)
  ih = ishold(axh);

  if ih
    grid (axh)
    hold (axh)
  endif

  disp("Ejes eliminados!")
endfunction
