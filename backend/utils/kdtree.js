// ======================================================
// KD-TREE optimizado para puntos (lon, lat)
// Compatible con PostGIS (usamos lon/lat en WGS84)
// ======================================================

export class KDTree {
    constructor(points = []) {
        this.root = this.build(points, 0);
    }

    build(points, depth) {
        if (points.length === 0) return null;

        const axis = depth % 2; // 0 = lon, 1 = lat
        const sorted = points.sort((a, b) =>
            a.coords[axis] - b.coords[axis]
        );

        const mid = Math.floor(sorted.length / 2);

        return {
            point: sorted[mid],
            left: this.build(sorted.slice(0, mid), depth + 1),
            right: this.build(sorted.slice(mid + 1), depth + 1),
            axis,
        };
    }

    // ============================
    // Distancia Euclidiana rápida
    // ============================
    dist(a, b) {
        const dx = a.coords[0] - b.coords[0];
        const dy = a.coords[1] - b.coords[1];
        return Math.sqrt(dx * dx + dy * dy);
    }

    // ====================================================
    // k-nearest neighbors
    // ====================================================
    kNearest(point, k, node = this.root, depth = 0, best = []) {
        if (!node) return best;

        const axis = node.axis;
        const dist = this.dist(point, node.point);

        // Insertar punto ordenado por distancia
        if (best.length < k || dist < best[best.length - 1].dist) {
            best.push({ dist, point: node.point });
            best.sort((a, b) => a.dist - b.dist);
            if (best.length > k) best.pop();
        }

        const direction = point.coords[axis] < node.point.coords[axis]
            ? "left"
            : "right";

        this.kNearest(point, k, node[direction], depth + 1, best);

        const diff = Math.abs(
            point.coords[axis] - node.point.coords[axis]
        );

        // ¿Debemos visitar el otro lado del árbol?
        if (best.length < k || diff < best[best.length - 1].dist) {
            this.kNearest(point, k, node[direction === "left" ? "right" : "left"], depth + 1, best);
        }

        return best;
    }

    // ====================================================
    // Vecinos dentro de un radio (km)
    // ====================================================
    radiusSearch(point, radiusKm, node = this.root, depth = 0, result = []) {
        if (!node) return result;

        const d = this.dist(point, node.point);

        if (d <= radiusKm) {
            result.push({ dist: d, point: node.point });
        }

        const axis = node.axis;
        const diff = point.coords[axis] - node.point.coords[axis];

        if (diff < radiusKm) {
            this.radiusSearch(point, radiusKm, node.left, depth + 1, result);
        }
        if (diff > -radiusKm) {
            this.radiusSearch(point, radiusKm, node.right, depth + 1, result);
        }

        return result;
    }
}
