function matrix = DH_transformation(al,a,the,d)
    trans_d = coord_transformation([0 0 d],[0 0 0]);
    trans_a = coord_transformation([a 0 0],[0 0 0]);
    rot_the = coord_transformation([0 0 0],[0 0 the]);
    rot_al = coord_transformation([0 0 0],[al 0 0]);
    matrix = trans_d*rot_the*trans_a*rot_al;
end