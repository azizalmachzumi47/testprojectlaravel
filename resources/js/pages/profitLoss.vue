<template>

    <div class="page">


        <!-- HEADER -->
        <div class="topbar">
            <div>
                <h1 class="title">
                    Laporan Profit / Loss
                </h1>
            </div>

            <div class="button-group">

                <a href="http://localhost:8000/transaksi" class="btn-back">
                    ← Back
                </a>

                <a href="javascript:void(0)" class="btn-export" @click="exportExcel">
                    ⬇ Export
                </a>

            </div>

        </div>

        <!-- CARD -->
        <div class="card">

            <div class="table-wrapper">

                <table class="profit-table">

                    <thead>

                        <tr>
                            <th rowspan="2" class="category-header">
                                Category
                            </th>

                            <th v-for="month in months" :key="month" class="month-header">
                                {{ month }}
                            </th>
                        </tr>

                        <tr>

                            <th v-for="month in months" :key="'sub-' + month" class="amount-header">
                                Amount
                            </th>

                        </tr>

                    </thead>

                    <tbody>

                        <!-- INCOME -->
                        <tr v-for="row in incomeRows" :key="row.category" class="income-row">

                            <td class="category-name">
                                {{ row.category }}
                            </td>

                            <td v-for="month in months" :key="month" class="text-right">
                                {{
                                    formatNumber(
                                        row.months[month] || 0
                                    )
                                }}
                            </td>

                        </tr>

                        <!-- TOTAL INCOME -->
                        <tr class="total-income-row">

                            <td>
                                Total Income
                            </td>

                            <td v-for="month in months" :key="'income-' + month" class="text-right">
                                {{
                                    formatNumber(
                                        totalIncome(month)
                                    )
                                }}
                            </td>

                        </tr>

                        <!-- EXPENSE -->
                        <tr v-for="row in expenseRows" :key="row.category" class="expense-row">

                            <td class="category-name">
                                {{ row.category }}
                            </td>

                            <td v-for="month in months" :key="month" class="text-right">
                                {{
                                    formatNumber(
                                        row.months[month] || 0
                                    )
                                }}
                            </td>

                        </tr>

                        <!-- TOTAL EXPENSE -->
                        <tr class="total-expense-row">

                            <td>
                                Total Expense
                            </td>

                            <td v-for="month in months" :key="'expense-' + month" class="text-right">
                                {{
                                    formatNumber(
                                        totalExpense(month)
                                    )
                                }}
                            </td>

                        </tr>

                        <!-- NET INCOME -->
                        <tr class="net-income-row">

                            <td>
                                Net Income
                            </td>

                            <td v-for="month in months" :key="'net-' + month" class="text-right">
                                {{
                                    formatNumber(
                                        totalIncome(month)
                                        -
                                        totalExpense(month)
                                    )
                                }}
                            </td>

                        </tr>

                    </tbody>

                </table>

            </div>

        </div>

    </div>

</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import axios from 'axios'
import ExcelJS from 'exceljs'
import { saveAs } from 'file-saver'

const rows = ref([])

onMounted(async () => {
    try {
        const response = await axios.get('/laporan-profitloss')
        rows.value = response.data
    } catch (error) {
        console.log(error)
    }
})

const months = computed(() => {
    return [
        ...new Set(rows.value.map(item => item.bulan))
    ].sort()
})

const groupedData = computed(() => {
    const result = {}

    rows.value.forEach(item => {
        if (!result[item.category]) {
            result[item.category] = {
                category: item.category,
                type: item.type,
                months: {}
            }
        }

        result[item.category].months[item.bulan] =
            Number(item.amount)
    })

    return Object.values(result)
})

const incomeRows = computed(() =>
    groupedData.value.filter(item => item.type === 'income')
)

const expenseRows = computed(() =>
    groupedData.value.filter(item => item.type === 'expense')
)

function totalIncome(month) {
    return incomeRows.value.reduce(
        (t, r) => t + (Number(r.months[month]) || 0),
        0
    )
}

