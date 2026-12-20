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
          <p class="cf-page-subtitle">Representing Counsel: <strong>{{ dashboard.advocateName }}</strong> ({{ dashboard.advocateEmail }} · {{ dashboard.advocatePhone }})</p>
        </div>
        <div style="display:flex;gap:10px;flex-wrap:wrap;">
          <a mat-flat-button class="cf-btn-primary" routerLink="/client/documents"><mat-icon>upload_file</mat-icon> Upload Document</a>
          <a mat-stroked-button class="cf-btn-outline" routerLink="/client/requests"><mat-icon>mark_chat_unread</mat-icon> View Requests</a>
        </div>
      </div>

      <!-- CENTERPIECE: MY REQUIRED ACTIONS -->
      <section class="client-action-panel">
        <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:14px;flex-wrap:wrap;gap:10px;">
          <div style="display:flex;align-items:center;gap:10px;">
            <span class="client-action-icon"><mat-icon>task_alt</mat-icon></span>
            <div>
              <h2 style="margin:0;font-size:18px;font-weight:800;color:var(--cf-navy);">My Required Actions</h2>
              <div style="font-size:12.5px;color:var(--cf-text-secondary);">Items your advocate needs from you right now to keep your cases moving.</div>
            </div>
          </div>
          <span class="cf-badge" [ngClass]="totalRequiredActions > 0 ? 'badge-peach' : 'badge-mint'">{{ totalRequiredActions }} pending</span>
        </div>

        <div *ngIf="totalRequiredActions > 0; else allClear" style="display:flex;flex-direction:column;gap:10px;">
          <div *ngFor="let doc of actionRequiredDocs" class="cf-action-card" [ngClass]="doc.status==='REJECTED' ? 'priority-CRITICAL' : 'priority-HIGH'">
            <div style="flex:1;min-width:0;">
              <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;margin-bottom:4px;">
                <span class="cf-badge" [ngClass]="doc.status==='REJECTED' ? 'badge-blush' : 'badge-peach'">
                  <mat-icon>{{ doc.status==='REJECTED' ? 'error' : 'cloud_upload' }}</mat-icon>
                  {{ doc.status==='REJECTED' ? 'Re-upload Required' : 'Document Required' }}
                </span>
                <span style="font-size:12px;font-weight:700;color:var(--cf-navy);">{{ doc.caseNumber }}</span>
              </div>
              <div style="font-size:14.5px;font-weight:700;color:var(--cf-navy);">{{ doc.title }}</div>
              <div style="font-size:12.5px;color:var(--cf-text-secondary);margin-top:2px;">{{ doc.verificationRemarks || ('Category: ' + doc.category + ' — Upload PDF, JPG, PNG, or DOCX.') }}</div>
            </div>
            <a mat-flat-button class="cf-btn-primary" routerLink="/client/documents"><mat-icon>upload_file</mat-icon> Upload Now</a>
          </div>

          <div *ngFor="let req of actionRequiredRequests" class="cf-action-card" [ngClass]="req.overdue ? 'priority-CRITICAL' : 'priority-HIGH'">
            <div style="flex:1;min-width:0;">
              <div style="display:flex;align-items:center;gap:8px;flex-wrap:wrap;margin-bottom:4px;">
                <span class="cf-badge" [ngClass]="req.overdue ? 'badge-blush' : 'badge-lavender'">
                  <mat-icon>{{ req.overdue ? 'warning' : 'question_answer' }}</mat-icon>
                  {{ req.status==='NEEDS_REVISION' ? 'Revision Requested' : 'Advocate Request' }}
                </span>
                <span style="font-size:12px;font-weight:700;color:var(--cf-navy);">{{ req.caseNumber }}</span>
                <span style="font-size:12px;color:var(--cf-text-secondary);">Due: {{ req.dueDate | date:'dd MMM yyyy' }}</span>
              </div>
              <div style="font-size:14.5px;font-weight:700;color:var(--cf-navy);">{{ req.title }}</div>
              <div style="font-size:12.5px;color:var(--cf-text-secondary);margin-top:2px;">{{ req.instructions }}</div>
            </div>
            <a mat-flat-button class="cf-btn-primary" routerLink="/client/requests"><mat-icon>reply</mat-icon> Respond</a>
          </div>
        </div>

        <ng-template #allClear>
          <div class="cf-empty-state">
            <mat-icon>check_circle_outline</mat-icon>
            <div style="font-size:14.5px;font-weight:700;color:var(--cf-navy);">You're all caught up</div>
            <div style="font-size:13px;">No pending document uploads or requests require your response right now.</div>
          </div>
        </ng-template>
      </section>

      <div class="cf-section-header"><h3 class="cf-section-title"><mat-icon>analytics</mat-icon> At a Glance</h3></div>
      <div class="cf-grid-4">
        <a class="cf-stat-card" routerLink="/client/my-cases"><div><div class="cf-stat-value">{{ dashboard.assignedCasesCount }}</div><div class="cf-stat-label">My Active Cases</div></div><div class="cf-stat-icon badge-blue"><mat-icon>folder_special</mat-icon></div></a>
        <a class="cf-stat-card" routerLink="/client/hearings"><div><div class="cf-stat-value">{{ dashboard.upcomingHearingsCount }}</div><div class="cf-stat-label">Upcoming Hearings</div></div><div class="cf-stat-icon badge-mint"><mat-icon>event</mat-icon></div></a>
        <a class="cf-stat-card" routerLink="/client/documents"><div><div class="cf-stat-value">{{ dashboard.requiredDocumentsCount }}</div><div class="cf-stat-label">Documents Needed</div></div><div class="cf-stat-icon badge-peach"><mat-icon>cloud_upload</mat-icon></div></a>
        <a class="cf-stat-card" routerLink="/client/requests"><div><div class="cf-stat-value">{{ dashboard.pendingRequestsCount }}</div><div class="cf-stat-label">Open Requests</div></div><div class="cf-stat-icon badge-lavender"><mat-icon>mark_chat_unread</mat-icon></div></a>
      </div>

      <div class="cf-grid-2">
        <div class="cf-card">
          <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;"><h3 style="margin:0;font-size:15.5px;font-weight:700;">My Cases</h3><a routerLink="/client/my-cases" class="cf-section-link">View Progress →</a></div>
          <div class="cf-table-wrap"><table class="cf-table"><thead><tr><th>Case</th><th>Court</th><th>Status</th></tr></thead><tbody>
            <tr *ngFor="let c of dashboard.assignedCases">
              <td><a [routerLink]="['/client/my-cases', c.id]" style="font-weight:700;color:var(--cf-navy);text-decoration:none;">{{ c.caseNumber }}</a><div style="font-size:12px;color:var(--cf-text-secondary);">{{ c.title }}</div></td>
              <td>{{ c.courtName }}</td>
              <td><span class="cf-badge badge-blue">{{ c.status }}</span></td>
            </tr>
          </tbody></table></div>
        </div>

        <div class="cf-card">
          <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;"><h3 style="margin:0;font-size:15.5px;font-weight:700;">Upcoming Hearings</h3><a routerLink="/client/hearings" class="cf-section-link">All Hearings →</a></div>
          <div class="cf-table-wrap" *ngIf="dashboard.upcomingHearings.length > 0; else noH"><table class="cf-table"><thead><tr><th>Case</th><th>Date & Time</th><th>Purpose</th></tr></thead><tbody>
            <tr *ngFor="let h of dashboard.upcomingHearings">
              <td><strong>{{ h.caseNumber }}</strong></td>
              <td><span class="cf-badge badge-mint">{{ h.hearingDate | date:'dd MMM, hh:mm a' }}</span></td>
              <td>{{ h.purpose }}</td>
            </tr>
          </tbody></table></div>
          <ng-template #noH><div class="cf-empty-state">No upcoming court hearings scheduled yet.</div></ng-template>
        </div>
      </div>

      <div class="cf-card">
        <h3 style="margin:0 0 12px;font-size:15.5px;font-weight:700;">Recent Case Updates</h3>
        <div *ngIf="dashboard.recentCaseUpdates.length > 0; else noU">
          <div *ngFor="let u of dashboard.recentCaseUpdates; let last = last" style="padding:11px 0;" [style.border-bottom]="last ? 'none' : '1px solid var(--cf-border)'">
            <div style="display:flex;justify-content:space-between;gap:10px;flex-wrap:wrap;"><strong style="color:var(--cf-navy);">{{ u.title }}</strong><span class="cf-badge badge-blue">{{ u.caseNumber }}</span></div>
            <p style="margin:4px 0;font-size:13px;color:var(--cf-text-secondary);">{{ u.details }}</p>
            <div style="font-size:11.5px;color:var(--cf-text-muted);">{{ u.createdAt | date:'dd MMM yyyy, hh:mm a' }}</div>
          </div>
        </div>
        <ng-template #noU><div class="cf-empty-state">No updates posted yet.</div></ng-template>
      </div>
    </div>
  `,
  styles: [`
    .client-action-panel { background:#fff; border:1px solid var(--cf-border-strong); border-radius:var(--cf-radius-lg); box-shadow:var(--cf-shadow-md); padding:20px 22px; margin-bottom:12px; }
    .client-action-icon { width:34px; height:34px; border-radius:9px; background:var(--cf-navy); color:#fff; display:inline-flex; align-items:center; justify-content:center; }
  `]
})
export class ClientDashboardComponent implements OnInit {
  dashboard: ClientDashboardModel | null = null;
  constructor(private clientApi: ClientApiService) {}
  get actionRequiredDocs(): DocumentModel[] { return this.dashboard ? this.dashboard.requiredAndSubmittedDocuments.filter(d => d.status === 'REQUIRED' || d.status === 'REJECTED') : []; }
  get actionRequiredRequests(): ClientRequestModel[] { return this.dashboard ? this.dashboard.pendingRequests.filter(r => r.status === 'PENDING_CLIENT' || r.status === 'NEEDS_REVISION') : []; }
  get totalRequiredActions(): number { return this.actionRequiredDocs.length + this.actionRequiredRequests.length; }
  ngOnInit(): void { this.clientApi.getDashboard().subscribe(d => (this.dashboard = d)); }
}
