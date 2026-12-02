# Build dependency edges

class DependencyAnalyser:
    """Analyse module dependencies and relationships."""

    def __init__(self, imports_map):
        self.imports_map = imports_map

    def build_edges(self):
        """Generate dependency graph edges."""

        edges = []
        for module, imports in self.imports_map.items():
            for imp in imports:
                edges.append((module, imp))
        return edges