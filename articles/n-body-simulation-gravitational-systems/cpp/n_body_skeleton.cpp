#include <iostream>
#include <vector>
#include <cmath>

// Educational n-body skeleton for astronomy examples.
// This is intentionally minimal and not optimized for production simulation.

struct Body {
    double x;
    double y;
    double vx;
    double vy;
    double mass;
};

int main() {
    std::vector<Body> bodies = {
        {0.0, 0.0, 0.0, 0.0, 1.98847e30},
        {1.495978707e11, 0.0, 0.0, 29780.0, 5.972e24}
    };

    std::cout << "Bodies loaded: " << bodies.size() << std::endl;
    std::cout << "Extend this skeleton with force calculation and integration." << std::endl;

    return 0;
}
