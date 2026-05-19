<template>
  <div class="department-page">
    <el-card>
      <template #header>
        <div class="card-header">
          <span>部门管理</span>
          <el-button type="primary" @click="handleAdd">新增部门</el-button>
        </div>
      </template>
      <el-table :data="tableData" border stripe row-key="id">
        <el-table-column prop="id" label="ID" width="80" />
        <el-table-column prop="name" label="部门名称" />
        <el-table-column prop="leader" label="部门负责人" />
        <el-table-column prop="phone" label="联系电话" />
        <el-table-column prop="employeeCount" label="员工数量" />
        <el-table-column prop="status" label="状态">
          <template #default="{ row }">
            <el-tag :type="row.status === '启用' ? 'success' : 'info'">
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
    </el-card>
  </div>
</template>

<script setup lang="ts">
import { reactive } from 'vue'

const tableData = reactive([
  { id: 1, name: '技术部', leader: '张经理', phone: '13800138001', employeeCount: 30, status: '启用' },
  { id: 2, name: '产品部', leader: '李经理', phone: '13800138002', employeeCount: 15, status: '启用' },
  { id: 3, name: '市场部', leader: '王经理', phone: '13800138003', employeeCount: 25, status: '启用' },
  { id: 4, name: '人事部', leader: '赵经理', phone: '13800138004', employeeCount: 10, status: '启用' },
  { id: 5, name: '财务部', leader: '钱经理', phone: '13800138005', employeeCount: 8, status: '启用' }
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
