import React from 'react'
import { BrowserRouter, Routes, Route } from 'react-router-dom'
import { Activity, CreditCard, PieChart, TrendingUp, Zap } from 'lucide-react'
import { motion } from 'framer-motion'

function DashboardPreview() {
  return (
    <div className="min-h-screen p-8">
      {/* Navbar */}
      <nav className="glass rounded-full px-8 py-4 flex justify-between items-center mb-12">
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-full bg-emerald-500/20 flex items-center justify-center border border-emerald-500/50">
            <Zap className="text-emerald-400 w-5 h-5" />
          </div>
          <h1 className="text-xl font-bold tracking-tight">Smart<span className="text-emerald-400">Finance</span></h1>
        </div>
        <div className="flex gap-6 text-sm font-medium">
          <a href="#" className="hover:text-emerald-400 transition-colors">Dashboard</a>
          <a href="#" className="text-white/60 hover:text-white transition-colors">Transactions</a>
          <a href="#" className="text-white/60 hover:text-white transition-colors">AI Insights</a>
        </div>
        <div className="w-10 h-10 rounded-full bg-gradient-to-tr from-cyan-500 to-purple-500 p-0.5 cursor-pointer">
          <img src="https://i.pravatar.cc/150?img=11" alt="Avatar" className="w-full h-full rounded-full object-cover" />
        </div>
      </nav>

      {/* Hero Section */}
      <motion.div 
        initial={{ opacity: 0, y: 20 }}
        animate={{ opacity: 1, y: 0 }}
        className="max-w-6xl mx-auto"
      >
        <div className="mb-12">
          <h2 className="text-4xl font-bold mb-2">Welcome back, <span className="text-gradient">Alex</span></h2>
          <p className="text-white/60">Here is your AI-powered financial overview for today.</p>
        </div>

        {/* Stats Grid */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
          <div className="glass-card">
            <div className="flex justify-between items-start mb-4">
              <div>
                <p className="text-sm text-white/60 mb-1">Total Balance</p>
                <h3 className="text-3xl font-bold">$24,562.00</h3>
              </div>
              <div className="p-3 rounded-xl bg-cyan-500/10 text-cyan-400">
                <CreditCard className="w-6 h-6" />
              </div>
            </div>
            <div className="flex items-center text-sm text-emerald-400 gap-1 mt-4">
              <TrendingUp className="w-4 h-4" />
              <span>+2.4% this month</span>
            </div>
          </div>

          <div className="glass-card">
            <div className="flex justify-between items-start mb-4">
              <div>
                <p className="text-sm text-white/60 mb-1">Monthly Expenses</p>
                <h3 className="text-3xl font-bold">$3,240.50</h3>
              </div>
              <div className="p-3 rounded-xl bg-purple-500/10 text-purple-400">
                <Activity className="w-6 h-6" />
              </div>
            </div>
            <div className="w-full bg-navy-800 rounded-full h-1.5 mt-6">
              <div className="bg-gradient-to-r from-purple-500 to-cyan-500 h-1.5 rounded-full" style={{ width: '65%' }}></div>
            </div>
          </div>

          <div className="glass-card relative overflow-hidden group">
            <div className="absolute inset-0 bg-gradient-to-br from-emerald-500/10 to-cyan-500/10 group-hover:opacity-100 opacity-50 transition-opacity"></div>
            <div className="relative z-10 flex justify-between items-start mb-4">
              <div>
                <p className="text-sm text-emerald-400 mb-1 flex items-center gap-1">
                  <Zap className="w-3 h-3" /> AI Insight
                </p>
                <h3 className="text-lg font-medium leading-tight">You could save $120 this month by cancelling unused subscriptions.</h3>
              </div>
            </div>
            <button className="relative z-10 text-sm bg-white/10 hover:bg-white/20 px-4 py-2 rounded-lg transition-colors mt-2">
              View details
            </button>
          </div>
        </div>
      </motion.div>
    </div>
  )
}

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<DashboardPreview />} />
      </Routes>
    </BrowserRouter>
  )
}

export default App
