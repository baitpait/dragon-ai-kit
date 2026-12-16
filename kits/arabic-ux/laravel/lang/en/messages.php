<?php

// رسائل الحالات للتطبيق (Dragon · بيت البرمجيات · MIT). الاستعمال: __('messages.success.saved')

return [
    'loading' => [
        'default' => 'Loading…',
        'saving' => 'Saving…',
        'sending' => 'Sending…',
        'uploading' => 'Uploading… :percent%',
        'payment' => 'Confirming your payment. Don\'t close this page or pay again.',
        'slow' => 'This is taking longer than usual. We\'re still working on it.',
    ],
    'success' => [
        'saved' => 'Saved.',
        'created' => 'Added :item.',
        'updated' => 'Changes to :item saved.',
        'deleted' => 'Deleted :item.',
        'deleted_undo' => 'Deleted :item. Undo?',
        'sent' => 'Sent. You\'ll get a reply by :channel.',
        'payment' => 'Payment received: :amount. Reference :reference.',
        'booking' => 'Booked :item on :date. Booking number :reference.',
        'uploaded' => 'File uploaded.',
    ],
    'pending' => [
        'payment' => 'We haven\'t received payment confirmation yet. Don\'t pay again. We\'ll notify you, or check "My orders" shortly.',
        'review' => 'Your request is under review. You\'ll hear back within :time.',
        'unknown' => 'We couldn\'t confirm whether this went through. Check :place before trying again.',
    ],
    'error' => [
        'generic' => 'Something went wrong on our side. Try again shortly. If it continues, contact us with reference :reference.',
        'network' => 'No internet connection. What you entered is kept; try again when you\'re back online.',
        'timeout' => 'This took too long. Check whether it went through before trying again.',
        'session_expired' => 'Your session expired. Sign in again; what you entered will be kept.',
        'forbidden' => 'You don\'t have permission to do this. If you should, contact :who.',
        'not_found' => ':item doesn\'t exist or was deleted.',
        'form' => 'There are :count fields to fix. Fix them and try again.',
        'duplicate_submit' => 'This was already submitted. We didn\'t create a duplicate.',
        'payment_failed' => 'Payment failed and you weren\'t charged. Try another card or payment method.',
        'upload_size' => 'The file is larger than allowed (:max). Shrink it or choose another file.',
        'upload_type' => 'This file type isn\'t allowed. Allowed: :types.',
        'too_many_attempts' => 'Too many attempts. Wait :seconds seconds and try again.',
        'login' => 'Email or password is incorrect.',
        'reset_sent' => 'If that email is registered, you\'ll receive a reset link.',
    ],
    'empty' => [
        'first_use' => 'No :items yet. Start with ":action".',
        'no_results' => 'No results for ":query". Try another word or remove some filters.',
        'no_access' => 'You don\'t have access to :items. Contact :who.',
        'load_failed' => 'We couldn\'t load :items. Try again.',
    ],
    'confirm' => [
        'delete' => 'Delete :item?',
        'delete_permanent' => 'This will permanently delete :item and :related. This can\'t be undone. Type ":word" to confirm.',
        'pay' => 'You\'ll pay :amount to :to. Continue?',
        'leave' => 'You have unsaved changes. Leave without saving?',
    ],
    'action' => [
        'retry' => 'Try again',
        'undo' => 'Undo',
        'cancel' => 'Cancel',
        'save' => 'Save',
        'continue' => 'Continue',
        'contact' => 'Contact us',
    ],
];
