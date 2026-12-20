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
import { AdvocateDashboardModel, DocumentModel, PendingActionModel, TaskModel } from '../../../core/models/caseflow.models';

type ActionPriority = 'CRITICAL' | 'HIGH' | 'UPCOMING' | 'COMPLETED';
type ActionKind = 'TASK' | 'DOCUMENT' | 'PENDING_ACTION' | 'CLIENT_REQUEST' | 'HEARING' | 'DEADLINE';

interface ActionItem {
  id: string; kind: ActionKind; priority: ActionPriority; priorityLabel: string; priorityIcon: string;
  title: string; reason: string; caseId?: number; caseNumber?: string; caseTitle?: string; clientName?: string;
  dueDate?: string; relativeDue: string; daysFromNow: number | null; statusLabel: string;
  primaryButtonLabel: string; primaryIcon: string; route: string | any[];
  canInlineComplete?: boolean; canInlineVerify?: boolean;
  rawTask?: TaskModel; rawDocument?: DocumentModel; rawPendingAction?: PendingActionModel;
}

@Component({
  selector: 'app-advocate-dashboard',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterModule, MatIconModule, MatButtonModule, MatSnackBarModule, MatTooltipModule],
  template: `
    <div class="cf-page-container">
      <div class="cf-page-header">
        <div>
          <h1 class="cf-page-title">{{ greeting }}, {{ advocateShortName }}</h1>
          <p class="cf-page-subtitle">
            {{ todayLabel }}
            <span *ngIf="dashboard"> · </span>
            <strong *ngIf="dashboard && criticalCount > 0" style="color:var(--cf-critical);">{{ criticalCount }} critical</strong>
            <span *ngIf="dashboard && criticalCount > 0 && highCount > 0"> · </span>
            <strong *ngIf="dashboard && highCount > 0" style="color:var(--cf-high);">{{ highCount }} high priority</strong>
            <span *ngIf="dashboard && criticalCount === 0 && highCount === 0" style="color:var(--cf-completed);font-weight:600;">No urgent blockers today</span>
          </p>
        </div>
        <div style="display:flex;gap:10px;flex-wrap:wrap;">
          <a mat-flat-button class="cf-btn-primary" routerLink="/advocate/cases"><mat-icon>add</mat-icon> New Case</a>
          <a mat-stroked-button class="cf-btn-outline" routerLink="/advocate/tasks"><mat-icon>add_task</mat-icon> New Task</a>
          <button mat-stroked-button class="cf-btn-outline" (click)="loadDashboard()" [disabled]="loading"><mat-icon>refresh</mat-icon> Refresh</button>
        </div>
      </div>

      <div *ngIf="loading && !dashboard" class="cf-card" style="padding:24px;">
        <div class="cf-skeleton" style="height:28px;width:260px;margin-bottom:18px;"></div>
        <div class="cf-skeleton" style="height:74px;width:100%;margin-bottom:12px;"></div>
        <div class="cf-skeleton" style="height:74px;width:100%;"></div>
      </div>

      <ng-container *ngIf="dashboard">
        <!-- CENTERPIECE: TODAY'S ACTION PLAN -->
        <section class="action-plan-shell">
          <div style="display:flex;align-items:center;gap:10px;flex-wrap:wrap;margin-bottom:4px;">
            <span class="plan-icon-badge"><mat-icon>bolt</mat-icon></span>
            <h2 style="margin:0;font-size:20px;font-weight:800;color:var(--cf-navy);">Today's Action Plan</h2>
            <span class="cf-badge badge-blue">{{ openActionCount }} open</span>
          </div>
          <p style="margin:0 0 14px 42px;font-size:13px;color:var(--cf-text-secondary);">
            Automatically prioritized from real hearing dates, overdue deadlines, pending tasks, document reviews, and client follow-ups.
          </p>

          <div class="filter-bar">
            <div class="cf-pill-tabs">
              <button type="button" class="cf-pill-tab" [class.active]="selectedTab==='OPEN'" (click)="selectedTab='OPEN'">All Open <span class="tab-count">{{ openActionCount }}</span></button>
              <button type="button" class="cf-pill-tab tab-critical" [class.active]="selectedTab==='CRITICAL'" (click)="selectedTab='CRITICAL'"><mat-icon style="font-size:15px;width:15px;height:15px;">error</mat-icon> Critical / Overdue <span class="tab-count">{{ criticalCount }}</span></button>
              <button type="button" class="cf-pill-tab tab-high" [class.active]="selectedTab==='HIGH'" (click)="selectedTab='HIGH'"><mat-icon style="font-size:15px;width:15px;height:15px;">priority_high</mat-icon> High Priority <span class="tab-count">{{ highCount }}</span></button>
              <button type="button" class="cf-pill-tab" [class.active]="selectedTab==='UPCOMING'" (click)="selectedTab='UPCOMING'">Upcoming <span class="tab-count">{{ upcomingCount }}</span></button>
              <button type="button" class="cf-pill-tab tab-completed" [class.active]="selectedTab==='COMPLETED'" (click)="selectedTab='COMPLETED'">Completed <span class="tab-count">{{ completedCount }}</span></button>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <select class="cf-select" [(ngModel)]="dueFilter" aria-label="Filter by due date">
                <option value="ALL">Any Due Date</option>
                <option value="OVERDUE_OR_TODAY">Overdue / Today</option>
                <option value="NEXT_3">Next 3 Days</option>
                <option value="NEXT_7">Next 7 Days</option>
              </select>
              <input type="text" class="cf-input" [(ngModel)]="searchTerm" placeholder="Filter case, client, action..." style="width:205px;" />
            </div>
          </div>

          <div class="action-list" *ngIf="filteredActions.length > 0; else emptyPlan">
            <div *ngFor="let item of visibleActions" class="cf-action-card" [ngClass]="'priority-' + item.priority">
              <div style="flex:1;min-width:0;">
                <div style="display:flex;align-items:center;flex-wrap:wrap;gap:8px;margin-bottom:6px;">
                  <span class="cf-badge" [ngClass]="priorityBadgeClass(item.priority)"><mat-icon>{{ item.priorityIcon }}</mat-icon>{{ item.priorityLabel }}</span>
                  <span class="cf-badge" style="background:#F4F7FB;color:var(--cf-text-secondary);border-color:var(--cf-border);">{{ item.kind.replace('_', ' ') }}</span>
                  <span *ngIf="item.caseNumber" class="case-ref-chip"><a *ngIf="item.caseId" [routerLink]="['/advocate/cases', item.caseId]">{{ item.caseNumber }}</a><span *ngIf="!item.caseId">{{ item.caseNumber }}</span></span>
                  <span *ngIf="item.clientName" style="display:inline-flex;align-items:center;gap:4px;font-size:12px;color:var(--cf-text-secondary);"><mat-icon style="font-size:14px;width:14px;height:14px;">person_outline</mat-icon>{{ item.clientName }}</span>
                </div>
                <div style="font-size:15px;font-weight:700;color:var(--cf-navy);">{{ item.title }}</div>
                <div style="font-size:13px;color:var(--cf-text-secondary);margin-top:3px;">{{ item.reason }}</div>
                <div style="display:flex;align-items:center;gap:16px;flex-wrap:wrap;margin-top:8px;font-size:12px;">
                  <span class="due-pill" [class.due-overdue]="item.daysFromNow !== null && item.daysFromNow < 0">
                    <mat-icon>schedule</mat-icon>{{ item.relativeDue }} <span *ngIf="item.dueDate" style="opacity:.78;">({{ item.dueDate | date:'dd MMM' }})</span>
                  </span>
                  <span style="color:var(--cf-text-muted);">Status: <strong>{{ item.statusLabel }}</strong></span>
                </div>
              </div>
              <div style="display:flex;align-items:center;gap:8px;flex-shrink:0;flex-wrap:wrap;">
                <button *ngIf="item.canInlineComplete || item.canInlineVerify" mat-flat-button class="cf-btn-primary inline-btn" [disabled]="busyActionId===item.id" (click)="executeInlineAction(item)">
                  <mat-icon>{{ busyActionId===item.id ? 'hourglass_top' : item.primaryIcon }}</mat-icon>{{ busyActionId===item.id ? 'Updating...' : item.primaryButtonLabel }}
                </button>
                <a *ngIf="!item.canInlineComplete && !item.canInlineVerify" mat-flat-button class="cf-btn-primary inline-btn" [routerLink]="item.route">
                  <mat-icon>{{ item.primaryIcon }}</mat-icon>{{ item.primaryButtonLabel }}
                </a>
                <a *ngIf="(item.canInlineComplete || item.canInlineVerify) && item.caseId" mat-stroked-button class="cf-btn-outline inline-btn" [routerLink]="['/advocate/cases', item.caseId]">View Case</a>
              </div>
            </div>
            <div *ngIf="filteredActions.length > displayLimit" style="text-align:center;padding-top:8px;">
              <button mat-stroked-button class="cf-btn-outline" (click)="displayLimit = displayLimit + 8">Show More ({{ filteredActions.length - displayLimit }} remaining)</button>
            </div>
          </div>

          <ng-template #emptyPlan>
            <div class="cf-empty-state">
              <mat-icon>check_circle_outline</mat-icon>
              <div style="font-size:15px;font-weight:700;color:var(--cf-navy);">{{ selectedTab==='COMPLETED' ? 'No completed tasks yet' : 'No matching actions right now' }}</div>
              <div style="font-size:13px;">{{ selectedTab==='COMPLETED' ? 'Completed tasks will appear here automatically.' : 'Try changing filters or clearing search.' }}</div>
            </div>
          </ng-template>
        </section>

        <!-- 1. OVERVIEW STATISTICS -->
        <div class="cf-section-header"><h3 class="cf-section-title"><mat-icon>analytics</mat-icon> Overview Statistics</h3></div>
        <div class="cf-grid-4">
          <a class="cf-stat-card" routerLink="/advocate/cases"><div><div class="cf-stat-value">{{ dashboard.activeCases }}</div><div class="cf-stat-label">Total Active Cases ({{ dashboard.totalCases }} total)</div></div><div class="cf-stat-icon badge-blue"><mat-icon>gavel</mat-icon></div></a>
          <a class="cf-stat-card" routerLink="/advocate/clients"><div><div class="cf-stat-value">{{ dashboard.totalClients }}</div><div class="cf-stat-label">Total Clients</div></div><div class="cf-stat-icon badge-lavender"><mat-icon>groups</mat-icon></div></a>
          <a class="cf-stat-card" routerLink="/advocate/hearings"><div><div class="cf-stat-value">{{ dashboard.upcomingHearingsCount }}</div><div class="cf-stat-label">Upcoming Hearings</div></div><div class="cf-stat-icon badge-mint"><mat-icon>event_available</mat-icon></div></a>
          <a class="cf-stat-card" routerLink="/advocate/tasks"><div><div class="cf-stat-value">{{ pendingTasksCount }}</div><div class="cf-stat-label">Pending Tasks</div></div><div class="cf-stat-icon badge-peach"><mat-icon>task_alt</mat-icon></div></a>
        </div>

        <!-- 2. ATTENTION REQUIRED -->
        <div class="cf-section-header"><h3 class="cf-section-title"><mat-icon>notification_important</mat-icon> Attention Required</h3></div>
        <div class="cf-grid-5">
          <a class="cf-attention-item" routerLink="/advocate/tasks"><div><div style="font-size:20px;font-weight:800;color:var(--cf-critical);">{{ dashboard.overdueTasksCount }}</div><div style="font-size:12.5px;color:var(--cf-text-secondary);">Overdue Tasks</div></div><span class="cf-badge badge-blush"><mat-icon>warning</mat-icon></span></a>
          <a class="cf-attention-item" routerLink="/advocate/documents"><div><div style="font-size:20px;font-weight:800;color:var(--cf-high);">{{ dashboard.missingDocumentsCount }}</div><div style="font-size:12.5px;color:var(--cf-text-secondary);">Missing Documents</div></div><span class="cf-badge badge-peach"><mat-icon>rule_folder</mat-icon></span></a>
          <a class="cf-attention-item" routerLink="/advocate/documents"><div><div style="font-size:20px;font-weight:800;color:var(--cf-pastel-lavender-text);">{{ dashboard.awaitingVerificationDocumentsCount }}</div><div style="font-size:12.5px;color:var(--cf-text-secondary);">Awaiting Verification</div></div><span class="cf-badge badge-lavender"><mat-icon>fact_check</mat-icon></span></a>
          <a class="cf-attention-item" routerLink="/advocate/client-requests"><div><div style="font-size:20px;font-weight:800;color:var(--cf-pastel-blue-text);">{{ dashboard.requiredClientFollowUpsCount }}</div><div style="font-size:12.5px;color:var(--cf-text-secondary);">Pending Client Requests</div></div><span class="cf-badge badge-blue"><mat-icon>question_answer</mat-icon></span></a>
          <a class="cf-attention-item" routerLink="/advocate/pending-actions"><div><div style="font-size:20px;font-weight:800;color:var(--cf-navy);">{{ dashboard.pendingActionsCount }}</div><div style="font-size:12.5px;color:var(--cf-text-secondary);">Outstanding Follow-Ups</div></div><span class="cf-badge badge-mint"><mat-icon>pending_actions</mat-icon></span></a>
        </div>

        <!-- 3. UPCOMING SCHEDULE -->
        <div class="cf-section-header"><h3 class="cf-section-title"><mat-icon>calendar_month</mat-icon> Upcoming Schedule</h3><a routerLink="/advocate/hearings" class="cf-section-link">Full Calendar →</a></div>
        <div class="cf-grid-2">
          <div class="cf-card">
            <h4 style="margin:0 0 12px;font-size:14.5px;font-weight:700;">Upcoming Hearings</h4>
            <div class="cf-table-wrap" *ngIf="dashboard.upcomingHearings.length > 0; else noH">
              <table class="cf-table"><thead><tr><th>Case</th><th>Date & Time</th><th>Purpose</th></tr></thead><tbody>
                <tr *ngFor="let h of dashboard.upcomingHearings">
                  <td><a [routerLink]="['/advocate/cases', h.caseId]" style="font-weight:700;color:var(--cf-navy);text-decoration:none;">{{ h.caseNumber }}</a><div style="font-size:12px;color:var(--cf-text-secondary);">{{ h.clientName }}</div></td>
                  <td><span class="cf-badge badge-blue">{{ h.hearingDate | date:'dd MMM, hh:mm a' }}</span></td>
                  <td><div style="font-weight:500;">{{ h.purpose }}</div><div style="font-size:12px;color:var(--cf-text-secondary);">{{ h.courtName }}</div></td>
                </tr>
              </tbody></table>
            </div>
            <ng-template #noH><div class="cf-empty-state">No upcoming hearings scheduled.</div></ng-template>
          </div>
          <div class="cf-card">
            <h4 style="margin:0 0 12px;font-size:14.5px;font-weight:700;">Important Deadlines</h4>
            <div class="cf-table-wrap" *ngIf="dashboard.upcomingDeadlines.length > 0; else noD">
              <table class="cf-table"><thead><tr><th>Case</th><th>Milestone</th><th>Target Date</th></tr></thead><tbody>
                <tr *ngFor="let c of dashboard.upcomingDeadlines">
                  <td><a [routerLink]="['/advocate/cases', c.id]" style="font-weight:700;color:var(--cf-navy);text-decoration:none;">{{ c.caseNumber }}</a><div style="font-size:12px;color:var(--cf-text-secondary);">{{ c.title }}</div></td>
                  <td>{{ c.deadlineDescription || 'Case Filing Deadline' }}</td>
                  <td><span class="cf-badge badge-peach">{{ c.nextDeadline | date:'dd MMM yyyy' }}</span></td>
                </tr>
              </tbody></table>
            </div>
            <ng-template #noD><div class="cf-empty-state">No approaching deadlines.</div></ng-template>
          </div>
        </div>

        <!-- 4. RECENT ACTIVITY -->
        <div class="cf-section-header"><h3 class="cf-section-title"><mat-icon>history</mat-icon> Recent Activity</h3></div>
        <div class="cf-card">
          <div *ngIf="dashboard.recentCaseUpdates.length > 0; else noAct">
            <div *ngFor="let u of dashboard.recentCaseUpdates.slice(0, 6); let last = last" class="timeline-row" [style.border-bottom]="last ? 'none' : '1px solid var(--cf-border)'">
              <div class="timeline-dot"></div>
              <div style="flex:1;min-width:0;">
                <div style="display:flex;justify-content:space-between;gap:10px;flex-wrap:wrap;"><strong style="color:var(--cf-navy);font-size:13.5px;">{{ u.title }}</strong><span class="cf-badge badge-blue">{{ u.caseNumber }}</span></div>
                <p style="margin:3px 0 4px;font-size:13px;color:var(--cf-text-secondary);">{{ u.details }}</p>
                <div style="font-size:11.5px;color:var(--cf-text-muted);">{{ u.createdAt | date:'dd MMM yyyy, hh:mm a' }} · {{ u.authorName }}</div>
              </div>
            </div>
          </div>
          <ng-template #noAct><div class="cf-empty-state">No recent case updates recorded yet.</div></ng-template>
        </div>

        <!-- 5. QUICK ACCESS -->
        <div class="cf-section-header"><h3 class="cf-section-title"><mat-icon>apps</mat-icon> Quick Access</h3></div>
        <div class="cf-grid-3" style="grid-template-columns:repeat(auto-fit,minmax(195px,1fr));">
          <a class="cf-quick-btn" routerLink="/advocate/cases"><mat-icon>create_new_folder</mat-icon> Create Case</a>
          <a class="cf-quick-btn" routerLink="/advocate/clients"><mat-icon>person_add</mat-icon> Add Client</a>
          <a class="cf-quick-btn" routerLink="/advocate/tasks"><mat-icon>add_task</mat-icon> Create Task</a>
          <a class="cf-quick-btn" routerLink="/advocate/hearings"><mat-icon>event</mat-icon> Schedule Hearing</a>
          <a class="cf-quick-btn" routerLink="/advocate/documents"><mat-icon>upload_file</mat-icon> Upload Document</a>
          <a class="cf-quick-btn" routerLink="/advocate/pending-actions"><mat-icon>assignment_late</mat-icon> Create Pending Action</a>
        </div>
      </ng-container>
    </div>
  `,
  styles: [`
    .action-plan-shell { background:#fff; border:1px solid var(--cf-border-strong); border-radius:var(--cf-radius-lg); box-shadow:var(--cf-shadow-md); padding:22px 24px; margin-bottom:10px; }
    .plan-icon-badge { width:32px; height:32px; border-radius:9px; background:var(--cf-navy); color:#fff; display:inline-flex; align-items:center; justify-content:center; }
    .filter-bar { display:flex; justify-content:space-between; align-items:center; gap:14px; flex-wrap:wrap; padding:12px 0 16px; border-top:1px solid var(--cf-border); border-bottom:1px solid var(--cf-border); margin-bottom:16px; }
    .action-list { display:flex; flex-direction:column; gap:11px; }
    .case-ref-chip { font-size:12px; font-weight:700; color:var(--cf-navy); background:#EEF3F9; padding:2px 9px; border-radius:6px; }
    .case-ref-chip a { text-decoration:none; }
    .due-pill { display:inline-flex; align-items:center; gap:4px; color:var(--cf-text-secondary); font-weight:600; }
    .due-pill mat-icon { font-size:14px; width:14px; height:14px; }
    .due-pill.due-overdue { color:var(--cf-critical); }
    .inline-btn { font-size:12.5px !important; height:36px !important; padding:0 14px !important; white-space:nowrap; }
    .timeline-row { display:flex; align-items:flex-start; gap:14px; padding:12px 4px; }
    .timeline-dot { width:9px; height:9px; border-radius:50%; background:var(--cf-muted-blue); margin-top:6px; flex-shrink:0; box-shadow:0 0 0 4px var(--cf-pastel-blue); }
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
  todayLabel = new Date().toLocaleDateString('en-IN', { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' });

  constructor(private advocateApi: AdvocateApiService, private authService: AuthService, private snackBar: MatSnackBar) {}

  get greeting(): string { const h = new Date().getHours(); return h < 12 ? 'Good morning' : h < 17 ? 'Good afternoon' : 'Good evening'; }
  get advocateShortName(): string { return this.authService.currentUser?.fullName || 'Counselor'; }
  get openActionCount(): number { return this.actionItems.filter(a => a.priority !== 'COMPLETED').length; }
  get criticalCount(): number { return this.actionItems.filter(a => a.priority === 'CRITICAL').length; }
  get highCount(): number { return this.actionItems.filter(a => a.priority === 'HIGH').length; }
  get upcomingCount(): number { return this.actionItems.filter(a => a.priority === 'UPCOMING').length; }
  get completedCount(): number { return this.actionItems.filter(a => a.priority === 'COMPLETED').length; }
  get pendingTasksCount(): number { return this.allTasks.length > 0 ? this.allTasks.filter(t => t.status !== 'COMPLETED').length : (this.dashboard?.urgentTasksCount || 0); }

  get filteredActions(): ActionItem[] {
    const q = this.searchTerm.trim().toLowerCase();
    return this.actionItems.filter(item => {
      if (this.selectedTab === 'OPEN' ? item.priority === 'COMPLETED' : item.priority !== this.selectedTab) return false;
      if (this.dueFilter === 'OVERDUE_OR_TODAY' && (item.daysFromNow === null || item.daysFromNow > 0)) return false;
      if (this.dueFilter === 'NEXT_3' && (item.daysFromNow === null || item.daysFromNow > 3)) return false;
      if (this.dueFilter === 'NEXT_7' && (item.daysFromNow === null || item.daysFromNow > 7)) return false;
      if (q && !`${item.title} ${item.reason} ${item.caseNumber || ''} ${item.clientName || ''} ${item.kind}`.toLowerCase().includes(q)) return false;
      return true;
    });
  }
  get visibleActions(): ActionItem[] { return this.filteredActions.slice(0, this.displayLimit); }

  ngOnInit(): void { this.loadDashboard(); }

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
    const today = new Date(); today.setHours(0, 0, 0, 0);
    const target = new Date(dateStr); target.setHours(0, 0, 0, 0);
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
    if (p === 'CRITICAL') return { label: 'Critical / Overdue', icon: 'error' };
    if (p === 'HIGH') return { label: 'High Priority', icon: 'priority_high' };
    if (p === 'UPCOMING') return { label: 'Upcoming', icon: 'schedule' };
    return { label: 'Completed', icon: 'check_circle' };
  }
  priorityBadgeClass(p: ActionPriority): string {
    return p === 'CRITICAL' ? 'badge-blush' : p === 'HIGH' ? 'badge-peach' : p === 'UPCOMING' ? 'badge-blue' : 'badge-mint';
  }

  private buildActionPlan(d: AdvocateDashboardModel, allTasks: TaskModel[]): ActionItem[] {
    const items: ActionItem[] = [];
    for (const t of (allTasks.length > 0 ? allTasks : d.urgentAndOverdueTasks)) {
      const days = this.daysUntil(t.dueDate);
      const priority: ActionPriority = t.status === 'COMPLETED' ? 'COMPLETED' : (t.overdue || (days !== null && days < 0)) ? 'CRITICAL' : (t.priority === 'URGENT' || t.priority === 'HIGH' || (days !== null && days <= 2)) ? 'HIGH' : 'UPCOMING';
      const meta = this.priorityMeta(priority);
      items.push({ id: `task-${t.id}`, kind: 'TASK', priority, priorityLabel: meta.label, priorityIcon: meta.icon, title: t.title, reason: t.description || 'Assigned legal task linked to active case.', caseId: t.caseId, caseNumber: t.caseNumber, dueDate: t.dueDate, relativeDue: t.status === 'COMPLETED' ? 'Completed' : this.relativeText(days), daysFromNow: days, statusLabel: t.status, primaryButtonLabel: t.status === 'COMPLETED' ? 'View Tasks' : 'Complete Task', primaryIcon: t.status === 'COMPLETED' ? 'visibility' : 'check_circle', route: '/advocate/tasks', canInlineComplete: t.status !== 'COMPLETED' && !!t.id, rawTask: t });
    }
    for (const doc of d.documentsNeedingAttention) {
      const days = this.daysUntil(doc.dueDate);
      const priority: ActionPriority = (doc.status === 'REJECTED' || (days !== null && days < 0)) ? 'CRITICAL' : (doc.status === 'AWAITING_VERIFICATION' || (days !== null && days <= 3)) ? 'HIGH' : 'UPCOMING';
      const meta = this.priorityMeta(priority);
      const isVerify = doc.status === 'AWAITING_VERIFICATION' && !!doc.id;
      items.push({ id: `doc-${doc.id}`, kind: 'DOCUMENT', priority, priorityLabel: meta.label, priorityIcon: meta.icon, title: isVerify ? `Verify document: ${doc.title}` : `Missing document: ${doc.title}`, reason: isVerify ? 'Uploaded by client. Verify or reject to clear the queue.' : `Category: ${doc.category}. Collect or upload before next hearing.`, caseId: doc.caseId, caseNumber: doc.caseNumber, clientName: doc.clientName, dueDate: doc.dueDate, relativeDue: this.relativeText(days), daysFromNow: days, statusLabel: doc.status || 'REQUIRED', primaryButtonLabel: isVerify ? 'Verify Document' : 'Upload Document', primaryIcon: isVerify ? 'verified' : 'upload_file', route: '/advocate/documents', canInlineVerify: isVerify, rawDocument: doc });
    }
    for (const pa of d.pendingActions) {
      const days = this.daysUntil(pa.dueDate);
      const priority: ActionPriority = (pa.overdue || (days !== null && days < 0)) ? 'CRITICAL' : (days !== null && days <= 3) ? 'HIGH' : 'UPCOMING';
      const meta = this.priorityMeta(priority);
      items.push({ id: `pa-${pa.id}`, kind: 'PENDING_ACTION', priority, priorityLabel: meta.label, priorityIcon: meta.icon, title: pa.title, reason: `Waiting on ${pa.responsibleParty} (${pa.partyType.replace('_', ' ')}): ${pa.instructions}`, caseId: pa.caseId, caseNumber: pa.caseNumber, clientName: pa.clientName, dueDate: pa.dueDate, relativeDue: this.relativeText(days), daysFromNow: days, statusLabel: pa.status, primaryButtonLabel: 'Mark Done', primaryIcon: 'done_all', route: '/advocate/pending-actions', canInlineComplete: pa.status !== 'COMPLETED' && !!pa.id, rawPendingAction: pa });
    }
    for (const req of d.clientFollowUps) {
      const days = this.daysUntil(req.dueDate);
      const priority: ActionPriority = (req.overdue || (days !== null && days < 0)) ? 'CRITICAL' : (req.status === 'SUBMITTED_BY_CLIENT' || (days !== null && days <= 3)) ? 'HIGH' : 'UPCOMING';
      const meta = this.priorityMeta(priority);
      const ready = req.status === 'SUBMITTED_BY_CLIENT';
      items.push({ id: `req-${req.id}`, kind: 'CLIENT_REQUEST', priority, priorityLabel: meta.label, priorityIcon: meta.icon, title: ready ? `Review response: ${req.title}` : `Follow up: ${req.title}`, reason: ready ? `${req.clientName || 'Client'} submitted a response for review.` : req.instructions || 'Awaiting client reply.', caseId: req.caseId, caseNumber: req.caseNumber, clientName: req.clientName, dueDate: req.dueDate, relativeDue: this.relativeText(days), daysFromNow: days, statusLabel: req.status || 'PENDING_CLIENT', primaryButtonLabel: ready ? 'Review Response' : 'Follow Up', primaryIcon: ready ? 'rate_review' : 'forum', route: '/advocate/client-requests' });
    }
    for (const h of d.upcomingHearings) {
      const days = this.daysUntil(h.hearingDate);
      const priority: ActionPriority = (days !== null && days <= 2) ? 'HIGH' : 'UPCOMING';
      const meta = this.priorityMeta(priority);
      items.push({ id: `hearing-${h.id}`, kind: 'HEARING', priority, priorityLabel: meta.label, priorityIcon: meta.icon, title: `Prepare for hearing: ${h.purpose}`, reason: `${h.courtName}${h.courtRoom ? ' (' + h.courtRoom + ')' : ''}`, caseId: h.caseId, caseNumber: h.caseNumber, clientName: h.clientName, dueDate: h.hearingDate, relativeDue: this.relativeText(days), daysFromNow: days, statusLabel: h.status, primaryButtonLabel: 'View Hearing', primaryIcon: 'event_note', route: '/advocate/hearings' });
    }
    for (const c of d.upcomingDeadlines) {
      const days = this.daysUntil(c.nextDeadline);
      const priority: ActionPriority = (days !== null && days < 0) ? 'CRITICAL' : (days !== null && days <= 3) ? 'HIGH' : 'UPCOMING';
      const meta = this.priorityMeta(priority);
      items.push({ id: `deadline-${c.id}`, kind: 'DEADLINE', priority, priorityLabel: meta.label, priorityIcon: meta.icon, title: `Deadline: ${c.deadlineDescription || c.title}`, reason: `Filing milestone on ${c.caseNumber} (${c.courtName}).`, caseId: c.id, caseNumber: c.caseNumber, clientName: c.clientName, dueDate: c.nextDeadline, relativeDue: this.relativeText(days), daysFromNow: days, statusLabel: c.status, primaryButtonLabel: 'View Case', primaryIcon: 'folder_open', route: ['/advocate/cases', c.id] });
    }
    const rank: Record<ActionPriority, number> = { CRITICAL: 0, HIGH: 1, UPCOMING: 2, COMPLETED: 3 };
    return items.sort((a, b) => rank[a.priority] !== rank[b.priority] ? rank[a.priority] - rank[b.priority] : (a.daysFromNow ?? 9999) - (b.daysFromNow ?? 9999));
  }

  executeInlineAction(item: ActionItem): void {
    this.busyActionId = item.id;
    if (item.canInlineVerify && item.rawDocument?.id) {
      this.advocateApi.verifyOrRejectDocument(item.rawDocument.id, 'VERIFIED', 'Verified from Action Dashboard').subscribe({
        next: () => { this.busyActionId = null; this.snackBar.open(`Verified "${item.rawDocument?.title}"`, 'OK', { duration: 3000 }); this.loadDashboard(); },
        error: () => { this.busyActionId = null; this.snackBar.open('Could not verify document.', 'Close', { duration: 3500 }); }
      });
    } else if (item.canInlineComplete && item.rawTask?.id) {
      this.advocateApi.updateTask(item.rawTask.id, { ...item.rawTask, status: 'COMPLETED' }).subscribe({
        next: () => { this.busyActionId = null; this.snackBar.open(`Completed "${item.rawTask?.title}"`, 'OK', { duration: 3000 }); this.loadDashboard(); },
        error: () => { this.busyActionId = null; this.snackBar.open('Could not update task.', 'Close', { duration: 3500 }); }
      });
    } else if (item.canInlineComplete && item.rawPendingAction?.id) {
      this.advocateApi.updatePendingAction(item.rawPendingAction.id, { ...item.rawPendingAction, status: 'COMPLETED', resolutionNotes: 'Completed from Action Dashboard' }).subscribe({
        next: () => { this.busyActionId = null; this.snackBar.open(`Marked complete: "${item.rawPendingAction?.title}"`, 'OK', { duration: 3000 }); this.loadDashboard(); },
        error: () => { this.busyActionId = null; this.snackBar.open('Could not update pending action.', 'Close', { duration: 3500 }); }
      });
    } else {
      this.busyActionId = null;
    }
  }
}
