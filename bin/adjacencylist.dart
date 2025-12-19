import 'graph.dart';

class AdjacencyList<E> implements Graph<E> {
  final Map<Vertex<E>, List<Edge<E>>> _connections = {};
  var _nextIndex = 0;

  @override
  Iterable<Vertex<E>> get vertices => _connections.keys;
  @override
  Vertex<E> createVertex(E data) {
    // 1
    final vertex = Vertex(index: _nextIndex, data: data);
    _nextIndex++;
    // 2
    _connections[vertex] = [];
    return vertex;
  }

  @override
  void addEdge(
    Vertex<E> source,
    Vertex<E> destination, {
    EdgeType edgeType = EdgeType.undirected,
    double? weight,
  }) {
    // 1
    _connections[source]?.add(Edge(source, destination, weight));
    // 2
    if (edgeType == EdgeType.undirected) {
      _connections[destination]?.add(Edge(destination, source, weight));
    }
  }

  @override
  List<Edge<E>> edges(Vertex<E> source) {
    return _connections[source] ?? [];
  }

  @override
  double? weight(Vertex<E> source, Vertex<E> destination) {
    final match = edges(source).where((edge) {
      return edge.destination == destination;
    });
    if (match.isEmpty) return null;
    return match.first.weight;
  }
}
