class Queue:
    def __init__(self):
        self.queue = []


    def enqueue(self, item):
        self.queue.append(item)

  
    def dequeue(self):
        if self.is_empty():
            print("Queue is empty. Cannot dequeue.")
        else:
            return self.queue.pop(0)

    def front(self):
        if self.is_empty():
            print("Queue is empty.")
        else:
            return self.queue[0]

    def is_empty(self):
        return len(self.queue) == 0

    def display(self):
        print(self.queue)



q = Queue()

q.enqueue(5)
q.enqueue(15)
q.enqueue(25)

print("Queue after enqueue operations:", end=" ")
q.display()

print("Front element:", q.front())

print("Dequeued element:", q.dequeue())

print("Queue after dequeue operation:", end=" ")
q.display()