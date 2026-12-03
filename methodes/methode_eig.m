function [V, D, erreur, temps] = methode_eig(A)

    tic;

    [V, D] = eig(A);

    temps = toc;

    erreur = norm(A*V - V*D);

end