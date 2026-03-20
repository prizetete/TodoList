<template>
  <div class="app">
    <div class="card">
      <h1 class="title">
        <span class="icon">✅</span>
        Vue Todo List
      </h1>

      <!-- Add Todo Form -->
      <div class="input-group">
        <input
          v-model="newTodo"
          @keyup.enter="addTodo"
          type="text"
          placeholder="เพิ่มรายการใหม่..."
          class="todo-input"
        />
        <button @click="addTodo" class="btn btn-add">เพิ่ม</button>
      </div>

      <!-- Filter Tabs -->
      <div class="filter-tabs">
        <button
          v-for="tab in tabs"
          :key="tab.value"
          @click="currentFilter = tab.value"
          :class="['tab', { active: currentFilter === tab.value }]"
        >
          {{ tab.label }}
          <span class="badge">{{ getCount(tab.value) }}</span>
        </button>
      </div>

      <!-- Todo List -->
      <TransitionGroup name="list" tag="ul" class="todo-list">
        <li
          v-for="todo in filteredTodos"
          :key="todo.id"
          :class="['todo-item', { completed: todo.completed }]"
        >
          <div class="todo-content">
            <input
              type="checkbox"
              :checked="todo.completed"
              @change="toggleTodo(todo.id)"
              class="checkbox"
            />
            <span
              v-if="editingId !== todo.id"
              class="todo-text"
              @dblclick="startEdit(todo)"
            >
              {{ todo.text }}
            </span>
            <input
              v-else
              v-model="editText"
              @keyup.enter="saveEdit(todo.id)"
              @keyup.escape="cancelEdit"
              @blur="saveEdit(todo.id)"
              class="edit-input"
              ref="editInput"
              autofocus
            />
          </div>
          <div class="todo-actions">
            <span class="todo-date">{{ formatDate(todo.createdAt) }}</span>
            <button
              v-if="editingId !== todo.id"
              @click="startEdit(todo)"
              class="btn-icon btn-edit"
              title="แก้ไข"
            >
              ✏️
            </button>
            <button
              @click="deleteTodo(todo.id)"
              class="btn-icon btn-delete"
              title="ลบ"
            >
              🗑️
            </button>
          </div>
        </li>
      </TransitionGroup>

      <!-- Empty State -->
      <div v-if="filteredTodos.length === 0" class="empty-state">
        <span class="empty-icon">📝</span>
        <p>{{ emptyMessage }}</p>
      </div>

      <!-- Footer -->
      <div class="footer" v-if="todos.length > 0">
        <span class="footer-text">
          เสร็จแล้ว {{ completedCount }} จาก {{ todos.length }} รายการ
        </span>
        <button
          v-if="completedCount > 0"
          @click="clearCompleted"
          class="btn btn-clear"
        >
          ลบที่เสร็จแล้ว
        </button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, nextTick } from 'vue'

const newTodo = ref('')
const currentFilter = ref('all')
const editingId = ref(null)
const editText = ref('')
const editInput = ref(null)

const tabs = [
  { label: 'ทั้งหมด', value: 'all' },
  { label: 'ยังไม่เสร็จ', value: 'active' },
  { label: 'เสร็จแล้ว', value: 'completed' },
]

const todos = ref([
  { id: 1, text: 'เรียน Vue.js', completed: true, createdAt: new Date('2026-03-18') },
  { id: 2, text: 'สร้าง Todo App', completed: false, createdAt: new Date('2026-03-19') },
  { id: 3, text: 'Deploy โปรเจค', completed: false, createdAt: new Date('2026-03-20') },
])

const filteredTodos = computed(() => {
  switch (currentFilter.value) {
    case 'active':
      return todos.value.filter(t => !t.completed)
    case 'completed':
      return todos.value.filter(t => t.completed)
    default:
      return todos.value
  }
})

const completedCount = computed(() => todos.value.filter(t => t.completed).length)

const emptyMessage = computed(() => {
  switch (currentFilter.value) {
    case 'active': return 'ไม่มีรายการที่ยังไม่เสร็จ'
    case 'completed': return 'ยังไม่มีรายการที่เสร็จ'
    default: return 'ยังไม่มีรายการ ลองเพิ่มรายการใหม่!'
  }
})

function getCount(filter) {
  switch (filter) {
    case 'active': return todos.value.filter(t => !t.completed).length
    case 'completed': return todos.value.filter(t => t.completed).length
    default: return todos.value.length
  }
}

function addTodo() {
  const text = newTodo.value.trim()
  if (!text) return
  todos.value.push({
    id: Date.now(),
    text,
    completed: false,
    createdAt: new Date(),
  })
  newTodo.value = ''
}

function toggleTodo(id) {
  const todo = todos.value.find(t => t.id === id)
  if (todo) todo.completed = !todo.completed
}

function deleteTodo(id) {
  todos.value = todos.value.filter(t => t.id !== id)
}

function startEdit(todo) {
  editingId.value = todo.id
  editText.value = todo.text
  nextTick(() => {
    if (editInput.value) editInput.value.focus()
  })
}

