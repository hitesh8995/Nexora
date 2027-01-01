// Proposed Phase 4 REST contract. No API call or credential storage in Phase 3.
export type DocumentType = 'PASSPORT' | 'NATIONAL_ID' | 'DRIVING_LICENSE'
export interface ApplicationRequest {
  fullName: string
  email: string
  employer: string
  annualSalary: number
  documentType: DocumentType
  documentNumber: string
  existingCreditCards: number
}
export type CreditScore = 50 | 150 | 300 | 500
export type CardType = 'PLATINUM' | 'GOLD' | 'VISA'
export type ApplicationStatus = 'SUBMITTED' | 'CREDIT_CHECK_PENDING' | 'APPROVED' | 'ADDITIONAL_DOCUMENTS_REQUIRED'
export type ApplicationResponse = { applicationId: string } & (
  | { status: 'SUBMITTED' | 'CREDIT_CHECK_PENDING'; creditScore: null; cardType: null; creditLimit: null }
  | { status: 'ADDITIONAL_DOCUMENTS_REQUIRED'; creditScore: 50; cardType: null; creditLimit: null }
  | { status: 'APPROVED'; creditScore: 500; cardType: 'PLATINUM'; creditLimit: 40000 }
  | { status: 'APPROVED'; creditScore: 300; cardType: 'GOLD'; creditLimit: 20000 }
  | { status: 'APPROVED'; creditScore: 150; cardType: 'VISA'; creditLimit: 10000 }
)
export const applicationStatusLabels: Record<ApplicationStatus, string> = {
  SUBMITTED: 'Application submitted',
  CREDIT_CHECK_PENDING: 'Credit check pending',
  APPROVED: 'Application approved',
  ADDITIONAL_DOCUMENTS_REQUIRED: 'Additional documents required',
}
