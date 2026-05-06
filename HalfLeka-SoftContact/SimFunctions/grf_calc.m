function out = grf_calc(foot)
    %from sprinting biped paper
    x = foot(1); y = foot(2);
    dx = foot(3); dy = foot(4);

    xf1 = x; yf1 = y;
    vxf1 = dx; vyf1 = dy;

    mu = 1; % borrowing Heathers values for now
    divi = 0.05;
    a = 5e10; %5e7
    b = 1;
    bg = 5e4; %ground damping
    pen1 = -yf1.*(0.5*(1+tanh(-yf1/divi*5)));
    dpen1 = -vyf1.*(0.5*(1+tanh(-yf1/divi*5)));
    GRFy = a*pen1.^3.*(1+b*dpen1);
    GRFx = mu*GRFy.*tanh(vxf1/divi)+(bg*vxf1).*(0.5*(1+tanh(-yf1/divi*5)));
    out = [-GRFx;GRFy];
end
