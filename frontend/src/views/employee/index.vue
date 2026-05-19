<template>
  <div class="employee-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>员工管理</span>
          <el-button type="primary" @click="handleAdd">新增员工</el-button>
        </div>
      </template>
      <el-table :data="tableData" border stripe>
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column prop="name" label="姓名" />
        <el-table-column prop="department" label="部门" />
        <el-table-column prop="position" label="职位" />
        <el-table-column prop="phone" label="手机号" />
        <el-table-column prop="status" label="状态">
          <template #default="{ row }">
            <el-tag :type="row.status === '在职' ? 'success' : 'danger'">
              {{ row.status }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="200">
          <template #default>
            <el-button type="primary" link size="small">编辑</el-button>
            <el-button type="danger" link size="small">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-pagination
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :total="total"
        :page-sizes="[10, 20, 50]"
        layout="total, sizes, prev, pager, next, jumper"
        style="margin-top: 20px; justify-content: flex-end"
      />
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'

const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(128)

const tableData = reactive([
  { id: 1, name: '张三', department: '技术部', position: '高级工程师', phone: '13800138001', status: '在职' },
  { id: 2, name: '李四', department: '产品部', position: '产品经理', phone: '13800138002', status: '在职' },
  { id: 3, name: '王五', department: '市场部', position: '市场专员', phone: '13800138003', status: '离职' },
  { id: 4, name: '赵六', department: '人事部', position: 'HR专员', phone: '13800138004', status: '在职' },
  { id: 5, name: '钱七', department: '财务部', position: '会计', phone: '13800138005', status: '在职' }
])

const handleAdd = () => {
}
</script>

<style scoped lang="scss">
.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}
</style>
