# Networkx Graph
import networkx as nx


class GraphBuilder:
    """Build dependency graphs from module relationships."""

    def __init__(self, edges):
        self.edges = edges

    def build(self):
        """Construct a directed dependency graph."""

        g = nx.DiGraph()
        g.add_edges_from(self.edges)
        return g
