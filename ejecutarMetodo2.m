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
      disp("En desarrollo...")
    case {2}
      metNewton(f, linf, lsup, xinit, tole, uifig, uiax);
      disp("Metodo de Newton ejecutado.")
    case {3}
      disp("En desarrollo...")
    otherwise
      fprintf("Opcion invalida. Elija otra opcion.")
  endswitch

endfunction
