//
//  TestRunnerExampleApp.swift
//  TestRunnerExample
//

import SwiftUI
import ACHTransfers
import ATMLocator
import AccessibilityOptions
import AccountOpening
import AccountRecovery
import AccountSecurity
import Accounts
import Activity
import Alerts
import Appointments
import AutoLoans
import Autopay
import BalanceTransfers
import Beneficiaries
import BillPay
import Branches
import Budgeting
import CardActivation
import CardControls
import Cards
import CashAdvance
import Cashback
import Certificates
import Chat
import CheckDeposit
import Counter
import CreditLimit
import CreditMonitoring
import CreditScore
import DebtPayoff
import Deposits
import DirectDeposit
import Disputes
import ExternalAccounts
import FeeWaivers
import Feedback
import FraudAlerts
import Greetings
import HelpCenter
import HomeEquity
import IdentityCheck
import Insights
import Investments
import LanguageSettings
import Loans
import LoginHistory
import MerchantDisputes
import Messaging
import Mortgage
import NetWorth
import Notifications
import Offers
import Onboarding
import Overdraft
import P2PTransfers
import PaperlessSettings
import PartnerOffers
import PasswordReset
import PaymentHistory
import Payments
import PointsRedemption
import Preferences
import Profile
import Promotions
import QuickActions
import RecurringPayments
import Referrals
import Rewards
import RoundUps
import SavingsGoals
import Search
import SecureInbox
import Settings
import SpendingAnalysis
import Statements
import Subscriptions
import Support
import Surveys
import TaxDocuments
import ThemeSettings
import Transfers
import TravelNotices
import TrustedDevices
import Tutorials
import TwoFactor
import Verification
import VirtualCards
import Wallet
import WidgetConfig
import WireTransfers

/// One row in the main feature list.
struct FeatureEntry: Identifiable {
    let id: String
    let title: String
    let view: AnyView
}

