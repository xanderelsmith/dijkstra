import 'heap.dart';
import 'queue.dart';
// 1
export 'heap.dart' show Priority;

class PriorityQueue<E extends Comparable<dynamic>> implements Queue<E> {
  PriorityQueue({List<E>? elements, Priority priority = Priority.max}) {
    // 3
    _heap = Heap<E>(elements: elements, priority: priority);
  }
  late Heap<E> _heap;
  // more to come

  @override
  bool get isEmpty => _heap.isEmpty;
  @override
  E? get peek => _heap.peek;
  // 1
  @override
  bool enqueue(E element) {
    _heap.insert(element);
    return true;
  }

  @override
  E? dequeue() => _heap.remove();
}