function totalExpense(month) {
    return expenseRows.value.reduce(
        (t, r) => t + (Number(r.months[month]) || 0),
        0
    )
}

function formatNumber(value) {
    return new Intl.NumberFormat('id-ID').format(value)
}

// ================= EXPORT EXCEL =================
async function exportExcel() {

    const workbook = new ExcelJS.Workbook()
    const sheet = workbook.addWorksheet('ProfitLoss')

    const monthsList = months.value

    function border() {
        return {
            top: { style: 'thin' },
            left: { style: 'thin' },
            bottom: { style: 'thin' },
            right: { style: 'thin' }
        }
    }

    // ================= HEADER ROW 1 =================
    const headerRow1 = sheet.addRow([
        'Category',
        ...monthsList
    ])

    headerRow1.eachCell((cell) => {
        cell.font = { bold: true, color: { argb: 'FFFFFFFF' } }
        cell.fill = {
            type: 'pattern',
            pattern: 'solid',
            fgColor: { argb: 'FF2563EB' }
        }
        cell.alignment = { vertical: 'middle', horizontal: 'center' }
        cell.border = border()
    })

    // ================= HEADER ROW 2 =================
    const headerRow2 = sheet.addRow([
        '',
        ...monthsList.map(() => 'Amount')
    ])

    headerRow2.eachCell((cell, colNumber) => {
        cell.font = { bold: true, color: { argb: 'FFFFFFFF' } }
        cell.fill = {
            type: 'pattern',
            pattern: 'solid',
            fgColor: { argb: 'FF1D4ED8' }
        }
        cell.alignment = { horizontal: 'center' }
        cell.border = border()
    })

    // ================= MERGE CATEGORY =================
    sheet.mergeCells('A1:A2')

    const categoryCell = sheet.getCell('A1')
    categoryCell.alignment = {
        vertical: 'middle',
        horizontal: 'center'
    }

    // ================= ADD ROW =================
    function addRow(data, type) {
        const row = sheet.addRow(data)

        row.eachCell((cell, col) => {

            cell.border = border()

            cell.alignment = {
                vertical: 'middle',
                horizontal: col === 1 ? 'left' : 'right'
            }

            if (col === 1) {
                cell.font = { bold: true }
            }

            if (type === 'income') {
                cell.fill = {
                    type: 'pattern',
                    pattern: 'solid',
                    fgColor: { argb: 'FFEFFAF0' }
                }
            }

            if (type === 'expense') {
                cell.fill = {
                    type: 'pattern',
                    pattern: 'solid',
                    fgColor: { argb: 'FFFFF4E6' }
                }
            }

            if (type === 'total-income') {
                cell.fill = {
                    type: 'pattern',
                    pattern: 'solid',
                    fgColor: { argb: 'FF16A34A' }
                }
                cell.font = { bold: true, color: { argb: 'FFFFFFFF' } }
            }

            if (type === 'total-expense') {
                cell.fill = {
                    type: 'pattern',
                    pattern: 'solid',
                    fgColor: { argb: 'FFEA580C' }
                }
                cell.font = { bold: true, color: { argb: 'FFFFFFFF' } }
            }

            if (type === 'net') {
                cell.fill = {
                    type: 'pattern',
                    pattern: 'solid',
                    fgColor: { argb: 'FF0F172A' }
                }
                cell.font = { bold: true, color: { argb: 'FFFFFFFF' } }
            }
        })
    }

    // ================= INCOME =================
    incomeRows.value.forEach(r => {
        addRow([
            r.category,
            ...monthsList.map(m => r.months[m] || 0)
        ], 'income')
    })

    addRow([
        'Total Income',
        ...monthsList.map(m => totalIncome(m))
    ], 'total-income')

    sheet.addRow([])

    // ================= EXPENSE =================
    expenseRows.value.forEach(r => {
        addRow([
            r.category,
            ...monthsList.map(m => r.months[m] || 0)
        ], 'expense')
    })

    addRow([
        'Total Expense',
        ...monthsList.map(m => totalExpense(m))
    ], 'total-expense')

    sheet.addRow([])

    // ================= NET =================
    addRow([
        'Net Income',
        ...monthsList.map(m => totalIncome(m) - totalExpense(m))
    ], 'net')

    // ================= COLUMN WIDTH =================
    sheet.columns = [
        { width: 30 },
        ...monthsList.map(() => ({ width: 15 }))
    ]

    const buffer = await workbook.xlsx.writeBuffer()

    saveAs(
        new Blob([buffer]),
        'laporan_profit_loss.xlsx'
    )
}
</script>

