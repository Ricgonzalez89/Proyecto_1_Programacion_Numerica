pkg load symbolic
syms x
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

op = uicontrol("parent", bg, "style", "popupmenu", "position", [170 500 130 30],...
              "string", {"Biseccion", "Newton", "Secante"}, "value", 1);

inp1Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Escriba la funcion:", "position", [10 450 130 30],...
                  "backgroundcolor", "#888");

inp1 = uicontrol("parent", bg, "style", "edit", "position", [170 450 130 30]);

inp2Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Limite inferior (Dom.):", "position", [10 400 130 30],...
                  "backgroundcolor", "#888");

inp2 = uicontrol("parent", bg, "style", "edit", "position", [170 400 130 30], "string", "-2");

inp3Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Limite superior (Dom.):", "position", [10 350 135 30],...
                  "backgroundcolor", "#888");

inp3 = uicontrol("parent", bg, "style", "edit", "position", [170 350 130 30], "string", "2");

inp4Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Valor anterior (x-1):", "position", [10 300 160 30],...
                  "backgroundcolor", "#888", "visible", "off");

inp4 = uicontrol("parent", bg, "style", "edit", "position", [170 300 130 30],...
                "visible", "off");

inp5Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                    "string", "Valor inicial (x0):", "position", [10 250 160 30],...
                    "backgroundcolor", "#888", "visible", "off");

inp5 = uicontrol("parent", bg, "style", "edit", "position", [170 250 130 30],...
                "visible", "off");

inp6Txt = uicontrol("parent", bg, "style", "text", "horizontalalignment", "left",...
                  "string", "Indique la tolerancia:", "position", [10 300 135 30],...
                  "backgroundcolor", "#888");

inp6 = uicontrol("parent", bg, "style", "edit", "position", [170 300 130 30]);
#{
tab = uitable("parent", uif, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8], "units", "normalized",...
              "position", [0.4 0 0.6 0.4], "columnname", {"Iteracion"; "xl";...
             "xu"; "xr"; "ε"}, "columnwidth", {126, 135, 135, 135, 135},...
             "columnformat", {"numeric", "numeric", "numeric", "numeric", "numeric"},...
             "rowname", {});
#}
ejBtn = uicontrol("parent", bg, "style", "pushbutton", "position", [150 50 80 30],...
                  "string", "Ejecutar", "backgroundcolor", "#888",...
                  "callback", {@ejecutarMetodo2, op, inp1, inp2, inp3, inp5, axh, uif, inp4, inp5, inp6});

set(op, "callback", {@verifInput, inp4, inp4Txt, inp5Txt, inp5, inp6Txt, inp6})


function verifInput (op, buttondownfcn, in4, in4txt, in5txt, in5, in6txt, in6)

  valOp = get(op, "value");

  if (valOp == 2) | (valOp == 3)
    if (valOp == 2)
      set(in4txt, "visible", "off");
      set(in4, "visible", "off");
      set(in5txt, "visible", "on");
      set(in5, "visible", "on");
      set(in5txt, "position", [10 300 160 30])
      set(in5, "position", [170 300 130 30])
      set(in6txt, "position", [10 250 160 30])
      set(in6, "position", [170 250 130 30])
    else
      set(in4txt, "visible", "on");
      set(in4, "visible", "on");
      set(in5txt, "visible", "on");
      set(in5, "visible", "on");
      set(in5txt, "position", [10 250 160 30])
      set(in5, "position", [170 250 130 30])
      set(in6txt, "position", [10 200 160 30])
      set(in6, "position", [170 200 130 30])


    endif
  else
    set(in4txt, "visible", "off");
    set(in4, "visible", "off");
    set(in5txt, "visible", "off");
    set(in5, "visible", "off");
    set(in5txt, "position", [10 250 160 30])
    set(in5, "position", [170 250 130 30])
    set(in6txt, "position", [10 300 160 30])
    set(in6, "position", [170 300 130 30])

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

function ejecutarMetodo2 (uif, event, op, fun, xinf, xsup, xini, uiax,uifig,xinicial, xfinal, tolera)
  op = get(op, "value");
  f = get(fun, "string");
  li = get(xinf, "string");
  ls = get(xsup, "string");
  xinit = get(xini, "string");
  xinial = get(xinicial, "string");
  xfial = get(xfinal, "string");
  toler = get(tolera, "string");


  linf = eval(li)
  lsup = eval(ls)
  tole = eval(toler)
  cla(uiax);

  switch op
    case {1}
      metBiseccion(f, linf, lsup, tole, uifig, uiax)
      disp("Metodo de Biseccion ejecutado...")
    case {2}
      metNewton(f, linf, lsup, xinit, tole, uifig, uiax);
      disp("Metodo de Newton ejecutado.")
    case {3}
      secante(f,tole,xinial,xfial,uifig,uiax,linf,lsup);
      disp("Metodo de Secante ejecutado.")
    otherwise
      fprintf("Opcion invalida. Elija otra opcion.")
  endswitch

endfunction
