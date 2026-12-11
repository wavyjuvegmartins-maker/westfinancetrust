-- Admins can mark a bank account inactive or dormant (and back to active).
-- Neither status can move money: post_transaction and can_transact already
-- require status = 'active', so deposits, withdrawals, transfers, bill pay and
-- interest all stop until an admin reactivates the account. The balance stays
-- visible to the customer.

alter type public.account_status add value if not exists 'inactive';
alter type public.account_status add value if not exists 'dormant';
