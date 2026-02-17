model project1
  Modelica.Mechanics.MultiBody.Parts.BodyBox bodyBox(length = 2, width = 2, height = 8)  annotation(
    Placement(transformation(origin = {80, -36}, extent = {{-18, -18}, {18, 18}}, rotation = -90)));
  Modelica.Mechanics.MultiBody.Joints.Prismatic prismatic annotation(
    Placement(transformation(origin = {46, 60}, extent = {{-32, -32}, {32, 32}})));
  inner Modelica.Mechanics.MultiBody.World world annotation(
    Placement(transformation(origin = {-67, 55}, extent = {{-19, -19}, {19, 19}})));
equation
  connect(world.frame_b, prismatic.frame_a) annotation(
    Line(points = {{-48, 55}, {14, 55}, {14, 60}}, color = {95, 95, 95}));
  connect(prismatic.frame_b, bodyBox.frame_a) annotation(
    Line(points = {{78, 60}, {78, 20}, {80, 20}, {80, -18}}, color = {95, 95, 95}));

annotation(
    uses(Modelica(version = "4.0.0")),
  Diagram);
end project1;
