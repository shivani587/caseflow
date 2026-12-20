#!/usr/bin/env bash
set -euo pipefail
if [ ! -d "frontend/src/app" ]; then
  echo "ERROR: Run this script from your CaseFlow root folder (where frontend/ and backend/ live)."
  exit 1
fi
echo "Applying CASEFLOW UI/UX Redesign & Action-Oriented Dashboard..."

mkdir -p "$(dirname "frontend/src/styles.css")"
cat > "frontend/src/styles.css" <<'CASEFLOW_EOF'
:root {
  /* Core Brand & Neutral Palette */
  --cf-navy: #1E3A5F;
  --cf-navy-dark: #142740;
  --cf-navy-soft: #294B78;
  --cf-muted-blue: #3B6998;
  --cf-bg-main: #F4F7FB;
  --cf-surface: #FFFFFF;
  --cf-surface-subtle: #F9FBFD;
  --cf-border: #E3EAF3;
  --cf-border-strong: #CBD6E6;
  --cf-text-primary: #162235;
  --cf-text-secondary: #53657E;
  --cf-text-muted: #7B8CA3;

  /* Soft Pastel Status Palette */
  --cf-pastel-blue: #E6F1FF;
  --cf-pastel-blue-text: #1B4B8A;
  --cf-pastel-blue-border: #C5DCFA;

  --cf-pastel-lavender: #F1ECFF;
  --cf-pastel-lavender-text: #4B3299;
  --cf-pastel-lavender-border: #D9CCF8;

  --cf-pastel-mint: #E4F7EE;
  --cf-pastel-mint-text: #176A45;
  --cf-pastel-mint-border: #BEE8D3;

  --cf-pastel-peach: #FFF1E6;
  --cf-pastel-peach-text: #9A4414;
  --cf-pastel-peach-border: #F7D4BA;

  --cf-pastel-blush: #FFEAEE;
  --cf-pastel-blush-text: #A52236;
  --cf-pastel-blush-border: #F5C2CB;

  /* Action Plan Priority Colors */
  --cf-critical: #B42336;
  --cf-critical-bg: #FFF1F3;
  --cf-critical-border: #F5C2CB;
  --cf-high: #B55013;
  --cf-high-bg: #FFF6EE;
  --cf-high-border: #F7D4BA;
  --cf-upcoming: #1D4F91;
  --cf-upcoming-bg: #F1F6FF;
  --cf-upcoming-border: #C5DCFA;
  --cf-completed: #166A45;
  --cf-completed-bg: #F0FBF6;
  --cf-completed-border: #BEE8D3;

  /* Elevation & Radii */
  --cf-shadow-xs: 0 1px 2px rgba(20, 39, 64, 0.04);
  --cf-shadow-sm: 0 2px 8px rgba(30, 58, 95, 0.05);
  --cf-shadow-md: 0 8px 22px rgba(30, 58, 95, 0.08);
  --cf-shadow-lg: 0 14px 32px rgba(30, 58, 95, 0.12);
  --cf-radius-sm: 8px;
  --cf-radius: 12px;
  --cf-radius-lg: 16px;
}

* {
  box-sizing: border-box;
}

html, body {
  margin: 0;
  padding: 0;
  font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
  background-color: var(--cf-bg-main);
  color: var(--cf-text-primary);
  -webkit-font-smoothing: antialiased;
  font-size: 14px;
  line-height: 1.5;
}

h1, h2, h3, h4, .serif-heading {
  font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
  color: var(--cf-navy);
  margin-top: 0;
  letter-spacing: -0.01em;
}

a {
  color: inherit;
}

/* Layout Containers */
.cf-page-container {
  padding: 24px 32px 48px;
  max-width: 1440px;
  margin: 0 auto;
}

@media (max-width: 900px) {
  .cf-page-container {
    padding: 16px 16px 36px;
  }
}

.cf-page-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 22px;
  flex-wrap: wrap;
  gap: 16px;
}

.cf-page-title {
  font-size: 24px;
  font-weight: 700;
  color: var(--cf-navy);
  margin: 0 0 4px 0;
  letter-spacing: -0.02em;
}

.cf-page-subtitle {
  font-size: 14px;
  color: var(--cf-text-secondary);
  margin: 0;
}

.cf-section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin: 28px 0 14px;
  flex-wrap: wrap;
  gap: 10px;
}

.cf-section-title {
  font-size: 16px;
  font-weight: 700;
  color: var(--cf-navy);
  margin: 0;
  display: flex;
  align-items: center;
  gap: 8px;
}

.cf-section-title mat-icon {
  font-size: 20px;
  width: 20px;
  height: 20px;
  color: var(--cf-muted-blue);
}

.cf-section-link {
  font-size: 13px;
  color: var(--cf-muted-blue);
  text-decoration: none;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  gap: 4px;
  transition: color 0.15s ease;
}

.cf-section-link:hover {
  color: var(--cf-navy);
  text-decoration: underline;
}

/* Cards & Grids */
.cf-card {
  background: var(--cf-surface);
  border: 1px solid var(--cf-border);
  border-radius: var(--cf-radius);
  box-shadow: var(--cf-shadow-sm);
  padding: 20px 22px;
  margin-bottom: 20px;
  transition: box-shadow 0.15s ease, border-color 0.15s ease;
}

.cf-card:hover {
  box-shadow: var(--cf-shadow-md);
}

.cf-grid-5 {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(195px, 1fr));
  gap: 14px;
  margin-bottom: 20px;
}

.cf-grid-4 {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 16px;
  margin-bottom: 20px;
}

.cf-grid-3 {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 18px;
  margin-bottom: 20px;
}

.cf-grid-2 {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(420px, 1fr));
  gap: 20px;
  margin-bottom: 20px;
}

@media (max-width: 640px) {
  .cf-grid-2 {
    grid-template-columns: 1fr;
  }
}

/* Compact Stat Cards */
.cf-stat-card {
  background: var(--cf-surface);
  border: 1px solid var(--cf-border);
  border-radius: var(--cf-radius);
  padding: 16px 18px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  box-shadow: var(--cf-shadow-xs);
  transition: transform 0.15s ease, box-shadow 0.15s ease, border-color 0.15s ease;
  text-decoration: none;
  color: inherit;
}

.cf-stat-card:hover {
  transform: translateY(-2px);
  box-shadow: var(--cf-shadow-md);
  border-color: var(--cf-border-strong);
}

.cf-stat-value {
  font-size: 26px;
  font-weight: 700;
  color: var(--cf-navy);
  line-height: 1.15;
  letter-spacing: -0.02em;
}

.cf-stat-label {
  font-size: 12.5px;
  font-weight: 500;
  color: var(--cf-text-secondary);
  margin-top: 4px;
}

.cf-stat-icon {
  width: 44px;
  height: 44px;
  border-radius: 11px;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.cf-stat-icon mat-icon {
  font-size: 22px;
  width: 22px;
  height: 22px;
}

/* Badges & Status Pills */
.cf-badge {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 3px 10px;
  border-radius: 999px;
  font-size: 11.5px;
  font-weight: 600;
  letter-spacing: 0.2px;
  white-space: nowrap;
  border: 1px solid transparent;
}

.cf-badge mat-icon {
  font-size: 13px;
  width: 13px;
  height: 13px;
}

.badge-blue {
  background-color: var(--cf-pastel-blue);
  color: var(--cf-pastel-blue-text);
  border-color: var(--cf-pastel-blue-border);
}

.badge-lavender {
  background-color: var(--cf-pastel-lavender);
  color: var(--cf-pastel-lavender-text);
  border-color: var(--cf-pastel-lavender-border);
}

.badge-mint {
  background-color: var(--cf-pastel-mint);
  color: var(--cf-pastel-mint-text);
  border-color: var(--cf-pastel-mint-border);
}

.badge-peach {
  background-color: var(--cf-pastel-peach);
  color: var(--cf-pastel-peach-text);
  border-color: var(--cf-pastel-peach-border);
}

.badge-blush {
  background-color: var(--cf-pastel-blush);
  color: var(--cf-pastel-blush-text);
  border-color: var(--cf-pastel-blush-border);
}

/* Filter Pills */
.cf-pill-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.cf-pill-tab {
  display: inline-flex;
  align-items: center;
  gap: 7px;
  padding: 7px 14px;
  border-radius: 999px;
  border: 1px solid var(--cf-border);
  background: var(--cf-surface);
  color: var(--cf-text-secondary);
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.15s ease;
  font-family: inherit;
}

.cf-pill-tab:hover {
  border-color: var(--cf-muted-blue);
  color: var(--cf-navy);
}

.cf-pill-tab.active {
  background: var(--cf-navy);
  border-color: var(--cf-navy);
  color: #FFFFFF;
}

.cf-pill-tab .tab-count {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  min-width: 20px;
  height: 20px;
  padding: 0 6px;
  border-radius: 999px;
  font-size: 11px;
  font-weight: 700;
  background: var(--cf-bg-main);
  color: var(--cf-text-primary);
}

.cf-pill-tab.active .tab-count {
  background: rgba(255, 255, 255, 0.22);
  color: #FFFFFF;
}

.cf-pill-tab.tab-critical.active {
  background: var(--cf-critical);
  border-color: var(--cf-critical);
}

.cf-pill-tab.tab-high.active {
  background: var(--cf-high);
  border-color: var(--cf-high);
}

.cf-pill-tab.tab-completed.active {
  background: var(--cf-completed);
  border-color: var(--cf-completed);
}

/* Action Cards (Today's Action Plan) */
.cf-action-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  padding: 15px 18px;
  border-radius: 12px;
  background: var(--cf-surface);
  border: 1px solid var(--cf-border);
  border-left-width: 4px;
  box-shadow: var(--cf-shadow-xs);
  transition: transform 0.14s ease, box-shadow 0.14s ease, border-color 0.14s ease;
}

.cf-action-card:hover {
  transform: translateY(-1px);
  box-shadow: var(--cf-shadow-md);
}

