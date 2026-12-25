syms x y
int(int(x*y, y,(1-x),(1-x^2)),x,0,1)
int(int(exp(x^2-y^2),(1-x),(1-x^2)),0,1)
double(int(int(exp(x^2-y^2),y,(1-x),(1-x^2)),x,0,1))
y1 = exp(x)
y2 = 2*x+2
ezplot(y1,[-1,2])
hold on
ezplot(y2,[-1,2])
hold off
lims = double(solve(y1-y2))
area = double(int(int(x^2+y^2,y,y1,y2),lims(1),lims(2)))