<style scoped>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

.page {

    min-height: 100vh;

    background:
        linear-gradient(135deg,
            #f5f7fa 0%,
            #e4ecfb 100%);

    padding: 40px;

    font-family:
        Inter,
        Arial,
        sans-serif;
}

.topbar {

    display: flex;

    justify-content: space-between;

    align-items: center;

    margin-bottom: 25px;
}

.title {

    font-size: 34px;

    font-weight: 700;

    color: #1e293b;

    margin-bottom: 5px;
}

.subtitle {

    color: #64748b;

    font-size: 15px;
}

.card {

    background: white;

    border-radius: 20px;

    padding: 24px;

    box-shadow:
        0 10px 30px rgba(0, 0, 0, 0.08);

    overflow: hidden;
}

.table-wrapper {

    overflow-x: auto;
}

.profit-table {

    width: 100%;

    border-collapse: collapse;

    min-width: 800px;
}

.profit-table thead th {

    background:
        linear-gradient(135deg,
            #2563eb,
            #1d4ed8);

    color: white;

    font-size: 15px;

    font-weight: 600;

    padding: 16px;

    border: none;

    text-align: center;
}

.profit-table tbody td {

    padding: 14px 16px;

    border-bottom:
        1px solid #e2e8f0;

    font-size: 15px;

    transition: 0.2s;
}

.category-name {

    font-weight: 500;

    color: #334155;
}

.text-right {

    text-align: right;

    font-variant-numeric:
        tabular-nums;
}

.income-row {

    background: #f0fdf4;
}

.income-row:hover {

    background: #dcfce7;
}

.expense-row {

    background: #fff7ed;
}

.expense-row:hover {

    background: #ffedd5;
}

.total-income-row {

    background: #16a34a;

    color: white;

    font-weight: 700;
}

.total-income-row td {

    border-bottom: none;
}

.total-expense-row {

    background: #ea580c;

    color: white;

    font-weight: 700;
}

.total-expense-row td {

    border-bottom: none;
}

.net-income-row {

    background:
        linear-gradient(135deg,
            #0f172a,
            #1e293b);

    color: white;

    font-weight: 700;

    font-size: 16px;
}

.net-income-row td {

    border-bottom: none;
}

.export-button {

    background: #16a34a;
    color: white;
    padding: 10px 14px;
    border-radius: 10px;
    text-decoration: none;
    font-weight: 600;
}

.export-button:hover {
    background: #15803d;
}

.button-group {
    display: flex;
    gap: 10px;
    margin-top: 10px;
}

/* BACK BUTTON */
.btn-back {
    background: #64748b;
    color: white;
    padding: 6px 12px;
    font-size: 13px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.2s;
}

.btn-back:hover {
    background: #475569;
}

/* EXPORT BUTTON */
.btn-export {
    background: #16a34a;
    color: white;
    padding: 6px 12px;
    font-size: 13px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    transition: 0.2s;
}

.btn-export:hover {
    background: #15803d;
}

tbody tr {

    transition: all 0.2s ease;
}

tbody tr:hover {

    transform: scale(1.002);
}

@media (max-width: 768px) {

    .page {

        padding: 20px;
    }

    .title {

        font-size: 26px;
    }

    .card {

        padding: 15px;
    }

    .profit-table thead th,
    .profit-table tbody td {

        padding: 12px;
    }
}
</style>
