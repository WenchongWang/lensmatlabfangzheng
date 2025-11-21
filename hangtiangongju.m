

angles_deg = [
    11.052, 20.955, 3.99;      % 纯偏航(Yaw)45°
    % 0, 20, 0;       % 纯俯仰(Pitch)20°
    % 30, 0, 0;       % 纯横滚(Roll)30°
    % 30, 20, 45;     % 组合旋转
    % 0, 90, 0;       % 万向节锁特例
];


visualizeEulerAngles(angles_deg);

function visualizeEulerAngles(angles_deg)
    figure('Position', [100, 100, 1200, 800]);
    
    for i = 1:size(angles_deg, 1)
        % 转换为弧度(ZYX顺序)
        eulers_rad = deg2rad(angles_deg(i, :));
        
        % 生成旋转矩阵
        R = eul2rotm(eulers_rad, 'ZYX');
        
        % 绘制坐标系
        subplot(2, 3, i);
        plot3([0 1], [0 0], [0 0], 'r', 'LineWidth', 2); hold on; % X轴(红)
        plot3([0 0], [0 1], [0 0], 'g', 'LineWidth', 2);          % Y轴(绿)
        plot3([0 0], [0 0], [0 1], 'b', 'LineWidth', 2);          % Z轴(蓝)
        
        % 应用旋转
        newX = R * [1; 0; 0];
        newY = R * [0; 1; 0];
        newZ = R * [0; 0; 1];
        
        plot3([0 newX(1)], [0 newX(2)], [0 newX(3)], 'r--');
        plot3([0 newY(1)], [0 newY(2)], [0 newY(3)], 'g--');
        plot3([0 newZ(1)], [0 newZ(2)], [0 newZ(3)], 'b--');
        
        % 标注
        title(sprintf('Roll=%d°, Pitch=%d°, Yaw=%d°', angles_deg(i, :)));
        axis equal; grid on; view(135, 30);
        xlabel('X'); ylabel('Y'); zlabel('Z');
        legend('原始X', '原始Y', '原始Z', '旋转后X', '旋转后Y', '旋转后Z');
    end
end