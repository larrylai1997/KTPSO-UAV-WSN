function [fb,bp] = KTPSO(fname, Dimension, Parsize, lb, ub, RHO, MaxGen, wmax, c)
    % initialize
    global params;
    vmax = zeros(1, Dimension);
    pos = zeros(Parsize, Dimension);
    vel = zeros(Parsize, Dimension);
    pbest = zeros(Parsize, Dimension);
    pbestval = zeros(1, Parsize);
    pstop = zeros(1, Parsize);
    expos = zeros(Parsize, Dimension);
    exval = 1e20.*ones(1, Parsize);
    exstop = zeros(1, Parsize);
    
    for i=1:Dimension
        vmax(i) = RHO * (ub(i) - lb(i));
    end
    for i=1:Parsize
        for j=1:Dimension
            pos(i, j) = lb(j) + rand(1)*(ub(j) - lb(j));
            vel(i, j) = lb(j) - pos(i, j) + rand(1)*(ub(j) - lb(j));
            pbest(i, j) = pos(i, j);
        end
        pbestval(i) = feval(fname, pos(i, :));
    end
    gbestval = pbestval(1);
    bestpar = 1;
    for i=2:Parsize
        if pbestval(i) < gbestval
            gbestval = pbestval(i);
            bestpar = i;
        end
    end
    fb = gbestval;
    bp = pos(bestpar, :);
    for i=1:Parsize
        [expos, exval, exstop, fb, bp] = exemplar_ini(fname, Dimension, Parsize, fb,...
                bp, pbestval, pbest, expos, exval, exstop, bestpar, lb, ub, i);
    end
    % start optimize
    gen = 0;
    while gen < MaxGen
        gen = gen + 1;
        wmin = wmax / 2;
        w = wmax - (wmax - wmin) * gen / MaxGen;
        for i=1:Parsize
            [expos, exval, exstop, fb, bp] = exemplar_update(fname, Dimension, Parsize, fb,...
                bp, pbestval, pbest, expos, exval, exstop, bestpar, lb, ub, i);
            for j=1:Dimension
                vel(i, j) = w * vel(i, j) + c * rand(1) * (expos(i, j) - pos(i, j));
                if vel(i, j) < -vmax(j)
                    vel(i, j) = -vmax(j);
                elseif vel(i, j) > vmax(j) 
                    vel(i, j) = vmax(j);
                end
                pos(i, j) = pos(i, j) + vel(i, j);
                if pos(i, j) < lb(j)
                    pos(i, j) = lb(j);
                    vel(i, j) = -0.5 * vel(i, j);
                elseif pos(i, j) > ub(j)
                    pos(i, j) = ub(j);
                    vel(i, j) = -0.5 * vel(i, j);
                end
            end
            fitness = feval(fname, pos(i, :));
            if fitness < pbestval(i)
                pstop(i) = 0;
                pbestval(i) = fitness;
                pbest(i, :) = pos(i, :);
                if fitness < gbestval
                    bestpar = i;
                    gbestval = fitness;
                    if gbestval < fb
                        fb = gbestval;
                        bp = pos(bestpar, :);
                    end
                end
            else
                pstop(i) = pstop(i) + 1;
            end
        end
        fprintf("%d %d\n", gen, fb);
    end
end

%%
function [expos, exval, exstop, fb, bp] = exemplar_update(fname, Dimension, Parsize, fb,...
            bp, pbestval, pbest, expos, exval, exstop, bestpar, lb, ub, num)    
    offpos = zeros(1, Dimension);
    % exemplar crossover
    for j=1:Dimension        
        n = randi([1 Parsize], 1);
        if pbestval(n) < pbestval(num) || num == bestpar
            offpos(j) = pbest(n, j);
        else
            rd = rand(1);
            offpos(j) = rd * pbest(num, j) + (1 - rd) * pbest(bestpar, j);
        end
    end
    % exemplar mutation
    pm = 0.05;
    for j=1:Dimension
        if rand(1) < pm
            offpos(j) = lb(j) + (ub(j) - lb(j)) * rand(1);
        end
    end
    % exemplar selection
    offval = feval(fname, offpos);
    if offval < exval(num)
        expos(num, :) = offpos;
        exval(num) = offval;
        exstop(num) = 0;
        if offval < fb
            fb = offval;
            bp = offpos;
        end
    else
        exstop(num) = exstop(num) + 1;
    end
    %  tournament
    if exstop(num) > 7
        exstop(num) = 0;
        good = 1e20;
        idx = -1;
        for i=1:10
            rd = randi([1 Parsize], 1);
            if idx < 0 || exval(rd) < good
                idx = rd;
                good = exval(idx);
            end
        end
        expos(num, :) = expos(idx, :);
        exval(num) = good;
    end
end