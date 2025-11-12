function ejecutarMetodo (uif, event, op, fun, xinf, xsup, xini, uiax,uifig,xinicial, xfinal, tolera)
  op = get(op, "value");
  f = get(fun, "string");
  li = get(xinf, "string");
  ls = get(xsup, "string");
  xinit = get(xini, "string");
  xinial = get(xinicial, "string");
  xfial = get(xfinal, "string");
  toler = get(tolera, "string");


  linf = str2double(li);
  lsup = str2double(ls);
  tole = eval(toler);
  cla(uiax);

  switch op
    case {1}

      syms x fn(x);
      fn(x) = f;
      xl = linf;
      xu = lsup;
      tol = tole;

      if sign(fn(xl)) * sign(fn(xu)) >= 0
        disp("ERROR: La función debe tener signos opuestos en los límites del intervalo para la Bisección (f(xl) * f(xu) < 0).")
        return;
      endif

      try
        [e,d] = fplot(fn(x), [linf,lsup]);
        plot(uiax,e,d)
        hold (uiax)
        grid (uiax)
      catch er
        disp(er)
        disp("Apagalo, Otto!")
      end_try_catch

      tab = uitable("parent", uifig, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8],...
         "units", "normalized", "position", [0.4 0 0.6 0.4], "columnname",...
         {"Iteracion"; "f(xr)"; "Error Relativo"}, "columnwidth", {220, 225, 225},...
         "columnformat", {"numeric", "char", "char"},...
         "rowname", {});

      i = 1;
      j = 150;
      xr_ant = 0;

      while (i < j)

        xr = (xl + xu) / 2;
        fval_xr = fn(xr);

        #Gráfica por iteración:
        #Este grafica los puntos xr por cada iteración
        plot(uiax, xr, 0, 'ko', 'MarkerSize', 1, 'LineWidth', 1);

        #Líneas vertical para xr
        line([xr, xr], [min(d), max(d)], 'Parent', uiax, 'Color', 'r', 'LineStyle', ':', 'LineWidth', 0.5);
        line([xl, xl], [min(d), max(d)], 'Parent', uiax, 'Color', 'b', 'LineStyle', '--', 'LineWidth', 1);
        line([xu, xu], [min(d), max(d)], 'Parent', uiax, 'Color', 'b', 'LineStyle', '--', 'LineWidth', 1);

        if i > 1
          error_relativo = abs( (xr - xr_ant) / xr );
        else
          error_relativo = 1000;
        endif

        datosAnt = get(tab, "data");

        datosNue = {i, char(vpa(fval_xr,9)), char(vpa(error_relativo,11))};

        if rows(datosAnt) > 0
          datos = {};
          for n=1:rows(datosAnt)
            datos(n,:) = {datosAnt{n,:}};
          endfor
          datos(rows(datosAnt) + 1,:) = datosNue;
          set(tab, "data", datos)
        else
          set(tab, "data", datosNue)
        endif

        if error_relativo < tol
          disp("Calculo Terminado por Tolerancia en el Error Relativo!")
          break
        endif

        if abs(fval_xr) < tol
          disp("Calculo Terminado! f(xr) es aproximadamente cero.")
          break
        endif

        if sign(fn(xl)) * sign(fval_xr) < 0
          xu = xr;
        elseif sign(fval_xr) * sign(fn(xu)) < 0
          xl = xr;
        else
          disp("La raíz es exactamente xr.")
          break
        endif

        xr_ant = xr;

        i = i + 1;
      endwhile

      if i >= j
          disp("El método no convergió después de 40 iteraciones.")
      endif

      hold (uiax)

    case {2}
      syms xk xi fn(x);
      xi = xinit;
      fn(x) = f;
      fd(x) = diff(fn(x));
      tol = tole;

      try
        [e,d] = fplot([fn(x),fn(xi) + fd(xi)*(x - xi)], [linf,lsup]);
        plot(uiax,e,d)
        hold (uiax)
        grid (uiax)
      catch er
        disp(er)
        disp("Apagalo, Otto!")
      end_try_catch

      tab = uitable("parent", uifig, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8],...
         "units", "normalized", "position", [0.4 0 0.6 0.4], "columnname",...
         {"Numero de iteracion"; "Valor del punto (x, f(x))"; "Error actual"}, "columnwidth", {220, 225, 225},...
         "columnformat", {"numeric", "char", "char"},...
         "rowname", {});

      i = 1;
      j = 150;
      ejecutar = true;

      if fd(x) !=0
        while (i < j) & (ejecutar)

          fval = fn(xi);
          fdval = fd(xi);

          try
            xk = xi - (fval/fdval);
          catch er
            disp("Hubo un error en el calculo de xk.")
            disp(er)
            break
          end_try_catch

          # Prueba try-catch para graficar las rectas sucesivas y las raices calculadas.
          try
            [f,g] = fplot(fn(xk) + fd(xk)*(x - xk), [linf,lsup]);
            plot(uiax,f,g)
            plot(uiax, double(xk), double(fn(xk)), 'ro')
          catch er
            disp(er)
            disp("Apagalo, Otto!")
            break
          end_try_catch

          valid1 = abs(double(xk) - double(xi));
          valid2 = abs(double(fn(xk)));

          d2 = vpa(xi,9);
          d3 = vpa(valid2,11);

          datosAnt = get(tab, "data");
          datosNue = {i, char(d2), char(d3)};

          if rows(datosAnt) > 0
            datos = {};
            for n=1:rows(datosAnt)
              datos(n,:) = {datosAnt{n,:}};
            endfor
            datos(rows(datosAnt) + 1,:) = datosNue;
            set(tab, "data", datos)
          else
            set(tab, "data", datosNue)
          endif

          if valid1 < tol | valid2 < tol
            disp("Calculo Terminado!")
            #fprintf("Iteracion: %i\nRaiz xk: %f\n", i, double(xk))
            break
          endif

          xi = xk;
          f = [];
          g = [];

          #fprintf("Iteracion: %i\nRaiz: %f\n", i, double(xk))
          i = i + 1;
        endwhile
      else
        disp("ERROR: no se puede realizar porque la derivada es 0")
      endif

      hold(uiax, "off")

    case {3}
       syms x0 x1 fn(x);
      fn(x) = f;
      tol = tole;
      x0 = xinial;   % primer valor inicial
      x1 = xfial;   % segundo valor inicial
      f0 = fn(x0);
      f1 = fn(x1);


       % Graficar función
     % try
     %   pendiente = (f1 - f0) / (x1 - x0);
     %   secante(x) = f1 + pendiente * (x - x1);
     %5   [sx, sy] = fplot([fn(x), secante(x)], [linf, lsup]);
     %   plot(uiax, sx, sy)
     %   hold(uiax)
     %   grid(uiax)
     % catch er
     %   disp(er)
     %   disp("Error al graficar la secante, apagalo otto lol:")
     % end_try_catch

         pendiente = (fn(x1) - fn(x0)) / (x1 - x0);
         secante(x) = fn(x1) - pendiente * (x - x1);
         [sx, sy] = fplot([fn(x), secante(x)], [linf, lsup]);
         plot(uiax, sx, sy)
         hold(uiax)
         grid(uiax)

      % Crear tabla
      tab = uitable("parent", uifig, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8],...
         "units", "normalized", "position", [0.4 0 0.6 0.4], "columnname",...
         {"Iteracion"; "x0"; "x1"; "xk"; "ε"}, "columnwidth", {100, 120, 120, 120, 120},...
         "columnformat", {"numeric", "char", "char", "char", "char"},...
         "rowname", {});

      i = 1;
      j = 150;
      while (i < j)
      f0 = fn(x0);
      f1 = fn(x1);

      % Evitar división por cero
      if abs(double(f1 - f0)) < eps
        disp("Error: denominador cercano a cero en la fórmula de la secante.");
        break;
      endif

      % Fórmula de la secante
      xk = x1 - f1*(x1 - x0)/(f1 - f0);

      % Graficar la recta secante en esta iteración
      try
        pendiente = (f1 - f0) / (x1 - x0);
        secante(x) = f1 + pendiente * (x - x1);

        % Graficar función y recta secante
        [sx, sy] = fplot([fn(x), secante(x)], [linf, lsup]);
        plot(uiax, sx, sy)

        % Marcar el nuevo punto estimado
        plot(uiax, double(xk), double(fn(xk)), 'ro')

        hold(uiax, "on")
        grid(uiax, "on")
      catch er
        disp("Error al graficar la secante:")
        disp(er)
        break
      end_try_catch

      % Calcular error
      err = abs(double(xk - x1));
      valid2 = abs(double(fn(xk)));

      % Actualizar tabla
      datosAnt = get(tab, "data");
      datosNue = {i, char(vpa(x0,9)), char(vpa(x1,9)), char(vpa(xk,9)), char(vpa(err,9))};
      if rows(datosAnt) > 0
        datos = {};
        for n=1:rows(datosAnt)
          datos(n,:) = {datosAnt{n,:}};
        endfor
        datos(rows(datosAnt)+1,:) = datosNue;
        set(tab, "data", datos)
      else
        set(tab, "data", datosNue)
      endif

      % Condición de parada
      if err < tol || valid2 < tol
        disp("Calculo terminado!")
        break;
      endif

      % Actualizar valores para la siguiente iteración
      x0 = x1;
      x1 = xk;
      i = i + 1;
      endwhile

      hold (uiax, "off")

    otherwise
      fprintf("Metodo en desarrollo!")
  endswitch

endfunction