.cf-action-card.priority-CRITICAL {
  border-left-color: var(--cf-critical);
  background: linear-gradient(90deg, rgba(255, 234, 238, 0.45) 0%, #FFFFFF 28%);
}

.cf-action-card.priority-HIGH {
  border-left-color: var(--cf-high);
  background: linear-gradient(90deg, rgba(255, 241, 230, 0.5) 0%, #FFFFFF 28%);
}

.cf-action-card.priority-UPCOMING {
  border-left-color: var(--cf-upcoming);
  background: linear-gradient(90deg, rgba(230, 241, 255, 0.4) 0%, #FFFFFF 28%);
}

.cf-action-card.priority-COMPLETED {
  border-left-color: var(--cf-completed);
  background: linear-gradient(90deg, rgba(228, 247, 238, 0.45) 0%, #FFFFFF 28%);
  opacity: 0.88;
}

@media (max-width: 760px) {
  .cf-action-card {
    flex-direction: column;
    align-items: flex-start;
  }
}

/* Tables */
.cf-table-wrap {
  width: 100%;
  overflow-x: auto;
}

.cf-table {
  width: 100%;
  border-collapse: collapse;
}

.cf-table th {
  text-align: left;
  padding: 11px 14px;
  font-size: 11.5px;
  font-weight: 700;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  color: var(--cf-text-secondary);
  background: #F4F7FB;
  border-bottom: 1px solid var(--cf-border);
  white-space: nowrap;
}

.cf-table td {
  padding: 13px 14px;
  font-size: 13.5px;
  border-bottom: 1px solid var(--cf-border);
  vertical-align: middle;
}

.cf-table tr:last-child td {
  border-bottom: none;
}

.cf-table tr:hover td {
  background-color: #F8FBFF;
}

/* Buttons */
.cf-btn-primary {
  background-color: var(--cf-navy) !important;
  color: #FFFFFF !important;
  border-radius: var(--cf-radius-sm) !important;
  font-weight: 600 !important;
  padding: 0 18px !important;
  height: 38px !important;
  letter-spacing: 0.1px !important;
}

.cf-btn-primary:hover {
  background-color: var(--cf-navy-dark) !important;
}

.cf-btn-outline {
  border: 1px solid var(--cf-border-strong) !important;
  color: var(--cf-navy) !important;
  background-color: #FFFFFF !important;
  border-radius: var(--cf-radius-sm) !important;
  font-weight: 600 !important;
  height: 38px !important;
}

.cf-btn-outline:hover {
  background-color: var(--cf-surface-subtle) !important;
  border-color: var(--cf-muted-blue) !important;
}

.cf-form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 16px;
}

/* Empty & Loading States */
.cf-empty-state {
  text-align: center;
  padding: 36px 20px;
  color: var(--cf-text-secondary);
  background: var(--cf-surface-subtle);
  border: 1px dashed var(--cf-border-strong);
  border-radius: var(--cf-radius);
}

.cf-empty-state mat-icon {
  font-size: 38px;
  width: 38px;
  height: 38px;
  color: #9FB2C9;
  margin-bottom: 8px;
}

.cf-skeleton {
  background: linear-gradient(90deg, #EEF3F8 25%, #E2E9F2 50%, #EEF3F8 75%);
  background-size: 200% 100%;
  animation: cf-shimmer 1.4s infinite linear;
  border-radius: 10px;
}

@keyframes cf-shimmer {
  0% { background-position: 200% 0; }
  100% { background-position: -200% 0; }
}

/* Attention Strip Items */
.cf-attention-item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 13px 16px;
  border-radius: 10px;
  background: var(--cf-surface);
  border: 1px solid var(--cf-border);
  text-decoration: none;
  color: inherit;
  transition: all 0.15s ease;
}

.cf-attention-item:hover {
  border-color: var(--cf-muted-blue);
  box-shadow: var(--cf-shadow-sm);
  transform: translateY(-1px);
}

/* Quick Access Shortcuts */
.cf-quick-btn {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 12px 15px;
  border-radius: 10px;
  background: var(--cf-surface);
  border: 1px solid var(--cf-border);
  text-decoration: none;
  color: var(--cf-navy);
  font-weight: 600;
  font-size: 13px;
  transition: all 0.15s ease;
  box-shadow: var(--cf-shadow-xs);
}

.cf-quick-btn:hover {
  background: var(--cf-pastel-blue);
  border-color: var(--cf-pastel-blue-border);
  transform: translateY(-1px);
}

.cf-quick-btn mat-icon {
  font-size: 20px;
  width: 20px;
  height: 20px;
  color: var(--cf-muted-blue);
}

/* Input Controls */
.cf-select, .cf-input {
  height: 36px;
  padding: 0 12px;
  border: 1px solid var(--cf-border-strong);
  border-radius: 8px;
  background: #FFFFFF;
  color: var(--cf-text-primary);
  font-family: inherit;
  font-size: 13px;
  outline: none;
  transition: border-color 0.15s ease, box-shadow 0.15s ease;
}

.cf-select:focus, .cf-input:focus {
  border-color: var(--cf-muted-blue);
  box-shadow: 0 0 0 3px rgba(59, 105, 152, 0.12);
}

/* Responsive Sidebar Helpers */
@media (max-width: 960px) {
  .cf-hide-mobile {
    display: none !important;
  }
}
CASEFLOW_EOF
echo "  ✓ Updated frontend/src/styles.css"

mkdir -p "$(dirname "frontend/src/app/features/advocate/layout/advocate-layout.component.ts")"
cat > "frontend/src/app/features/advocate/layout/advocate-layout.component.ts" <<'CASEFLOW_EOF'
import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { NavigationEnd, Router, RouterModule } from '@angular/router';
import { filter } from 'rxjs/operators';
import { MatIconModule } from '@angular/material/icon';
import { MatButtonModule } from '@angular/material/button';
import { MatBadgeModule } from '@angular/material/badge';
import { MatTooltipModule } from '@angular/material/tooltip';
import { AuthService } from '../../../core/services/auth.service';
import { DocumentNotificationService } from '../../../core/services/document-notification.service';

@Component({
  selector: 'app-advocate-layout',
  standalone: true,
  imports: [
    CommonModule,
    FormsModule,
    RouterModule,
    MatIconModule,
    MatButtonModule,
    MatBadgeModule,
    MatTooltipModule
  ],
  template: `
    <div class="shell-wrapper">
      <!-- Sidebar -->
      <aside class="sidebar" [class.collapsed]="isCollapsed">
        <!-- Brand Header -->
        <div class="brand-header">
          <div class="brand-identity" *ngIf="!isCollapsed">
            <div class="brand-mark">
              <mat-icon>balance</mat-icon>
            </div>
            <div>
              <div class="brand-title">CASEFLOW</div>
              <div class="brand-sub">Advocate Workspace</div>
            </div>
          </div>
          <div class="brand-mark" *ngIf="isCollapsed" matTooltip="CASEFLOW" matTooltipPosition="right">
            <mat-icon>balance</mat-icon>
          </div>
          <button
            class="collapse-btn"
            (click)="isCollapsed = !isCollapsed"
            [matTooltip]="isCollapsed ? 'Expand sidebar' : 'Collapse sidebar'"
            matTooltipPosition="right"
            aria-label="Toggle sidebar">
            <mat-icon>{{ isCollapsed ? 'chevron_right' : 'chevron_left' }}</mat-icon>
          </button>
        </div>

        <!-- Navigation -->
        <nav class="nav-scroll">
          <div class="nav-group-label" *ngIf="!isCollapsed">Daily Focus</div>
          <a routerLink="/advocate/dashboard" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Today\\'s Action Plan' : ''" matTooltipPosition="right">
            <mat-icon>bolt</mat-icon>
            <span *ngIf="!isCollapsed">Action Dashboard</span>
          </a>

          <div class="nav-group-label" *ngIf="!isCollapsed">Practice Management</div>
          <a routerLink="/advocate/cases" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Cases' : ''" matTooltipPosition="right">
            <mat-icon>folder_shared</mat-icon>
            <span *ngIf="!isCollapsed">Cases</span>
          </a>
          <a routerLink="/advocate/clients" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Clients' : ''" matTooltipPosition="right">
            <mat-icon>people</mat-icon>
            <span *ngIf="!isCollapsed">Clients</span>
          </a>
          <a routerLink="/advocate/hearings" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Hearings & Calendar' : ''" matTooltipPosition="right">
            <mat-icon>event_note</mat-icon>
            <span *ngIf="!isCollapsed">Hearings & Calendar</span>
          </a>

          <div class="nav-group-label" *ngIf="!isCollapsed">Action Workflow</div>
          <a routerLink="/advocate/tasks" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Tasks' : ''" matTooltipPosition="right">
            <mat-icon>task_alt</mat-icon>
            <span *ngIf="!isCollapsed">Tasks</span>
          </a>
          <a routerLink="/advocate/documents" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Documents' : ''" matTooltipPosition="right">
            <mat-icon>description</mat-icon>
            <span *ngIf="!isCollapsed">Documents</span>
          </a>
          <a routerLink="/advocate/pending-actions" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Pending Actions' : ''" matTooltipPosition="right">
            <mat-icon>pending_actions</mat-icon>
            <span *ngIf="!isCollapsed">Pending Actions</span>
          </a>
          <a routerLink="/advocate/client-requests" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Client Follow-Ups' : ''" matTooltipPosition="right">
            <mat-icon>question_answer</mat-icon>
            <span *ngIf="!isCollapsed">Client Follow-Ups</span>
          </a>

          <div class="nav-group-label" *ngIf="!isCollapsed">Alerts & Account</div>
          <a routerLink="/advocate/notifications" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Notifications' : ''" matTooltipPosition="right">
            <mat-icon [matBadge]="isCollapsed && unreadCount > 0 ? unreadCount : null" matBadgeColor="warn" matBadgeSize="small">notifications</mat-icon>
            <span *ngIf="!isCollapsed">Notifications</span>
            <span *ngIf="!isCollapsed && unreadCount > 0" class="unread-pill">{{ unreadCount }}</span>
          </a>
          <a routerLink="/advocate/profile" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Profile & Settings' : ''" matTooltipPosition="right">
            <mat-icon>manage_accounts</mat-icon>
            <span *ngIf="!isCollapsed">Profile & Settings</span>
          </a>
        </nav>

        <!-- Sidebar Footer -->
        <div class="sidebar-footer">
          <div class="user-card" *ngIf="!isCollapsed">
            <div class="user-avatar">{{ userInitials }}</div>
            <div style="min-width: 0;">
              <div class="user-name">{{ authService.currentUser?.fullName }}</div>
              <div class="user-email">{{ authService.currentUser?.email }}</div>
            </div>
          </div>
          <button
            mat-stroked-button
            class="logout-btn"
            (click)="authService.logout()"
            [matTooltip]="isCollapsed ? 'Sign Out' : ''"
            matTooltipPosition="right">
            <mat-icon>logout</mat-icon>
            <span *ngIf="!isCollapsed">Sign Out</span>
          </button>
        </div>
      </aside>

      <!-- Main Area -->
      <div class="main-area">
        <header class="topbar">
          <div class="topbar-left">
            <div>
              <div class="topbar-title">{{ activeTitle }}</div>
              <div class="topbar-tagline cf-hide-mobile">Simplify Cases. Strengthen Justice.</div>
            </div>
          </div>

          <div class="topbar-right">
            <div class="topbar-search cf-hide-mobile">
              <mat-icon>search</mat-icon>
              <input
                type="text"
                [(ngModel)]="quickSearch"
                (keyup.enter)="goToSearch()"
                placeholder="Jump to cases, clients..."
                aria-label="Quick search" />
            </div>

            <a routerLink="/advocate/tasks" class="topbar-quick-action cf-hide-mobile" matTooltip="Open Tasks">
              <mat-icon>add_task</mat-icon>
              <span>Tasks</span>
            </a>

            <a routerLink="/advocate/notifications" class="notif-icon-btn" matTooltip="Notifications">
              <mat-icon [matBadge]="unreadCount > 0 ? unreadCount : null" matBadgeColor="warn" matBadgeSize="small">notifications_none</mat-icon>
            </a>

            <span class="cf-badge badge-blue cf-hide-mobile">
              <mat-icon>gavel</mat-icon>
              ADVOCATE
            </span>
          </div>
        </header>

        <main class="content-scroll">
          <router-outlet></router-outlet>
        </main>
      </div>
    </div>
  `,
  styles: [`
    .shell-wrapper {
      display: flex;
      min-height: 100vh;
      background-color: var(--cf-bg-main);
    }
    .sidebar {
      width: 262px;
      background: linear-gradient(180deg, #1E3A5F 0%, #152A46 100%);
      color: #FFFFFF;
      display: flex;
      flex-direction: column;
      flex-shrink: 0;
      transition: width 0.2s ease;
      position: sticky;
      top: 0;
      height: 100vh;
      z-index: 20;
    }
    .sidebar.collapsed {
      width: 78px;
    }
    .brand-header {
      padding: 18px 16px;
      border-bottom: 1px solid rgba(255, 255, 255, 0.1);
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      min-height: 70px;
    }
    .brand-identity {
      display: flex;
      align-items: center;
      gap: 11px;
      min-width: 0;
    }
    .brand-mark {
      width: 38px;
      height: 38px;
      border-radius: 10px;
      background: rgba(166, 200, 255, 0.18);
      border: 1px solid rgba(166, 200, 255, 0.35);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }
    .brand-mark mat-icon {
      color: #B9D4FF;
      font-size: 21px;
      width: 21px;
      height: 21px;
    }
    .brand-title {
      font-size: 16.5px;
      font-weight: 800;
      letter-spacing: 0.7px;
      line-height: 1.1;
    }
    .brand-sub {
      font-size: 11px;
      color: #B8CEEB;
      margin-top: 2px;
    }
    .collapse-btn {
      width: 28px;
      height: 28px;
      border-radius: 7px;
      border: 1px solid rgba(255, 255, 255, 0.18);
      background: rgba(255, 255, 255, 0.06);
      color: #DCE9FA;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      padding: 0;
      flex-shrink: 0;
    }
    .collapse-btn:hover {
      background: rgba(255, 255, 255, 0.16);
    }
    .collapse-btn mat-icon {
      font-size: 18px;
      width: 18px;
      height: 18px;
    }
    .nav-scroll {
      flex: 1;
      overflow-y: auto;
      padding: 12px 10px;
      display: flex;
      flex-direction: column;
      gap: 3px;
    }
    .nav-group-label {
      font-size: 10.5px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.7px;
      color: rgba(191, 215, 255, 0.65);
      padding: 12px 12px 4px;
    }
    .nav-link {
      display: flex;
      align-items: center;
      gap: 12px;
      padding: 10px 12px;
      color: rgba(255, 255, 255, 0.82);
      text-decoration: none;
      border-radius: 9px;
      font-size: 13.5px;
      font-weight: 500;
      transition: background 0.15s ease, color 0.15s ease;
      white-space: nowrap;
      overflow: hidden;
    }
    .sidebar.collapsed .nav-link {
      justify-content: center;
      padding: 11px 8px;
    }
    .nav-link mat-icon {
      font-size: 20px;
      width: 20px;
      height: 20px;
      flex-shrink: 0;
    }
    .nav-link:hover {
      background: rgba(255, 255, 255, 0.09);
      color: #FFFFFF;
    }
    .active-nav {
      background: rgba(166, 200, 255, 0.22) !important;
      color: #FFFFFF !important;
      font-weight: 600;
      box-shadow: inset 3px 0 0 #9AC4FF;
    }
    .unread-pill {
      margin-left: auto;
      background: #FF94A3;
      color: #1A2536;
      font-weight: 700;
      font-size: 11px;
      padding: 1px 7px;
      border-radius: 999px;
    }
    .sidebar-footer {
      padding: 14px 12px;
      border-top: 1px solid rgba(255, 255, 255, 0.1);
    }
    .user-card {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 10px;
      padding: 6px 6px;
    }
    .user-avatar {
      width: 34px;
      height: 34px;
      border-radius: 50%;
      background: #3B6998;
      color: #FFFFFF;
      font-size: 12px;
      font-weight: 700;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }
    .user-name {
      font-size: 13px;
      font-weight: 600;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }
    .user-email {
      font-size: 11px;
      color: #B8CEEB;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }
    .logout-btn {
      width: 100%;
      color: #FFFFFF !important;
      border-color: rgba(255, 255, 255, 0.25) !important;
      border-radius: 8px !important;
      font-size: 13px !important;
    }
    .main-area {
      flex: 1;
      display: flex;
      flex-direction: column;
      min-width: 0;
    }
    .topbar {
      height: 66px;
      background: rgba(255, 255, 255, 0.94);
      backdrop-filter: blur(8px);
      border-bottom: 1px solid var(--cf-border);
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0 28px;
      position: sticky;
      top: 0;
      z-index: 15;
    }
    .topbar-title {
      font-size: 15.5px;
      font-weight: 700;
      color: var(--cf-navy);
      line-height: 1.2;
    }
    .topbar-tagline {
      font-size: 11.5px;
      color: var(--cf-text-muted);
    }
    .topbar-right {
      display: flex;
      align-items: center;
      gap: 14px;
    }
    .topbar-search {
      display: flex;
      align-items: center;
      gap: 7px;
      background: var(--cf-bg-main);
      border: 1px solid var(--cf-border);
      border-radius: 8px;
      padding: 0 11px;
      height: 36px;
      width: 225px;
    }
    .topbar-search mat-icon {
      font-size: 18px;
      width: 18px;
      height: 18px;
      color: var(--cf-text-muted);
    }
    .topbar-search input {
      border: none;
      background: transparent;
      outline: none;
      font-size: 13px;
      color: var(--cf-text-primary);
      width: 100%;
      font-family: inherit;
    }
    .topbar-quick-action {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 6px 12px;
      border-radius: 8px;
      border: 1px solid var(--cf-border);
      background: #FFFFFF;
      color: var(--cf-navy);
      font-size: 12.5px;
      font-weight: 600;
      text-decoration: none;
      transition: all 0.15s ease;
    }
    .topbar-quick-action:hover {
      background: var(--cf-pastel-blue);
      border-color: var(--cf-pastel-blue-border);
    }
    .topbar-quick-action mat-icon {
      font-size: 17px;
      width: 17px;
      height: 17px;
    }
    .notif-icon-btn {
      width: 36px;
      height: 36px;
      border-radius: 8px;
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--cf-navy);
      text-decoration: none;
      border: 1px solid var(--cf-border);
      background: #FFFFFF;
    }
    .notif-icon-btn:hover {
      background: var(--cf-bg-main);
    }
    .content-scroll {
      flex: 1;
      min-width: 0;
    }
    @media (max-width: 900px) {
      .sidebar {
        width: 72px;
      }
      .topbar {
        padding: 0 16px;
      }
    }
  `]
})
export class AdvocateLayoutComponent implements OnInit {
  unreadCount = 0;
  isCollapsed = false;
  quickSearch = '';
  activeTitle = "Today's Action Plan";

  private readonly routeTitles: Record<string, string> = {
    '/advocate/dashboard': "Today's Action Plan",
    '/advocate/cases': 'Case Management',
    '/advocate/clients': 'Clients Directory',
    '/advocate/hearings': 'Hearings & Calendar',
    '/advocate/tasks': 'Tasks & Deadlines',
    '/advocate/documents': 'Document Center',
    '/advocate/pending-actions': 'Pending Actions',
    '/advocate/client-requests': 'Client Follow-Ups',
    '/advocate/notifications': 'Notification Center',
    '/advocate/profile': 'Profile & Settings'
  };

  constructor(
    public authService: AuthService,
    private docNotifService: DocumentNotificationService,
    private router: Router
  ) {}

  get userInitials(): string {
    const name = this.authService.currentUser?.fullName || 'AD';
    const parts = name.replace(/^Adv\.?\s*/i, '').trim().split(/\s+/);
    return (parts[0]?.[0] || 'A') + (parts[1]?.[0] || parts[0]?.[1] || 'D');
  }

  ngOnInit(): void {
    this.docNotifService.unreadCount$.subscribe(count => (this.unreadCount = count));
    this.updateTitle(this.router.url);
    this.router.events
      .pipe(filter(e => e instanceof NavigationEnd))
      .subscribe((e: any) => this.updateTitle(e.urlAfterRedirects || e.url));
  }

  private updateTitle(url: string): void {
    const match = Object.keys(this.routeTitles).find(path => url.startsWith(path));
    if (match) {
      this.activeTitle = this.routeTitles[match];
    } else if (url.includes('/advocate/cases/')) {
      this.activeTitle = 'Case Details';
    }
  }

  goToSearch(): void {
    const q = this.quickSearch.trim();
    if (!q) return;
    this.router.navigate(['/advocate/cases'], { queryParams: { search: q } });
  }
}
CASEFLOW_EOF
echo "  ✓ Updated frontend/src/app/features/advocate/layout/advocate-layout.component.ts"

mkdir -p "$(dirname "frontend/src/app/features/advocate/dashboard/advocate-dashboard.component.ts")"
cat > "frontend/src/app/features/advocate/dashboard/advocate-dashboard.component.ts" <<'CASEFLOW_EOF'
import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterModule } from '@angular/router';
import { forkJoin, of } from 'rxjs';
import { catchError } from 'rxjs/operators';
import { MatIconModule } from '@angular/material/icon';
import { MatButtonModule } from '@angular/material/button';
import { MatSnackBar, MatSnackBarModule } from '@angular/material/snack-bar';
import { MatTooltipModule } from '@angular/material/tooltip';
import { AdvocateApiService } from '../../../core/services/advocate-api.service';
import { AuthService } from '../../../core/services/auth.service';
import {
  AdvocateDashboardModel,
  DocumentModel,
  PendingActionModel,
  TaskModel
} from '../../../core/models/caseflow.models';

type ActionPriority = 'CRITICAL' | 'HIGH' | 'UPCOMING' | 'COMPLETED';
type ActionKind = 'TASK' | 'DOCUMENT' | 'PENDING_ACTION' | 'CLIENT_REQUEST' | 'HEARING' | 'DEADLINE';

interface ActionItem {
  id: string;
  kind: ActionKind;
  priority: ActionPriority;
  priorityLabel: string;
  priorityIcon: string;
  title: string;
  reason: string;
  caseId?: number;
  caseNumber?: string;
  caseTitle?: string;
  clientName?: string;
  dueDate?: string;
  relativeDue: string;
  daysFromNow: number | null;
  statusLabel: string;
  primaryButtonLabel: string;
  primaryIcon: string;
  route: string | any[];
  canInlineComplete?: boolean;
  canInlineVerify?: boolean;
  rawTask?: TaskModel;
  rawDocument?: DocumentModel;
  rawPendingAction?: PendingActionModel;
}

@Component({
  selector: 'app-advocate-dashboard',
  standalone: true,
  imports: [
    CommonModule,
    FormsModule,
    RouterModule,
    MatIconModule,
    MatButtonModule,
    MatSnackBarModule,
    MatTooltipModule
  ],
  template: `
    <div class="cf-page-container">
      <!-- Greeting Header -->
      <div class="cf-page-header">
        <div>
          <h1 class="cf-page-title">{{ greeting }}, {{ advocateShortName }}</h1>
          <p class="cf-page-subtitle">
            {{ todayLabel }}
            <span *ngIf="dashboard"> · </span>
            <strong *ngIf="dashboard && criticalCount > 0" style="color: var(--cf-critical);">
              {{ criticalCount }} critical item{{ criticalCount === 1 ? '' : 's' }}
            </strong>
            <span *ngIf="dashboard && criticalCount > 0 && highCount > 0"> · </span>
            <strong *ngIf="dashboard && highCount > 0" style="color: var(--cf-high);">
              {{ highCount }} high priority
            </strong>
            <span *ngIf="dashboard && criticalCount === 0 && highCount === 0" style="color: var(--cf-completed); font-weight: 600;">
              No urgent blockers today
            </span>
          </p>
        </div>

        <div style="display: flex; gap: 10px; flex-wrap: wrap;">
          <a mat-flat-button class="cf-btn-primary" routerLink="/advocate/cases">
            <mat-icon>add</mat-icon> New Case
          </a>
          <a mat-stroked-button class="cf-btn-outline" routerLink="/advocate/tasks">
            <mat-icon>add_task</mat-icon> New Task
          </a>
          <button mat-stroked-button class="cf-btn-outline" (click)="loadDashboard()" [disabled]="loading">
            <mat-icon>refresh</mat-icon> Refresh
          </button>
        </div>
      </div>

      <!-- Loading Skeleton -->
      <div *ngIf="loading && !dashboard">
        <div class="cf-card" style="padding: 24px;">
          <div class="cf-skeleton" style="height: 28px; width: 260px; margin-bottom: 18px;"></div>
          <div class="cf-skeleton" style="height: 76px; width: 100%; margin-bottom: 12px;"></div>
          <div class="cf-skeleton" style="height: 76px; width: 100%; margin-bottom: 12px;"></div>
          <div class="cf-skeleton" style="height: 76px; width: 100%;"></div>
        </div>
      </div>

      <ng-container *ngIf="dashboard">
        <!-- ======================================================= -->
        <!-- CENTERPIECE: TODAY'S ACTION PLAN (ABOVE STATISTICS)     -->
        <!-- ======================================================= -->
        <section class="action-plan-shell">
          <div class="action-plan-header">
            <div>
              <div style="display: flex; align-items: center; gap: 10px; flex-wrap: wrap;">
                <span class="plan-icon-badge">
                  <mat-icon>bolt</mat-icon>
                </span>
                <h2 style="margin: 0; font-size: 20px; font-weight: 800; color: var(--cf-navy);">
                  Today's Action Plan
                </h2>
                <span class="cf-badge badge-blue">{{ openActionCount }} open</span>
              </div>
              <p style="margin: 4px 0 0 42px; font-size: 13px; color: var(--cf-text-secondary);">
                Prioritized automatically from real hearing dates, overdue deadlines, pending tasks, document reviews, and client follow-ups.
              </p>
            </div>
          </div>

          <!-- Filter Bar -->
          <div class="filter-bar">
            <div class="cf-pill-tabs">
              <button type="button" class="cf-pill-tab" [class.active]="selectedTab === 'OPEN'" (click)="selectedTab = 'OPEN'">
                All Open <span class="tab-count">{{ openActionCount }}</span>
              </button>
              <button type="button" class="cf-pill-tab tab-critical" [class.active]="selectedTab === 'CRITICAL'" (click)="selectedTab = 'CRITICAL'">
                <mat-icon style="font-size:15px;width:15px;height:15px;">error</mat-icon>
                Critical / Overdue <span class="tab-count">{{ criticalCount }}</span>
              </button>
              <button type="button" class="cf-pill-tab tab-high" [class.active]="selectedTab === 'HIGH'" (click)="selectedTab = 'HIGH'">
                <mat-icon style="font-size:15px;width:15px;height:15px;">priority_high</mat-icon>
                High Priority <span class="tab-count">{{ highCount }}</span>
              </button>
              <button type="button" class="cf-pill-tab" [class.active]="selectedTab === 'UPCOMING'" (click)="selectedTab = 'UPCOMING'">
                Upcoming <span class="tab-count">{{ upcomingCount }}</span>
              </button>
              <button type="button" class="cf-pill-tab tab-completed" [class.active]="selectedTab === 'COMPLETED'" (click)="selectedTab = 'COMPLETED'">
                Completed <span class="tab-count">{{ completedCount }}</span>
              </button>
            </div>

            <div style="display: flex; gap: 8px; flex-wrap: wrap; align-items: center;">
              <select class="cf-select" [(ngModel)]="dueFilter" aria-label="Filter by due date">
                <option value="ALL">Any Due Date</option>
                <option value="OVERDUE_OR_TODAY">Overdue / Today</option>
                <option value="NEXT_3">Next 3 Days</option>
                <option value="NEXT_7">Next 7 Days</option>
              </select>
              <input
                type="text"
                class="cf-input"
                [(ngModel)]="searchTerm"
                placeholder="Filter case, client, action..."
                style="width: 210px;"
                aria-label="Filter action plan" />
            </div>
          </div>

          <!-- Action Cards List -->
          <div class="action-list" *ngIf="filteredActions.length > 0; else emptyPlan">
            <div
              *ngFor="let item of visibleActions"
              class="cf-action-card"
              [ngClass]="'priority-' + item.priority">

              <div class="action-main">
                <div class="action-meta-top">
                  <span class="cf-badge" [ngClass]="priorityBadgeClass(item.priority)">
                    <mat-icon>{{ item.priorityIcon }}</mat-icon>
                    {{ item.priorityLabel }}
                  </span>
                  <span class="cf-badge" style="background: #F4F7FB; color: var(--cf-text-secondary); border-color: var(--cf-border);">
                    {{ item.kind.replace('_', ' ') }}
                  </span>
                  <span *ngIf="item.caseNumber" class="case-ref-chip">
                    <a *ngIf="item.caseId" [routerLink]="['/advocate/cases', item.caseId]">{{ item.caseNumber }}</a>
                    <span *ngIf="!item.caseId">{{ item.caseNumber }}</span>
                  </span>
                  <span *ngIf="item.clientName" class="client-chip">
                    <mat-icon>person_outline</mat-icon> {{ item.clientName }}
                  </span>
                </div>

                <div class="action-title">{{ item.title }}</div>
                <div class="action-reason">{{ item.reason }}</div>

                <div class="action-meta-bottom">
                  <span class="due-pill" [class.due-overdue]="item.daysFromNow !== null && item.daysFromNow < 0">
                    <mat-icon>schedule</mat-icon>
                    {{ item.relativeDue }}
                    <span *ngIf="item.dueDate" style="opacity: 0.78;">({{ item.dueDate | date:'dd MMM' }})</span>
                  </span>
                  <span class="status-text">Status: <strong>{{ item.statusLabel }}</strong></span>
                </div>
              </div>

              <div class="action-controls">
                <!-- Inline Working Backend Action -->
                <button
                  *ngIf="item.canInlineComplete || item.canInlineVerify"
                  mat-flat-button
                  class="cf-btn-primary inline-action-btn"
                  [disabled]="busyActionId === item.id"
                  (click)="executeInlineAction(item)">
                  <mat-icon>{{ busyActionId === item.id ? 'hourglass_top' : item.primaryIcon }}</mat-icon>
                  {{ busyActionId === item.id ? 'Updating...' : item.primaryButtonLabel }}
                </button>

                <!-- Primary Route Button -->
                <a
                  *ngIf="!item.canInlineComplete && !item.canInlineVerify"
                  mat-flat-button
                  class="cf-btn-primary inline-action-btn"
                  [routerLink]="item.route">
                  <mat-icon>{{ item.primaryIcon }}</mat-icon>
                  {{ item.primaryButtonLabel }}
                </a>

                <!-- Secondary View Case / Module Link -->
                <a
                  *ngIf="(item.canInlineComplete || item.canInlineVerify) && item.caseId"
                  mat-stroked-button
                  class="cf-btn-outline inline-action-btn"
                  [routerLink]="['/advocate/cases', item.caseId]"
                  matTooltip="Open related case">
                  View Case
                </a>
              </div>
            </div>

            <div *ngIf="filteredActions.length > displayLimit" style="text-align: center; padding-top: 8px;">
              <button mat-stroked-button class="cf-btn-outline" (click)="displayLimit = displayLimit + 8">
                Show More Actions ({{ filteredActions.length - displayLimit }} remaining)
              </button>
            </div>
          </div>

          <ng-template #emptyPlan>
            <div class="cf-empty-state">
              <mat-icon>check_circle_outline</mat-icon>
              <div style="font-size: 15px; font-weight: 700; color: var(--cf-navy); margin-bottom: 4px;">
                {{ selectedTab === 'COMPLETED' ? 'No completed tasks yet' : 'No matching actions right now' }}
              </div>
              <div style="font-size: 13px;">
                {{ selectedTab === 'COMPLETED'
                  ? 'Completed tasks will automatically appear here as you finish them.'
                  : 'Try switching priority filters, clearing the search box, or celebrate being caught up.' }}
              </div>
            </div>
          </ng-template>
        </section>

        <!-- ======================================================= -->
        <!-- 1. OVERVIEW STATISTICS                                  -->
        <!-- ======================================================= -->
        <div class="cf-section-header">
          <h3 class="cf-section-title"><mat-icon>analytics</mat-icon> Overview Statistics</h3>
        </div>
        <div class="cf-grid-4">
          <a class="cf-stat-card" routerLink="/advocate/cases">
            <div>
              <div class="cf-stat-value">{{ dashboard.activeCases }}</div>
              <div class="cf-stat-label">Total Active Cases ({{ dashboard.totalCases }} total)</div>
            </div>
            <div class="cf-stat-icon badge-blue"><mat-icon>gavel</mat-icon></div>
          </a>

          <a class="cf-stat-card" routerLink="/advocate/clients">
            <div>
              <div class="cf-stat-value">{{ dashboard.totalClients }}</div>
              <div class="cf-stat-label">Total Clients</div>
            </div>
            <div class="cf-stat-icon badge-lavender"><mat-icon>groups</mat-icon></div>
          </a>

          <a class="cf-stat-card" routerLink="/advocate/hearings">
            <div>
              <div class="cf-stat-value">{{ dashboard.upcomingHearingsCount }}</div>
              <div class="cf-stat-label">Upcoming Hearings</div>
            </div>
            <div class="cf-stat-icon badge-mint"><mat-icon>event_available</mat-icon></div>
          </a>

          <a class="cf-stat-card" routerLink="/advocate/tasks">
            <div>
              <div class="cf-stat-value">{{ pendingTasksCount }}</div>
              <div class="cf-stat-label">Pending Tasks</div>
            </div>
            <div class="cf-stat-icon badge-peach"><mat-icon>task_alt</mat-icon></div>
          </a>
        </div>

        <!-- ======================================================= -->
        <!-- 2. ATTENTION REQUIRED                                   -->
        <!-- ======================================================= -->
        <div class="cf-section-header">
          <h3 class="cf-section-title"><mat-icon>notification_important</mat-icon> Attention Required</h3>
        </div>
        <div class="cf-grid-5">
          <a class="cf-attention-item" routerLink="/advocate/tasks">
            <div>
              <div style="font-size: 20px; font-weight: 800; color: var(--cf-critical);">{{ dashboard.overdueTasksCount }}</div>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary); font-weight: 500;">Overdue Tasks</div>
            </div>
            <span class="cf-badge badge-blush"><mat-icon>warning</mat-icon></span>
          </a>

          <a class="cf-attention-item" routerLink="/advocate/documents">
            <div>
              <div style="font-size: 20px; font-weight: 800; color: var(--cf-high);">{{ dashboard.missingDocumentsCount }}</div>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary); font-weight: 500;">Missing Documents</div>
            </div>
            <span class="cf-badge badge-peach"><mat-icon>rule_folder</mat-icon></span>
          </a>

          <a class="cf-attention-item" routerLink="/advocate/documents">
            <div>
              <div style="font-size: 20px; font-weight: 800; color: var(--cf-pastel-lavender-text);">{{ dashboard.awaitingVerificationDocumentsCount }}</div>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary); font-weight: 500;">Awaiting Verification</div>
            </div>
            <span class="cf-badge badge-lavender"><mat-icon>fact_check</mat-icon></span>
          </a>

          <a class="cf-attention-item" routerLink="/advocate/client-requests">
            <div>
              <div style="font-size: 20px; font-weight: 800; color: var(--cf-pastel-blue-text);">{{ dashboard.requiredClientFollowUpsCount }}</div>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary); font-weight: 500;">Pending Client Requests</div>
            </div>
            <span class="cf-badge badge-blue"><mat-icon>question_answer</mat-icon></span>
          </a>

          <a class="cf-attention-item" routerLink="/advocate/pending-actions">
            <div>
              <div style="font-size: 20px; font-weight: 800; color: var(--cf-navy);">{{ dashboard.pendingActionsCount }}</div>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary); font-weight: 500;">Outstanding Follow-Ups</div>
            </div>
            <span class="cf-badge badge-mint"><mat-icon>pending_actions</mat-icon></span>
          </a>
        </div>

        <!-- ======================================================= -->
        <!-- 3. UPCOMING SCHEDULE                                    -->
        <!-- ======================================================= -->
        <div class="cf-section-header">
          <h3 class="cf-section-title"><mat-icon>calendar_month</mat-icon> Upcoming Schedule</h3>
          <a routerLink="/advocate/hearings" class="cf-section-link">Full Calendar <mat-icon style="font-size:16px;width:16px;height:16px;">arrow_forward</mat-icon></a>
        </div>
        <div class="cf-grid-2">
          <div class="cf-card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
              <h4 style="margin: 0; font-size: 14.5px; font-weight: 700;">Upcoming Hearings</h4>
              <a routerLink="/advocate/hearings" class="cf-section-link">View All</a>
            </div>
            <div class="cf-table-wrap" *ngIf="dashboard.upcomingHearings.length > 0; else noHearings">
              <table class="cf-table">
                <thead>
                  <tr>
                    <th>Case</th>
                    <th>Date & Time</th>
                    <th>Court & Purpose</th>
                  </tr>
                </thead>
                <tbody>
                  <tr *ngFor="let h of dashboard.upcomingHearings">
                    <td>
                      <a [routerLink]="['/advocate/cases', h.caseId]" style="font-weight: 700; color: var(--cf-navy); text-decoration: none;">{{ h.caseNumber }}</a>
                      <div style="font-size: 12px; color: var(--cf-text-secondary);">{{ h.clientName }}</div>
                    </td>
                    <td><span class="cf-badge badge-blue">{{ h.hearingDate | date:'dd MMM, hh:mm a' }}</span></td>
                    <td>
                      <div style="font-weight: 500;">{{ h.purpose }}</div>
                      <div style="font-size: 12px; color: var(--cf-text-secondary);">{{ h.courtName }}</div>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
            <ng-template #noHearings>
              <div class="cf-empty-state">No upcoming hearings scheduled.</div>
            </ng-template>
          </div>

          <div class="cf-card">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
              <h4 style="margin: 0; font-size: 14.5px; font-weight: 700;">Important Case Deadlines</h4>
              <a routerLink="/advocate/cases" class="cf-section-link">All Cases</a>
            </div>
            <div class="cf-table-wrap" *ngIf="dashboard.upcomingDeadlines.length > 0; else noDeadlines">
              <table class="cf-table">
                <thead>
                  <tr>
                    <th>Case</th>
                    <th>Milestone</th>
                    <th>Target Date</th>
                  </tr>
                </thead>
                <tbody>
                  <tr *ngFor="let c of dashboard.upcomingDeadlines">
                    <td>
                      <a [routerLink]="['/advocate/cases', c.id]" style="font-weight: 700; color: var(--cf-navy); text-decoration: none;">{{ c.caseNumber }}</a>
                      <div style="font-size: 12px; color: var(--cf-text-secondary);">{{ c.title }}</div>
                    </td>
                    <td>{{ c.deadlineDescription || 'Case Filing Deadline' }}</td>
                    <td><span class="cf-badge badge-peach">{{ c.nextDeadline | date:'dd MMM yyyy' }}</span></td>
                  </tr>
                </tbody>
              </table>
            </div>
            <ng-template #noDeadlines>
              <div class="cf-empty-state">No approaching deadlines within the next 30 days.</div>
            </ng-template>
          </div>
        </div>

        <!-- ======================================================= -->
        <!-- 4. RECENT ACTIVITY                                      -->
        <!-- ======================================================= -->
        <div class="cf-section-header">
          <h3 class="cf-section-title"><mat-icon>history</mat-icon> Recent Activity</h3>
        </div>
        <div class="cf-card">
          <div *ngIf="dashboard.recentCaseUpdates.length > 0; else noActivity">
            <div *ngFor="let u of dashboard.recentCaseUpdates.slice(0, 6); let last = last"
                 class="timeline-row" [style.border-bottom]="last ? 'none' : '1px solid var(--cf-border)'">
              <div class="timeline-dot"></div>
              <div style="flex: 1; min-width: 0;">
                <div style="display: flex; justify-content: space-between; align-items: center; gap: 10px; flex-wrap: wrap;">
                  <span style="font-weight: 600; color: var(--cf-navy); font-size: 13.5px;">{{ u.title }}</span>
                  <span class="cf-badge badge-blue">{{ u.caseNumber }}</span>
                </div>
                <p style="margin: 3px 0 4px; font-size: 13px; color: var(--cf-text-secondary);">{{ u.details }}</p>
                <div style="font-size: 11.5px; color: var(--cf-text-muted);">
                  {{ u.createdAt | date:'dd MMM yyyy, hh:mm a' }} · {{ u.authorName }}
                </div>
              </div>
            </div>
          </div>
          <ng-template #noActivity>
            <div class="cf-empty-state">No recent case updates recorded yet.</div>
          </ng-template>
        </div>

        <!-- ======================================================= -->
        <!-- 5. QUICK ACCESS                                         -->
        <!-- ======================================================= -->
        <div class="cf-section-header">
          <h3 class="cf-section-title"><mat-icon>apps</mat-icon> Quick Access</h3>
        </div>
        <div class="cf-grid-3" style="grid-template-columns: repeat(auto-fit, minmax(195px, 1fr));">
          <a class="cf-quick-btn" routerLink="/advocate/cases">
            <mat-icon>create_new_folder</mat-icon> Create Case
          </a>
          <a class="cf-quick-btn" routerLink="/advocate/clients">
            <mat-icon>person_add</mat-icon> Add Client
          </a>
          <a class="cf-quick-btn" routerLink="/advocate/tasks">
            <mat-icon>add_task</mat-icon> Create Task
          </a>
          <a class="cf-quick-btn" routerLink="/advocate/hearings">
            <mat-icon>event</mat-icon> Schedule Hearing
          </a>
          <a class="cf-quick-btn" routerLink="/advocate/documents">
            <mat-icon>upload_file</mat-icon> Upload Document
          </a>
          <a class="cf-quick-btn" routerLink="/advocate/pending-actions">
            <mat-icon>assignment_late</mat-icon> Create Pending Action
          </a>
        </div>
      </ng-container>
    </div>
  `,
  styles: [`
    .action-plan-shell {
      background: #FFFFFF;
      border: 1px solid var(--cf-border-strong);
      border-radius: var(--cf-radius-lg);
      box-shadow: var(--cf-shadow-md);
      padding: 22px 24px;
      margin-bottom: 10px;
    }
    .action-plan-header {
      display: flex;
      justify-content: space-between;
      align-items: flex-start;
      margin-bottom: 16px;
    }
    .plan-icon-badge {
      width: 32px;
      height: 32px;
      border-radius: 9px;
      background: var(--cf-navy);
      color: #FFFFFF;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }
    .plan-icon-badge mat-icon {
      font-size: 19px;
      width: 19px;
      height: 19px;
    }
    .filter-bar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 14px;
      flex-wrap: wrap;
      padding: 12px 0 16px;
      border-top: 1px solid var(--cf-border);
      border-bottom: 1px solid var(--cf-border);
      margin-bottom: 16px;
    }
    .action-list {
      display: flex;
      flex-direction: column;
      gap: 11px;
    }
    .action-main {
      flex: 1;
      min-width: 0;
    }
    .action-meta-top {
      display: flex;
      align-items: center;
      flex-wrap: wrap;
      gap: 8px;
      margin-bottom: 6px;
    }
    .case-ref-chip {
      font-size: 12px;
      font-weight: 700;
      color: var(--cf-navy);
      background: #EEF3F9;
      padding: 2px 9px;
      border-radius: 6px;
    }
    .case-ref-chip a {
      text-decoration: none;
    }
    .case-ref-chip a:hover {
      text-decoration: underline;
    }
    .client-chip {
      display: inline-flex;
      align-items: center;
      gap: 4px;
      font-size: 12px;
      color: var(--cf-text-secondary);
      font-weight: 500;
    }
    .client-chip mat-icon {
      font-size: 14px;
      width: 14px;
      height: 14px;
    }
    .action-title {
      font-size: 15px;
      font-weight: 700;
      color: var(--cf-navy);
      line-height: 1.3;
    }
    .action-reason {
      font-size: 13px;
      color: var(--cf-text-secondary);
      margin-top: 3px;
    }
    .action-meta-bottom {
      display: flex;
      align-items: center;
      gap: 16px;
      flex-wrap: wrap;
      margin-top: 8px;
      font-size: 12px;
    }
    .due-pill {
      display: inline-flex;
      align-items: center;
      gap: 4px;
      color: var(--cf-text-secondary);
      font-weight: 600;
    }
    .due-pill mat-icon {
      font-size: 14px;
      width: 14px;
      height: 14px;
    }
    .due-pill.due-overdue {
      color: var(--cf-critical);
    }
    .status-text {
      color: var(--cf-text-muted);
    }
    .action-controls {
      display: flex;
      align-items: center;
      gap: 8px;
      flex-shrink: 0;
      flex-wrap: wrap;
    }
    .inline-action-btn {
      font-size: 12.5px !important;
      height: 36px !important;
      padding: 0 14px !important;
      white-space: nowrap;
    }
    .timeline-row {
      display: flex;
      align-items: flex-start;
      gap: 14px;
      padding: 12px 4px;
    }
    .timeline-dot {
      width: 9px;
      height: 9px;
      border-radius: 50%;
      background: var(--cf-muted-blue);
      margin-top: 6px;
      flex-shrink: 0;
      box-shadow: 0 0 0 4px var(--cf-pastel-blue);
    }
  `]
})
export class AdvocateDashboardComponent implements OnInit {
  dashboard: AdvocateDashboardModel | null = null;
  allTasks: TaskModel[] = [];
  actionItems: ActionItem[] = [];

  loading = false;
  busyActionId: string | null = null;

  selectedTab: 'OPEN' | ActionPriority = 'OPEN';
  dueFilter: 'ALL' | 'OVERDUE_OR_TODAY' | 'NEXT_3' | 'NEXT_7' = 'ALL';
  searchTerm = '';
  displayLimit = 8;

  todayLabel = new Date().toLocaleDateString('en-IN', {
    weekday: 'long',
    day: 'numeric',
    month: 'long',
    year: 'numeric'
  });

  constructor(
    private advocateApi: AdvocateApiService,
    private authService: AuthService,
    private snackBar: MatSnackBar
  ) {}

  get greeting(): string {
    const h = new Date().getHours();
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  get advocateShortName(): string {
    return this.authService.currentUser?.fullName || 'Counselor';
  }

  get openActionCount(): number {
    return this.actionItems.filter(a => a.priority !== 'COMPLETED').length;
  }

  get criticalCount(): number {
    return this.actionItems.filter(a => a.priority === 'CRITICAL').length;
  }

  get highCount(): number {
    return this.actionItems.filter(a => a.priority === 'HIGH').length;
  }

  get upcomingCount(): number {
    return this.actionItems.filter(a => a.priority === 'UPCOMING').length;
  }

  get completedCount(): number {
    return this.actionItems.filter(a => a.priority === 'COMPLETED').length;
  }

  get pendingTasksCount(): number {
    if (this.allTasks.length > 0) {
      return this.allTasks.filter(t => t.status !== 'COMPLETED').length;
    }
    return this.dashboard?.urgentTasksCount || 0;
  }

  get filteredActions(): ActionItem[] {
    const q = this.searchTerm.trim().toLowerCase();
    return this.actionItems.filter(item => {
      if (this.selectedTab === 'OPEN') {
        if (item.priority === 'COMPLETED') return false;
      } else if (item.priority !== this.selectedTab) {
        return false;
      }

      if (this.dueFilter === 'OVERDUE_OR_TODAY' && (item.daysFromNow === null || item.daysFromNow > 0)) {
        return false;
      }
      if (this.dueFilter === 'NEXT_3' && (item.daysFromNow === null || item.daysFromNow > 3)) {
        return false;
      }
      if (this.dueFilter === 'NEXT_7' && (item.daysFromNow === null || item.daysFromNow > 7)) {
        return false;
      }

      if (q) {
        const hay = `${item.title} ${item.reason} ${item.caseNumber || ''} ${item.clientName || ''} ${item.kind}`.toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    });
  }

  get visibleActions(): ActionItem[] {
    return this.filteredActions.slice(0, this.displayLimit);
  }

  ngOnInit(): void {
    this.loadDashboard();
  }

  loadDashboard(): void {
    this.loading = true;
    forkJoin({
      dashboard: this.advocateApi.getDashboard(),
      tasks: this.advocateApi.getTasks().pipe(catchError(() => of([] as TaskModel[])))
    }).subscribe({
      next: ({ dashboard, tasks }) => {
        this.dashboard = dashboard;
        this.allTasks = tasks;
        this.actionItems = this.buildActionPlan(dashboard, tasks);
        this.loading = false;
      },
      error: () => {
        this.loading = false;
        this.snackBar.open('Could not load dashboard data. Please check backend status.', 'Close', { duration: 4000 });
      }
    });
  }

  private daysUntil(dateStr?: string): number | null {
    if (!dateStr) return null;
    const today = new Date();
    today.setHours(0, 0, 0, 0);
    const target = new Date(dateStr);
    target.setHours(0, 0, 0, 0);
    return Math.round((target.getTime() - today.getTime()) / 86400000);
  }

  private relativeText(days: number | null): string {
    if (days === null) return 'No due date';
    if (days < -1) return `Overdue by ${Math.abs(days)} days`;
    if (days === -1) return 'Overdue since yesterday';
    if (days === 0) return 'Due today';
    if (days === 1) return 'Due tomorrow';
    return `In ${days} days`;
  }

  private priorityMeta(p: ActionPriority): { label: string; icon: string } {
    switch (p) {
      case 'CRITICAL': return { label: 'Critical / Overdue', icon: 'error' };
      case 'HIGH': return { label: 'High Priority', icon: 'priority_high' };
      case 'UPCOMING': return { label: 'Upcoming', icon: 'schedule' };
      case 'COMPLETED': return { label: 'Completed', icon: 'check_circle' };
    }
  }

  priorityBadgeClass(p: ActionPriority): string {
    switch (p) {
      case 'CRITICAL': return 'badge-blush';
      case 'HIGH': return 'badge-peach';
      case 'UPCOMING': return 'badge-blue';
      case 'COMPLETED': return 'badge-mint';
    }
  }

  private buildActionPlan(d: AdvocateDashboardModel, allTasks: TaskModel[]): ActionItem[] {
    const items: ActionItem[] = [];
    const seenTaskIds = new Set<number>();

    // 1. Tasks (prefer full task list so UPCOMING and COMPLETED also populate)
    const taskSource = allTasks.length > 0 ? allTasks : d.urgentAndOverdueTasks;
    for (const t of taskSource) {
      if (t.id) seenTaskIds.add(t.id);
      const days = this.daysUntil(t.dueDate);
      let priority: ActionPriority = 'UPCOMING';
      if (t.status === 'COMPLETED') {
        priority = 'COMPLETED';
      } else if (t.overdue || (days !== null && days < 0)) {
        priority = 'CRITICAL';
      } else if (t.priority === 'URGENT' || t.priority === 'HIGH' || (days !== null && days <= 2)) {
        priority = 'HIGH';
      }
      const meta = this.priorityMeta(priority);
      items.push({
        id: `task-${t.id}`,
        kind: 'TASK',
        priority,
        priorityLabel: meta.label,
        priorityIcon: meta.icon,
        title: t.title,
        reason: t.description || (priority === 'CRITICAL' ? 'Overdue task requiring immediate completion.' : 'Assigned legal task linked to active case.'),
        caseId: t.caseId,
        caseNumber: t.caseNumber,
        caseTitle: t.caseTitle,
        dueDate: t.dueDate,
        relativeDue: t.status === 'COMPLETED' ? 'Completed' : this.relativeText(days),
        daysFromNow: days,
        statusLabel: t.status,
        primaryButtonLabel: t.status === 'COMPLETED' ? 'View Tasks' : 'Complete Task',
        primaryIcon: t.status === 'COMPLETED' ? 'visibility' : 'check_circle',
        route: '/advocate/tasks',
        canInlineComplete: t.status !== 'COMPLETED' && !!t.id,
        rawTask: t
      });
    }

    // 2. Documents needing attention
    for (const doc of d.documentsNeedingAttention) {
      const days = this.daysUntil(doc.dueDate);
      let priority: ActionPriority = 'UPCOMING';
      if (doc.status === 'REJECTED' || (days !== null && days < 0)) {
        priority = 'CRITICAL';
      } else if (doc.status === 'AWAITING_VERIFICATION' || (days !== null && days <= 3)) {
        priority = 'HIGH';
      }
      const meta = this.priorityMeta(priority);
      const isVerify = doc.status === 'AWAITING_VERIFICATION' && !!doc.id;
      items.push({
        id: `doc-${doc.id}`,
        kind: 'DOCUMENT',
        priority,
        priorityLabel: meta.label,
        priorityIcon: meta.icon,
        title: isVerify ? `Verify submitted document: ${doc.title}` : `Required document missing: ${doc.title}`,
        reason: isVerify
          ? 'Client has uploaded this file to MinIO. Verify or reject it to clear the case queue.'
          : `Category: ${doc.category}. Collect or upload this file to avoid hearing delays.`,
        caseId: doc.caseId,
        caseNumber: doc.caseNumber,
        caseTitle: doc.caseTitle,
        clientName: doc.clientName,
        dueDate: doc.dueDate,
        relativeDue: this.relativeText(days),
        daysFromNow: days,
        statusLabel: doc.status || 'REQUIRED',
        primaryButtonLabel: isVerify ? 'Verify Document' : 'Upload Document',
        primaryIcon: isVerify ? 'verified' : 'upload_file',
        route: '/advocate/documents',
        canInlineVerify: isVerify,
        rawDocument: doc
      });
    }

    // 3. Pending external actions
    for (const pa of d.pendingActions) {
      const days = this.daysUntil(pa.dueDate);
      let priority: ActionPriority = 'UPCOMING';
      if (pa.overdue || (days !== null && days < 0)) {
        priority = 'CRITICAL';
      } else if (days !== null && days <= 3) {
        priority = 'HIGH';
      }
      const meta = this.priorityMeta(priority);
      items.push({
        id: `pa-${pa.id}`,
        kind: 'PENDING_ACTION',
        priority,
        priorityLabel: meta.label,
        priorityIcon: meta.icon,
        title: pa.title,
        reason: `Waiting on ${pa.responsibleParty} (${pa.partyType.replace('_', ' ')}): ${pa.instructions}`,
        caseId: pa.caseId,
        caseNumber: pa.caseNumber,
        caseTitle: pa.caseTitle,
        clientName: pa.clientName,
        dueDate: pa.dueDate,
        relativeDue: this.relativeText(days),
        daysFromNow: days,
        statusLabel: pa.status,
        primaryButtonLabel: 'Mark Done',
        primaryIcon: 'done_all',
        route: '/advocate/pending-actions',
        canInlineComplete: pa.status !== 'COMPLETED' && !!pa.id,
        rawPendingAction: pa
      });
    }

    // 4. Client follow-ups / requests
    for (const req of d.clientFollowUps) {
      const days = this.daysUntil(req.dueDate);
      let priority: ActionPriority = 'UPCOMING';
      if (req.overdue || (days !== null && days < 0)) {
        priority = 'CRITICAL';
      } else if (req.status === 'SUBMITTED_BY_CLIENT' || (days !== null && days <= 3)) {
        priority = 'HIGH';
      }
      const meta = this.priorityMeta(priority);
      const readyToReview = req.status === 'SUBMITTED_BY_CLIENT';
      items.push({
        id: `req-${req.id}`,
        kind: 'CLIENT_REQUEST',
        priority,
        priorityLabel: meta.label,
        priorityIcon: meta.icon,
        title: readyToReview ? `Review client response: ${req.title}` : `Follow up with client: ${req.title}`,
        reason: readyToReview
          ? `${req.clientName || 'Client'} submitted a response ready for your review.`
          : req.instructions || 'Awaiting response from client before next milestone.',
        caseId: req.caseId,
        caseNumber: req.caseNumber,
        caseTitle: req.caseTitle,
        clientName: req.clientName,
        dueDate: req.dueDate,
        relativeDue: this.relativeText(days),
        daysFromNow: days,
        statusLabel: req.status || 'PENDING_CLIENT',
        primaryButtonLabel: readyToReview ? 'Review Response' : 'Follow Up',
        primaryIcon: readyToReview ? 'rate_review' : 'forum',
        route: '/advocate/client-requests'
      });
    }

    // 5. Upcoming Hearings
    for (const h of d.upcomingHearings) {
      const days = this.daysUntil(h.hearingDate);
      const priority: ActionPriority = (days !== null && days <= 2) ? 'HIGH' : 'UPCOMING';
      const meta = this.priorityMeta(priority);
      items.push({
        id: `hearing-${h.id}`,
        kind: 'HEARING',
        priority,
        priorityLabel: meta.label,
        priorityIcon: meta.icon,
        title: `Prepare for hearing: ${h.purpose}`,
        reason: `${h.courtName}${h.courtRoom ? ' (' + h.courtRoom + ')' : ''} — ensure briefs and exhibits are ready.`,
        caseId: h.caseId,
        caseNumber: h.caseNumber,
        caseTitle: h.caseTitle,
        clientName: h.clientName,
        dueDate: h.hearingDate,
        relativeDue: this.relativeText(days),
        daysFromNow: days,
        statusLabel: h.status,
        primaryButtonLabel: 'View Hearing',
        primaryIcon: 'event_note',
        route: '/advocate/hearings'
      });
    }

    // 6. Approaching Case Deadlines
    for (const c of d.upcomingDeadlines) {
      const days = this.daysUntil(c.nextDeadline);
      let priority: ActionPriority = 'UPCOMING';
      if (days !== null && days < 0) {
        priority = 'CRITICAL';
      } else if (days !== null && days <= 3) {
        priority = 'HIGH';
      }
      const meta = this.priorityMeta(priority);
      items.push({
        id: `deadline-${c.id}`,
        kind: 'DEADLINE',
        priority,
        priorityLabel: meta.label,
        priorityIcon: meta.icon,
        title: `Case deadline: ${c.deadlineDescription || c.title}`,
        reason: `Statutory or filing milestone on ${c.caseNumber} (${c.courtName}).`,
        caseId: c.id,
        caseNumber: c.caseNumber,
        caseTitle: c.title,
        clientName: c.clientName,
        dueDate: c.nextDeadline,
        relativeDue: this.relativeText(days),
        daysFromNow: days,
        statusLabel: c.status,
        primaryButtonLabel: 'View Case',
        primaryIcon: 'folder_open',
        route: ['/advocate/cases', c.id]
      });
    }

    // Sort: CRITICAL -> HIGH -> UPCOMING -> COMPLETED, then soonest due date first
    const rank: Record<ActionPriority, number> = { CRITICAL: 0, HIGH: 1, UPCOMING: 2, COMPLETED: 3 };
    return items.sort((a, b) => {
      if (rank[a.priority] !== rank[b.priority]) {
        return rank[a.priority] - rank[b.priority];
      }
      const da = a.daysFromNow ?? 9999;
      const db = b.daysFromNow ?? 9999;
      return da - db;
    });
  }

  executeInlineAction(item: ActionItem): void {
    this.busyActionId = item.id;

    if (item.canInlineVerify && item.rawDocument?.id) {
      this.advocateApi
        .verifyOrRejectDocument(item.rawDocument.id, 'VERIFIED', 'Verified directly from Action Dashboard')
        .subscribe({
          next: () => {
            this.busyActionId = null;
            this.snackBar.open(`Verified "${item.rawDocument?.title}"`, 'OK', { duration: 3000 });
            this.loadDashboard();
          },
          error: () => {
            this.busyActionId = null;
            this.snackBar.open('Could not verify document.', 'Close', { duration: 3500 });
          }
        });
      return;
    }

    if (item.canInlineComplete && item.rawTask?.id) {
      const updated: TaskModel = { ...item.rawTask, status: 'COMPLETED' };
      this.advocateApi.updateTask(item.rawTask.id, updated).subscribe({
        next: () => {
          this.busyActionId = null;
          this.snackBar.open(`Task completed: "${item.rawTask?.title}"`, 'OK', { duration: 3000 });
          this.loadDashboard();
        },
        error: () => {
          this.busyActionId = null;
          this.snackBar.open('Could not update task status.', 'Close', { duration: 3500 });
        }
      });
      return;
    }

    if (item.canInlineComplete && item.rawPendingAction?.id) {
      const updated: PendingActionModel = {
        ...item.rawPendingAction,
        status: 'COMPLETED',
        resolutionNotes: 'Completed from Action Dashboard'
      };
      this.advocateApi.updatePendingAction(item.rawPendingAction.id, updated).subscribe({
        next: () => {
          this.busyActionId = null;
          this.snackBar.open(`Marked complete: "${item.rawPendingAction?.title}"`, 'OK', { duration: 3000 });
          this.loadDashboard();
        },
        error: () => {
          this.busyActionId = null;
          this.snackBar.open('Could not update pending action.', 'Close', { duration: 3500 });
        }
      });
      return;
    }

    this.busyActionId = null;
  }
}
CASEFLOW_EOF
echo "  ✓ Updated frontend/src/app/features/advocate/dashboard/advocate-dashboard.component.ts"

mkdir -p "$(dirname "frontend/src/app/features/client/layout/client-layout.component.ts")"
cat > "frontend/src/app/features/client/layout/client-layout.component.ts" <<'CASEFLOW_EOF'
import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { NavigationEnd, Router, RouterModule } from '@angular/router';
import { filter } from 'rxjs/operators';
import { MatIconModule } from '@angular/material/icon';
import { MatButtonModule } from '@angular/material/button';
import { MatBadgeModule } from '@angular/material/badge';
import { MatTooltipModule } from '@angular/material/tooltip';
import { AuthService } from '../../../core/services/auth.service';
import { DocumentNotificationService } from '../../../core/services/document-notification.service';

@Component({
  selector: 'app-client-layout',
  standalone: true,
  imports: [
    CommonModule,
    RouterModule,
    MatIconModule,
    MatButtonModule,
    MatBadgeModule,
    MatTooltipModule
  ],
  template: `
    <div class="shell-wrapper">
      <!-- Client Sidebar -->
      <aside class="sidebar" [class.collapsed]="isCollapsed">
        <div class="brand-header">
          <div class="brand-identity" *ngIf="!isCollapsed">
            <div class="brand-mark">
              <mat-icon>verified_user</mat-icon>
            </div>
            <div>
              <div class="brand-title">CASEFLOW</div>
              <div class="brand-sub">Client Portal</div>
            </div>
          </div>
          <div class="brand-mark" *ngIf="isCollapsed" matTooltip="CASEFLOW Client Portal" matTooltipPosition="right">
            <mat-icon>verified_user</mat-icon>
          </div>
          <button
            class="collapse-btn"
            (click)="isCollapsed = !isCollapsed"
            [matTooltip]="isCollapsed ? 'Expand sidebar' : 'Collapse sidebar'"
            matTooltipPosition="right">
            <mat-icon>{{ isCollapsed ? 'chevron_right' : 'chevron_left' }}</mat-icon>
          </button>
        </div>

        <nav class="nav-scroll">
          <div class="nav-group-label" *ngIf="!isCollapsed">Overview</div>
          <a routerLink="/client/dashboard" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Dashboard' : ''" matTooltipPosition="right">
            <mat-icon>dashboard</mat-icon>
            <span *ngIf="!isCollapsed">Client Dashboard</span>
          </a>

          <div class="nav-group-label" *ngIf="!isCollapsed">My Legal Matters</div>
          <a routerLink="/client/my-cases" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'My Cases' : ''" matTooltipPosition="right">
            <mat-icon>folder_special</mat-icon>
            <span *ngIf="!isCollapsed">My Cases & Progress</span>
          </a>
          <a routerLink="/client/hearings" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Court Hearings' : ''" matTooltipPosition="right">
            <mat-icon>event</mat-icon>
            <span *ngIf="!isCollapsed">Court Hearings</span>
          </a>
          <a routerLink="/client/documents" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Required Documents' : ''" matTooltipPosition="right">
            <mat-icon>cloud_upload</mat-icon>
            <span *ngIf="!isCollapsed">Required Documents</span>
          </a>
          <a routerLink="/client/requests" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Advocate Requests' : ''" matTooltipPosition="right">
            <mat-icon>mark_chat_unread</mat-icon>
            <span *ngIf="!isCollapsed">Advocate Requests</span>
          </a>

          <div class="nav-group-label" *ngIf="!isCollapsed">Account</div>
          <a routerLink="/client/notifications" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'Notifications' : ''" matTooltipPosition="right">
            <mat-icon [matBadge]="isCollapsed && unreadCount > 0 ? unreadCount : null" matBadgeColor="warn" matBadgeSize="small">notifications</mat-icon>
            <span *ngIf="!isCollapsed">Notifications</span>
            <span *ngIf="!isCollapsed && unreadCount > 0" class="unread-pill">{{ unreadCount }}</span>
          </a>
          <a routerLink="/client/profile" routerLinkActive="active-nav" class="nav-link"
             [matTooltip]="isCollapsed ? 'My Profile' : ''" matTooltipPosition="right">
            <mat-icon>person</mat-icon>
            <span *ngIf="!isCollapsed">My Profile</span>
          </a>
        </nav>

        <div class="sidebar-footer">
          <div class="user-card" *ngIf="!isCollapsed">
            <div class="user-avatar">{{ userInitials }}</div>
            <div style="min-width: 0;">
              <div class="user-name">{{ authService.currentUser?.fullName }}</div>
              <div class="user-email">{{ authService.currentUser?.email }}</div>
            </div>
          </div>
          <button
            mat-stroked-button
            class="logout-btn"
            (click)="authService.logout()"
            [matTooltip]="isCollapsed ? 'Sign Out' : ''"
            matTooltipPosition="right">
            <mat-icon>logout</mat-icon>
            <span *ngIf="!isCollapsed">Sign Out</span>
          </button>
        </div>
      </aside>

      <!-- Main Area -->
      <div class="main-area">
        <header class="topbar">
          <div>
            <div class="topbar-title">{{ activeTitle }}</div>
            <div class="topbar-tagline cf-hide-mobile">CASEFLOW Client Self-Service & Case Tracking Portal</div>
          </div>
          <div style="display: flex; align-items: center; gap: 14px;">
            <a routerLink="/client/notifications" class="notif-icon-btn" matTooltip="Notifications">
              <mat-icon [matBadge]="unreadCount > 0 ? unreadCount : null" matBadgeColor="warn" matBadgeSize="small">notifications_none</mat-icon>
            </a>
            <span class="cf-badge badge-mint cf-hide-mobile">
              <mat-icon>verified_user</mat-icon>
              CLIENT PORTAL
            </span>
          </div>
        </header>

        <main class="content-scroll">
          <router-outlet></router-outlet>
        </main>
      </div>
    </div>
  `,
  styles: [`
    .shell-wrapper { display: flex; min-height: 100vh; background-color: var(--cf-bg-main); }
    .sidebar {
      width: 256px;
      background: linear-gradient(180deg, #1E3A5F 0%, #152A46 100%);
      color: #FFFFFF;
      display: flex;
      flex-direction: column;
      flex-shrink: 0;
      transition: width 0.2s ease;
      position: sticky;
      top: 0;
      height: 100vh;
    }
    .sidebar.collapsed { width: 78px; }
    .brand-header {
      padding: 18px 16px;
      border-bottom: 1px solid rgba(255, 255, 255, 0.1);
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      min-height: 70px;
    }
    .brand-identity { display: flex; align-items: center; gap: 11px; }
    .brand-mark {
      width: 38px;
      height: 38px;
      border-radius: 10px;
      background: rgba(180, 240, 211, 0.18);
      border: 1px solid rgba(180, 240, 211, 0.35);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }
    .brand-mark mat-icon { color: #B4F0D3; font-size: 21px; width: 21px; height: 21px; }
    .brand-title { font-size: 16.5px; font-weight: 800; letter-spacing: 0.7px; line-height: 1.1; }
    .brand-sub { font-size: 11px; color: #C2E5FF; margin-top: 2px; }
    .collapse-btn {
      width: 28px; height: 28px; border-radius: 7px;
      border: 1px solid rgba(255, 255, 255, 0.18);
      background: rgba(255, 255, 255, 0.06);
      color: #DCE9FA; display: flex; align-items: center; justify-content: center;
      cursor: pointer; padding: 0; flex-shrink: 0;
    }
    .collapse-btn:hover { background: rgba(255, 255, 255, 0.16); }
    .collapse-btn mat-icon { font-size: 18px; width: 18px; height: 18px; }
    .nav-scroll { flex: 1; overflow-y: auto; padding: 12px 10px; display: flex; flex-direction: column; gap: 3px; }
    .nav-group-label {
      font-size: 10.5px; font-weight: 700; text-transform: uppercase;
      letter-spacing: 0.7px; color: rgba(191, 215, 255, 0.65); padding: 12px 12px 4px;
    }
    .nav-link {
      display: flex; align-items: center; gap: 12px; padding: 10px 12px;
      color: rgba(255, 255, 255, 0.82); text-decoration: none; border-radius: 9px;
      font-size: 13.5px; font-weight: 500; transition: background 0.15s ease; white-space: nowrap;
    }
    .sidebar.collapsed .nav-link { justify-content: center; padding: 11px 8px; }
    .nav-link mat-icon { font-size: 20px; width: 20px; height: 20px; flex-shrink: 0; }
    .nav-link:hover { background: rgba(255, 255, 255, 0.09); color: #FFFFFF; }
    .active-nav { background: rgba(180, 240, 211, 0.2) !important; color: #FFFFFF !important; font-weight: 600; box-shadow: inset 3px 0 0 #8EE8BE; }
    .unread-pill { margin-left: auto; background: #FF94A3; color: #1A2536; font-weight: 700; font-size: 11px; padding: 1px 7px; border-radius: 999px; }
    .sidebar-footer { padding: 14px 12px; border-top: 1px solid rgba(255, 255, 255, 0.1); }
    .user-card { display: flex; align-items: center; gap: 10px; margin-bottom: 10px; padding: 6px; }
    .user-avatar {
      width: 34px; height: 34px; border-radius: 50%; background: #2D6A5E; color: #FFFFFF;
      font-size: 12px; font-weight: 700; display: flex; align-items: center; justify-content: center; flex-shrink: 0;
    }
    .user-name { font-size: 13px; font-weight: 600; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
    .user-email { font-size: 11px; color: #B8CEEB; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
    .logout-btn { width: 100%; color: #FFFFFF !important; border-color: rgba(255, 255, 255, 0.25) !important; border-radius: 8px !important; }
    .main-area { flex: 1; display: flex; flex-direction: column; min-width: 0; }
    .topbar {
      height: 66px; background: rgba(255, 255, 255, 0.94); backdrop-filter: blur(8px);
      border-bottom: 1px solid var(--cf-border); display: flex; align-items: center;
      justify-content: space-between; padding: 0 28px; position: sticky; top: 0; z-index: 15;
    }
    .topbar-title { font-size: 15.5px; font-weight: 700; color: var(--cf-navy); line-height: 1.2; }
    .topbar-tagline { font-size: 11.5px; color: var(--cf-text-muted); }
    .notif-icon-btn {
      width: 36px; height: 36px; border-radius: 8px; display: flex; align-items: center;
      justify-content: center; color: var(--cf-navy); text-decoration: none;
      border: 1px solid var(--cf-border); background: #FFFFFF;
    }
    .content-scroll { flex: 1; min-width: 0; }
  `]
})
export class ClientLayoutComponent implements OnInit {
  unreadCount = 0;
  isCollapsed = false;
  activeTitle = 'Client Dashboard';

  private readonly routeTitles: Record<string, string> = {
    '/client/dashboard': 'Client Dashboard',
    '/client/my-cases': 'My Cases & Progress',
    '/client/hearings': 'Court Hearings',
    '/client/documents': 'Required Documents',
    '/client/requests': 'Advocate Requests',
    '/client/notifications': 'Notifications',
    '/client/profile': 'My Profile'
  };

  constructor(
    public authService: AuthService,
    private docNotifService: DocumentNotificationService,
    private router: Router
  ) {}

  get userInitials(): string {
    const name = this.authService.currentUser?.fullName || 'CL';
    const parts = name.trim().split(/\s+/);
    return (parts[0]?.[0] || 'C') + (parts[1]?.[0] || parts[0]?.[1] || 'L');
  }

  ngOnInit(): void {
    this.docNotifService.unreadCount$.subscribe(c => (this.unreadCount = c));
    this.updateTitle(this.router.url);
    this.router.events
      .pipe(filter(e => e instanceof NavigationEnd))
      .subscribe((e: any) => this.updateTitle(e.urlAfterRedirects || e.url));
  }

  private updateTitle(url: string): void {
    const match = Object.keys(this.routeTitles).find(path => url.startsWith(path));
    if (match) this.activeTitle = this.routeTitles[match];
  }
}
CASEFLOW_EOF
echo "  ✓ Updated frontend/src/app/features/client/layout/client-layout.component.ts"

mkdir -p "$(dirname "frontend/src/app/features/client/dashboard/client-dashboard.component.ts")"
cat > "frontend/src/app/features/client/dashboard/client-dashboard.component.ts" <<'CASEFLOW_EOF'
import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterModule } from '@angular/router';
import { MatIconModule } from '@angular/material/icon';
import { MatButtonModule } from '@angular/material/button';
import { ClientApiService } from '../../../core/services/client-api.service';
import { ClientDashboardModel, DocumentModel, ClientRequestModel } from '../../../core/models/caseflow.models';

@Component({
  selector: 'app-client-dashboard',
  standalone: true,
  imports: [CommonModule, RouterModule, MatIconModule, MatButtonModule],
  template: `
    <div class="cf-page-container" *ngIf="dashboard">
      <div class="cf-page-header">
        <div>
          <h1 class="cf-page-title">Welcome, {{ dashboard.clientName }}</h1>
          <p class="cf-page-subtitle">
            Representing Counsel: <strong>{{ dashboard.advocateName }}</strong>
            ({{ dashboard.advocateEmail }} · {{ dashboard.advocatePhone }})
          </p>
        </div>
        <div style="display: flex; gap: 10px; flex-wrap: wrap;">
          <a mat-flat-button class="cf-btn-primary" routerLink="/client/documents">
            <mat-icon>upload_file</mat-icon> Upload Document
          </a>
          <a mat-stroked-button class="cf-btn-outline" routerLink="/client/requests">
            <mat-icon>mark_chat_unread</mat-icon> View Requests
          </a>
        </div>
      </div>

      <!-- CENTERPIECE: MY REQUIRED ACTIONS -->
      <section class="client-action-panel">
        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px; flex-wrap: wrap; gap: 10px;">
          <div style="display: flex; align-items: center; gap: 10px;">
            <span class="client-action-icon"><mat-icon>task_alt</mat-icon></span>
            <div>
              <h2 style="margin: 0; font-size: 18px; font-weight: 800; color: var(--cf-navy);">My Required Actions</h2>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary);">
                Items your advocate needs from you right now to keep your cases moving forward.
              </div>
            </div>
          </div>
          <span class="cf-badge" [ngClass]="totalRequiredActions > 0 ? 'badge-peach' : 'badge-mint'">
            {{ totalRequiredActions }} pending
          </span>
        </div>

        <div *ngIf="totalRequiredActions > 0; else allClear" style="display: flex; flex-direction: column; gap: 10px;">
          <!-- Documents needing upload/re-upload -->
          <div *ngFor="let doc of actionRequiredDocs"
               class="cf-action-card"
               [ngClass]="doc.status === 'REJECTED' ? 'priority-CRITICAL' : 'priority-HIGH'">
            <div style="flex: 1; min-width: 0;">
              <div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap; margin-bottom: 4px;">
                <span class="cf-badge" [ngClass]="doc.status === 'REJECTED' ? 'badge-blush' : 'badge-peach'">
                  <mat-icon>{{ doc.status === 'REJECTED' ? 'error' : 'cloud_upload' }}</mat-icon>
                  {{ doc.status === 'REJECTED' ? 'Re-upload Required' : 'Document Required' }}
                </span>
                <span style="font-size: 12px; font-weight: 700; color: var(--cf-navy);">{{ doc.caseNumber }}</span>
              </div>
              <div style="font-size: 14.5px; font-weight: 700; color: var(--cf-navy);">{{ doc.title }}</div>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary); margin-top: 2px;">
                {{ doc.verificationRemarks || ('Category: ' + doc.category + ' — Upload PDF, JPG, PNG, or DOCX.') }}
              </div>
            </div>
            <a mat-flat-button class="cf-btn-primary" routerLink="/client/documents">
              <mat-icon>upload_file</mat-icon> Upload Now
            </a>
          </div>

          <!-- Advocate Requests needing response -->
          <div *ngFor="let req of actionRequiredRequests"
               class="cf-action-card"
               [ngClass]="req.overdue ? 'priority-CRITICAL' : 'priority-HIGH'">
            <div style="flex: 1; min-width: 0;">
              <div style="display: flex; align-items: center; gap: 8px; flex-wrap: wrap; margin-bottom: 4px;">
                <span class="cf-badge" [ngClass]="req.overdue ? 'badge-blush' : 'badge-lavender'">
                  <mat-icon>{{ req.overdue ? 'warning' : 'question_answer' }}</mat-icon>
                  {{ req.status === 'NEEDS_REVISION' ? 'Revision Requested' : 'Advocate Request' }}
                </span>
                <span style="font-size: 12px; font-weight: 700; color: var(--cf-navy);">{{ req.caseNumber }}</span>
                <span style="font-size: 12px; color: var(--cf-text-secondary);">Due: {{ req.dueDate | date:'dd MMM yyyy' }}</span>
              </div>
              <div style="font-size: 14.5px; font-weight: 700; color: var(--cf-navy);">{{ req.title }}</div>
              <div style="font-size: 12.5px; color: var(--cf-text-secondary); margin-top: 2px;">{{ req.instructions }}</div>
            </div>
            <a mat-flat-button class="cf-btn-primary" routerLink="/client/requests">
              <mat-icon>reply</mat-icon> Respond
            </a>
          </div>
        </div>

        <ng-template #allClear>
          <div class="cf-empty-state">
            <mat-icon>check_circle_outline</mat-icon>
            <div style="font-size: 14.5px; font-weight: 700; color: var(--cf-navy);">You're all caught up</div>
            <div style="font-size: 13px;">There are no pending document uploads or requests requiring your response right now.</div>
          </div>
        </ng-template>
      </section>

      <!-- Overview Stats -->
      <div class="cf-section-header">
        <h3 class="cf-section-title"><mat-icon>analytics</mat-icon> At a Glance</h3>
      </div>
      <div class="cf-grid-4">
        <a class="cf-stat-card" routerLink="/client/my-cases">
          <div>
            <div class="cf-stat-value">{{ dashboard.assignedCasesCount }}</div>
            <div class="cf-stat-label">My Active Cases</div>
          </div>
          <div class="cf-stat-icon badge-blue"><mat-icon>folder_special</mat-icon></div>
        </a>

        <a class="cf-stat-card" routerLink="/client/hearings">
          <div>
            <div class="cf-stat-value">{{ dashboard.upcomingHearingsCount }}</div>
            <div class="cf-stat-label">Upcoming Hearings</div>
          </div>
          <div class="cf-stat-icon badge-mint"><mat-icon>event</mat-icon></div>
        </a>

        <a class="cf-stat-card" routerLink="/client/documents">
          <div>
            <div class="cf-stat-value">{{ dashboard.requiredDocumentsCount }}</div>
            <div class="cf-stat-label">Documents Needed</div>
          </div>
          <div class="cf-stat-icon badge-peach"><mat-icon>cloud_upload</mat-icon></div>
        </a>

        <a class="cf-stat-card" routerLink="/client/requests">
          <div>
            <div class="cf-stat-value">{{ dashboard.pendingRequestsCount }}</div>
            <div class="cf-stat-label">Open Requests</div>
          </div>
          <div class="cf-stat-icon badge-lavender"><mat-icon>mark_chat_unread</mat-icon></div>
        </a>
      </div>

      <!-- My Cases & Upcoming Hearings -->
      <div class="cf-grid-2">
        <div class="cf-card">
          <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
            <h3 style="margin: 0; font-size: 15.5px; font-weight: 700;">My Cases</h3>
            <a routerLink="/client/my-cases" class="cf-section-link">View Progress →</a>
          </div>
          <div class="cf-table-wrap">
            <table class="cf-table">
              <thead>
                <tr>
                  <th>Case</th>
                  <th>Court</th>
                  <th>Status</th>
                </tr>
              </thead>
              <tbody>
                <tr *ngFor="let c of dashboard.assignedCases">
                  <td>
                    <a [routerLink]="['/client/my-cases', c.id]" style="font-weight: 700; color: var(--cf-navy); text-decoration: none;">{{ c.caseNumber }}</a>
                    <div style="font-size: 12px; color: var(--cf-text-secondary);">{{ c.title }}</div>
                  </td>
                  <td>{{ c.courtName }}</td>
                  <td><span class="cf-badge badge-blue">{{ c.status }}</span></td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <div class="cf-card">
          <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px;">
            <h3 style="margin: 0; font-size: 15.5px; font-weight: 700;">Upcoming Hearings</h3>
            <a routerLink="/client/hearings" class="cf-section-link">All Hearings →</a>
          </div>
          <div class="cf-table-wrap" *ngIf="dashboard.upcomingHearings.length > 0; else noHearings">
            <table class="cf-table">
              <thead>
                <tr>
                  <th>Case</th>
                  <th>Date & Time</th>
                  <th>Purpose</th>
                </tr>
              </thead>
              <tbody>
                <tr *ngFor="let h of dashboard.upcomingHearings">
                  <td><strong>{{ h.caseNumber }}</strong></td>
                  <td><span class="cf-badge badge-mint">{{ h.hearingDate | date:'dd MMM, hh:mm a' }}</span></td>
                  <td>{{ h.purpose }}</td>
                </tr>
              </tbody>
            </table>
          </div>
          <ng-template #noHearings>
            <div class="cf-empty-state">No upcoming court hearings scheduled yet.</div>
          </ng-template>
        </div>
      </div>

      <!-- Recent Case Updates -->
      <div class="cf-card">
        <h3 style="margin: 0 0 12px 0; font-size: 15.5px; font-weight: 700;">Recent Case Updates</h3>
        <div *ngIf="dashboard.recentCaseUpdates.length > 0; else noUpdates">
          <div *ngFor="let u of dashboard.recentCaseUpdates; let last = last"
               style="padding: 11px 0;" [style.border-bottom]="last ? 'none' : '1px solid var(--cf-border)'">
            <div style="display: flex; justify-content: space-between; gap: 10px; flex-wrap: wrap;">
              <strong style="color: var(--cf-navy);">{{ u.title }}</strong>
              <span class="cf-badge badge-blue">{{ u.caseNumber }}</span>
            </div>
            <p style="margin: 4px 0; font-size: 13px; color: var(--cf-text-secondary);">{{ u.details }}</p>
            <div style="font-size: 11.5px; color: var(--cf-text-muted);">{{ u.createdAt | date:'dd MMM yyyy, hh:mm a' }}</div>
          </div>
        </div>
        <ng-template #noUpdates>
          <div class="cf-empty-state">No updates posted yet.</div>
        </ng-template>
      </div>
    </div>
  `,
  styles: [`
    .client-action-panel {
      background: #FFFFFF;
      border: 1px solid var(--cf-border-strong);
      border-radius: var(--cf-radius-lg);
      box-shadow: var(--cf-shadow-md);
      padding: 20px 22px;
      margin-bottom: 12px;
    }
    .client-action-icon {
      width: 34px;
      height: 34px;
      border-radius: 9px;
      background: var(--cf-navy);
      color: #FFFFFF;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }
    .client-action-icon mat-icon {
      font-size: 19px;
      width: 19px;
      height: 19px;
    }
  `]
})
export class ClientDashboardComponent implements OnInit {
  dashboard: ClientDashboardModel | null = null;

  constructor(private clientApi: ClientApiService) {}

  get actionRequiredDocs(): DocumentModel[] {
    if (!this.dashboard) return [];
    return this.dashboard.requiredAndSubmittedDocuments.filter(
      d => d.status === 'REQUIRED' || d.status === 'REJECTED'
    );
  }

  get actionRequiredRequests(): ClientRequestModel[] {
    if (!this.dashboard) return [];
    return this.dashboard.pendingRequests.filter(
      r => r.status === 'PENDING_CLIENT' || r.status === 'NEEDS_REVISION'
    );
  }

  get totalRequiredActions(): number {
    return this.actionRequiredDocs.length + this.actionRequiredRequests.length;
  }

  ngOnInit(): void {
    this.clientApi.getDashboard().subscribe(d => (this.dashboard = d));
  }
}
CASEFLOW_EOF
echo "  ✓ Updated frontend/src/app/features/client/dashboard/client-dashboard.component.ts"

echo ""
echo "Done! All 5 core UI/UX files upgraded with zero backend/API changes."
echo "Next: restart or rebuild Angular with: cd frontend && npm run build"