enum FeatureRegistry {
    static func makeEntries() -> [FeatureEntry] {
        var entries: [FeatureEntry] = []
        entries.append(FeatureEntry(id: "greetings_link", title: "Greetings", view: AnyView(Greetings.makeView())))
        entries.append(FeatureEntry(id: "counter_link", title: "Counter", view: AnyView(Counter.makeView())))
        entries.append(FeatureEntry(id: "accounts_link", title: "Accounts", view: AnyView(Accounts.makeView())))
        entries.append(FeatureEntry(id: "payments_link", title: "Payments", view: AnyView(Payments.makeView())))
        entries.append(FeatureEntry(id: "onboarding_link", title: "Onboarding", view: AnyView(Onboarding.makeView())))
        entries.append(FeatureEntry(id: "settings_link", title: "Settings", view: AnyView(Settings.makeView())))
        entries.append(FeatureEntry(id: "achtransfers_link", title: "ACHTransfers", view: AnyView(ACHTransfers.makeView())))
        entries.append(FeatureEntry(id: "atmlocator_link", title: "ATMLocator", view: AnyView(ATMLocator.makeView())))
        entries.append(FeatureEntry(id: "accessibilityoptions_link", title: "AccessibilityOptions", view: AnyView(AccessibilityOptions.makeView())))
        entries.append(FeatureEntry(id: "accountopening_link", title: "AccountOpening", view: AnyView(AccountOpening.makeView())))
        entries.append(FeatureEntry(id: "accountrecovery_link", title: "AccountRecovery", view: AnyView(AccountRecovery.makeView())))
        entries.append(FeatureEntry(id: "accountsecurity_link", title: "AccountSecurity", view: AnyView(AccountSecurity.makeView())))
        entries.append(FeatureEntry(id: "activity_link", title: "Activity", view: AnyView(Activity.makeView())))
        entries.append(FeatureEntry(id: "alerts_link", title: "Alerts", view: AnyView(Alerts.makeView())))
        entries.append(FeatureEntry(id: "appointments_link", title: "Appointments", view: AnyView(Appointments.makeView())))
        entries.append(FeatureEntry(id: "autoloans_link", title: "AutoLoans", view: AnyView(AutoLoans.makeView())))
        entries.append(FeatureEntry(id: "autopay_link", title: "Autopay", view: AnyView(Autopay.makeView())))
        entries.append(FeatureEntry(id: "balancetransfers_link", title: "BalanceTransfers", view: AnyView(BalanceTransfers.makeView())))
        entries.append(FeatureEntry(id: "beneficiaries_link", title: "Beneficiaries", view: AnyView(Beneficiaries.makeView())))
        entries.append(FeatureEntry(id: "billpay_link", title: "BillPay", view: AnyView(BillPay.makeView())))
        entries.append(FeatureEntry(id: "branches_link", title: "Branches", view: AnyView(Branches.makeView())))
        entries.append(FeatureEntry(id: "budgeting_link", title: "Budgeting", view: AnyView(Budgeting.makeView())))
        entries.append(FeatureEntry(id: "cardactivation_link", title: "CardActivation", view: AnyView(CardActivation.makeView())))
        entries.append(FeatureEntry(id: "cardcontrols_link", title: "CardControls", view: AnyView(CardControls.makeView())))
        entries.append(FeatureEntry(id: "cards_link", title: "Cards", view: AnyView(Cards.makeView())))
        entries.append(FeatureEntry(id: "cashadvance_link", title: "CashAdvance", view: AnyView(CashAdvance.makeView())))
        entries.append(FeatureEntry(id: "cashback_link", title: "Cashback", view: AnyView(Cashback.makeView())))
        entries.append(FeatureEntry(id: "certificates_link", title: "Certificates", view: AnyView(Certificates.makeView())))
        entries.append(FeatureEntry(id: "chat_link", title: "Chat", view: AnyView(Chat.makeView())))
        entries.append(FeatureEntry(id: "checkdeposit_link", title: "CheckDeposit", view: AnyView(CheckDeposit.makeView())))
        entries.append(FeatureEntry(id: "creditlimit_link", title: "CreditLimit", view: AnyView(CreditLimit.makeView())))
        entries.append(FeatureEntry(id: "creditmonitoring_link", title: "CreditMonitoring", view: AnyView(CreditMonitoring.makeView())))
        entries.append(FeatureEntry(id: "creditscore_link", title: "CreditScore", view: AnyView(CreditScore.makeView())))
        entries.append(FeatureEntry(id: "debtpayoff_link", title: "DebtPayoff", view: AnyView(DebtPayoff.makeView())))
        entries.append(FeatureEntry(id: "deposits_link", title: "Deposits", view: AnyView(Deposits.makeView())))
        entries.append(FeatureEntry(id: "directdeposit_link", title: "DirectDeposit", view: AnyView(DirectDeposit.makeView())))
        entries.append(FeatureEntry(id: "disputes_link", title: "Disputes", view: AnyView(Disputes.makeView())))
        entries.append(FeatureEntry(id: "externalaccounts_link", title: "ExternalAccounts", view: AnyView(ExternalAccounts.makeView())))
        entries.append(FeatureEntry(id: "feewaivers_link", title: "FeeWaivers", view: AnyView(FeeWaivers.makeView())))
        entries.append(FeatureEntry(id: "feedback_link", title: "Feedback", view: AnyView(Feedback.makeView())))
        entries.append(FeatureEntry(id: "fraudalerts_link", title: "FraudAlerts", view: AnyView(FraudAlerts.makeView())))
        entries.append(FeatureEntry(id: "helpcenter_link", title: "HelpCenter", view: AnyView(HelpCenter.makeView())))
        entries.append(FeatureEntry(id: "homeequity_link", title: "HomeEquity", view: AnyView(HomeEquity.makeView())))
        entries.append(FeatureEntry(id: "identitycheck_link", title: "IdentityCheck", view: AnyView(IdentityCheck.makeView())))
        entries.append(FeatureEntry(id: "insights_link", title: "Insights", view: AnyView(Insights.makeView())))
        entries.append(FeatureEntry(id: "investments_link", title: "Investments", view: AnyView(Investments.makeView())))
        entries.append(FeatureEntry(id: "languagesettings_link", title: "LanguageSettings", view: AnyView(LanguageSettings.makeView())))
        entries.append(FeatureEntry(id: "loans_link", title: "Loans", view: AnyView(Loans.makeView())))
        entries.append(FeatureEntry(id: "loginhistory_link", title: "LoginHistory", view: AnyView(LoginHistory.makeView())))
        entries.append(FeatureEntry(id: "merchantdisputes_link", title: "MerchantDisputes", view: AnyView(MerchantDisputes.makeView())))
        entries.append(FeatureEntry(id: "messaging_link", title: "Messaging", view: AnyView(Messaging.makeView())))
        entries.append(FeatureEntry(id: "mortgage_link", title: "Mortgage", view: AnyView(Mortgage.makeView())))
        entries.append(FeatureEntry(id: "networth_link", title: "NetWorth", view: AnyView(NetWorth.makeView())))
        entries.append(FeatureEntry(id: "notifications_link", title: "Notifications", view: AnyView(Notifications.makeView())))
        entries.append(FeatureEntry(id: "offers_link", title: "Offers", view: AnyView(Offers.makeView())))
        entries.append(FeatureEntry(id: "overdraft_link", title: "Overdraft", view: AnyView(Overdraft.makeView())))
        entries.append(FeatureEntry(id: "p2ptransfers_link", title: "P2PTransfers", view: AnyView(P2PTransfers.makeView())))
        entries.append(FeatureEntry(id: "paperlesssettings_link", title: "PaperlessSettings", view: AnyView(PaperlessSettings.makeView())))
        entries.append(FeatureEntry(id: "partneroffers_link", title: "PartnerOffers", view: AnyView(PartnerOffers.makeView())))
        entries.append(FeatureEntry(id: "passwordreset_link", title: "PasswordReset", view: AnyView(PasswordReset.makeView())))
        entries.append(FeatureEntry(id: "paymenthistory_link", title: "PaymentHistory", view: AnyView(PaymentHistory.makeView())))
        entries.append(FeatureEntry(id: "pointsredemption_link", title: "PointsRedemption", view: AnyView(PointsRedemption.makeView())))
        entries.append(FeatureEntry(id: "preferences_link", title: "Preferences", view: AnyView(Preferences.makeView())))
        entries.append(FeatureEntry(id: "profile_link", title: "Profile", view: AnyView(Profile.makeView())))
        entries.append(FeatureEntry(id: "promotions_link", title: "Promotions", view: AnyView(Promotions.makeView())))
        entries.append(FeatureEntry(id: "quickactions_link", title: "QuickActions", view: AnyView(QuickActions.makeView())))
        entries.append(FeatureEntry(id: "recurringpayments_link", title: "RecurringPayments", view: AnyView(RecurringPayments.makeView())))
        entries.append(FeatureEntry(id: "referrals_link", title: "Referrals", view: AnyView(Referrals.makeView())))
        entries.append(FeatureEntry(id: "rewards_link", title: "Rewards", view: AnyView(Rewards.makeView())))
        entries.append(FeatureEntry(id: "roundups_link", title: "RoundUps", view: AnyView(RoundUps.makeView())))
        entries.append(FeatureEntry(id: "savingsgoals_link", title: "SavingsGoals", view: AnyView(SavingsGoals.makeView())))
        entries.append(FeatureEntry(id: "search_link", title: "Search", view: AnyView(Search.makeView())))
        entries.append(FeatureEntry(id: "secureinbox_link", title: "SecureInbox", view: AnyView(SecureInbox.makeView())))
        entries.append(FeatureEntry(id: "spendinganalysis_link", title: "SpendingAnalysis", view: AnyView(SpendingAnalysis.makeView())))
        entries.append(FeatureEntry(id: "statements_link", title: "Statements", view: AnyView(Statements.makeView())))
        entries.append(FeatureEntry(id: "subscriptions_link", title: "Subscriptions", view: AnyView(Subscriptions.makeView())))
        entries.append(FeatureEntry(id: "support_link", title: "Support", view: AnyView(Support.makeView())))
        entries.append(FeatureEntry(id: "surveys_link", title: "Surveys", view: AnyView(Surveys.makeView())))
        entries.append(FeatureEntry(id: "taxdocuments_link", title: "TaxDocuments", view: AnyView(TaxDocuments.makeView())))
        entries.append(FeatureEntry(id: "themesettings_link", title: "ThemeSettings", view: AnyView(ThemeSettings.makeView())))
        entries.append(FeatureEntry(id: "transfers_link", title: "Transfers", view: AnyView(Transfers.makeView())))
        entries.append(FeatureEntry(id: "travelnotices_link", title: "TravelNotices", view: AnyView(TravelNotices.makeView())))
        entries.append(FeatureEntry(id: "trusteddevices_link", title: "TrustedDevices", view: AnyView(TrustedDevices.makeView())))
        entries.append(FeatureEntry(id: "tutorials_link", title: "Tutorials", view: AnyView(Tutorials.makeView())))
        entries.append(FeatureEntry(id: "twofactor_link", title: "TwoFactor", view: AnyView(TwoFactor.makeView())))
        entries.append(FeatureEntry(id: "verification_link", title: "Verification", view: AnyView(Verification.makeView())))
        entries.append(FeatureEntry(id: "virtualcards_link", title: "VirtualCards", view: AnyView(VirtualCards.makeView())))
        entries.append(FeatureEntry(id: "wallet_link", title: "Wallet", view: AnyView(Wallet.makeView())))
        entries.append(FeatureEntry(id: "widgetconfig_link", title: "WidgetConfig", view: AnyView(WidgetConfig.makeView())))
        entries.append(FeatureEntry(id: "wiretransfers_link", title: "WireTransfers", view: AnyView(WireTransfers.makeView())))
        return entries
    }
}

@main
struct TestRunnerExampleApp: App {
    private let entries = FeatureRegistry.makeEntries()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                List(entries) { entry in
                    NavigationLink(entry.title) {
                        entry.view
                    }
                    .accessibilityIdentifier(entry.id)
                }
                .navigationTitle("Test Runner Example")
                .accessibilityIdentifier("main_list")
            }
        }
    }
}
