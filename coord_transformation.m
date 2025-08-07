% transl: a vector 3x1 
% rot: a vector 3x1 

function matrix = coord_transformation(transl,rot)
    if length(transl)~=3
        disp("The translation xyz is not valid!!")
        disp(transl)
        return
    end
    if length(rot)~=3
        disp("The rotation xyz is not valid!!")
        disp(rot)
        return
    end    

    thex = rot(1);
    they = rot(2);
    thez = rot(3);

    rotz = [cosd(thez) -sind(thez) 0; sind(thez) cosd(thez) 0; 0 0 1];
    roty = [cosd(they) 0 sind(they); 0 1 0; -sind(they) 0 cosd(they)];
    rotx = [1 0 0; 0 cosd(thex) -sind(thex); 0 sind(thex) cosd(thex)];

    matrix = [rotz*roty*rotx,transl';0 0 0 1];
end