function saveEdit(id) {
  const text = editText.value.trim()
  if (text) {
    const todo = todos.value.find(t => t.id === id)
    if (todo) todo.text = text
  }
  cancelEdit()
}

function cancelEdit() {
  editingId.value = null
  editText.value = ''
}

function clearCompleted() {
  todos.value = todos.value.filter(t => !t.completed)
}

function formatDate(date) {
  return new Intl.DateTimeFormat('th-TH', {
    day: '2-digit',
    month: 'short',
  }).format(date)
}
</script>

<style scoped>
.app {
  width: 100%;
}

.card {
  background: white;
  border-radius: 20px;
  padding: 32px;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
}

.title {
  font-size: 28px;
  font-weight: 700;
  color: #2d3748;
  margin-bottom: 24px;
  display: flex;
  align-items: center;
  gap: 10px;
}

.icon {
  font-size: 32px;
}

/* Input Group */
.input-group {
  display: flex;
  gap: 10px;
  margin-bottom: 20px;
}

.todo-input {
  flex: 1;
  padding: 12px 16px;
  border: 2px solid #e2e8f0;
  border-radius: 10px;
  font-size: 15px;
  outline: none;
  transition: border-color 0.2s;
}

.todo-input:focus {
  border-color: #667eea;
}

.btn {
  padding: 12px 20px;
  border: none;
  border-radius: 10px;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
  transition: transform 0.1s, opacity 0.2s;
}

.btn:hover {
  opacity: 0.9;
  transform: translateY(-1px);
}

.btn:active {
  transform: translateY(0);
}

.btn-add {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  white-space: nowrap;
}

.btn-clear {
  background: #fed7d7;
  color: #c53030;
  padding: 8px 14px;
  font-size: 13px;
}

/* Filter Tabs */
.filter-tabs {
  display: flex;
  gap: 8px;
  margin-bottom: 20px;
  background: #f7fafc;
  padding: 6px;
  border-radius: 12px;
}

.tab {
  flex: 1;
  padding: 8px 12px;
  border: none;
  border-radius: 8px;
  font-size: 13px;
  font-weight: 500;
  cursor: pointer;
  background: transparent;
  color: #718096;
  transition: all 0.2s;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 6px;
}

.tab.active {
  background: white;
  color: #667eea;
  font-weight: 600;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.badge {
  background: #e2e8f0;
  color: #4a5568;
  padding: 1px 7px;
  border-radius: 20px;
  font-size: 11px;
  font-weight: 700;
}

.tab.active .badge {
  background: #667eea;
  color: white;
}

/* Todo List */
.todo-list {
  list-style: none;
  display: flex;
  flex-direction: column;
  gap: 10px;
  min-height: 20px;
}

.todo-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 14px 16px;
  border: 1.5px solid #e2e8f0;
  border-radius: 12px;
  transition: all 0.2s;
  background: white;
}

.todo-item:hover {
  border-color: #667eea;
  box-shadow: 0 2px 12px rgba(102, 126, 234, 0.1);
}

.todo-item.completed {
  background: #f7fafc;
  border-color: #e2e8f0;
  opacity: 0.75;
}

.todo-content {
  display: flex;
  align-items: center;
  gap: 12px;
  flex: 1;
  min-width: 0;
}

.checkbox {
  width: 18px;
  height: 18px;
  cursor: pointer;
  accent-color: #667eea;
  flex-shrink: 0;
}

.todo-text {
  font-size: 15px;
  color: #2d3748;
  cursor: pointer;
  word-break: break-word;
}

.todo-item.completed .todo-text {
  text-decoration: line-through;
  color: #a0aec0;
}

.edit-input {
  flex: 1;
  padding: 4px 8px;
  border: 2px solid #667eea;
  border-radius: 6px;
  font-size: 15px;
  outline: none;
}

/* Todo Actions */
.todo-actions {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-shrink: 0;
}

.todo-date {
  font-size: 11px;
  color: #a0aec0;
}

.btn-icon {
  border: none;
  background: transparent;
  cursor: pointer;
  font-size: 16px;
  padding: 4px;
  border-radius: 6px;
  transition: background 0.2s, transform 0.1s;
  opacity: 0;
}

.todo-item:hover .btn-icon {
  opacity: 1;
}

.btn-icon:hover {
  background: #f7fafc;
  transform: scale(1.1);
}

/* Empty State */
.empty-state {
  text-align: center;
  padding: 40px 20px;
  color: #a0aec0;
}

.empty-icon {
  font-size: 48px;
  display: block;
  margin-bottom: 12px;
}

.empty-state p {
  font-size: 15px;
}

/* Footer */
.footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 20px;
  padding-top: 16px;
  border-top: 1.5px solid #e2e8f0;
}

.footer-text {
  font-size: 13px;
  color: #718096;
}

/* Transitions */
.list-enter-active,
.list-leave-active {
  transition: all 0.3s ease;
}

.list-enter-from {
  opacity: 0;
  transform: translateY(-10px);
}

.list-leave-to {
  opacity: 0;
  transform: translateX(30px);
}

.list-move {
  transition: transform 0.3s ease;
}
</style>
