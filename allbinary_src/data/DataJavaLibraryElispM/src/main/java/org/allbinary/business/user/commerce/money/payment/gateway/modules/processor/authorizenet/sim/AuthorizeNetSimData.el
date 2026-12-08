;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim

(defclass AuthorizeNetSimData (JObject)
  ())

(defvar AuthorizeNetSimData.jcell_X_FP_HASH :jnone)
(defun AuthorizeNetSimData.jstatic_X_FP_HASH ()
  (when (eq AuthorizeNetSimData.jcell_X_FP_HASH :jnone) (setq AuthorizeNetSimData.jcell_X_FP_HASH nil) (setq AuthorizeNetSimData.jcell_X_FP_HASH "x_fp_hash"))
  AuthorizeNetSimData.jcell_X_FP_HASH)
(defun AuthorizeNetSimData.jset_X_FP_HASH (value) (setq AuthorizeNetSimData.jcell_X_FP_HASH value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_FP_HASH AuthorizeNetSimData.jset_X_FP_HASH)

(defvar AuthorizeNetSimData.jcell_X_FP_SEQUENCE :jnone)
(defun AuthorizeNetSimData.jstatic_X_FP_SEQUENCE ()
  (when (eq AuthorizeNetSimData.jcell_X_FP_SEQUENCE :jnone) (setq AuthorizeNetSimData.jcell_X_FP_SEQUENCE nil) (setq AuthorizeNetSimData.jcell_X_FP_SEQUENCE "x_fp_sequence"))
  AuthorizeNetSimData.jcell_X_FP_SEQUENCE)
(defun AuthorizeNetSimData.jset_X_FP_SEQUENCE (value) (setq AuthorizeNetSimData.jcell_X_FP_SEQUENCE value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_FP_SEQUENCE AuthorizeNetSimData.jset_X_FP_SEQUENCE)

(defvar AuthorizeNetSimData.jcell_X_FP_TIMESTAMP :jnone)
(defun AuthorizeNetSimData.jstatic_X_FP_TIMESTAMP ()
  (when (eq AuthorizeNetSimData.jcell_X_FP_TIMESTAMP :jnone) (setq AuthorizeNetSimData.jcell_X_FP_TIMESTAMP nil) (setq AuthorizeNetSimData.jcell_X_FP_TIMESTAMP "x_fp_timestamp"))
  AuthorizeNetSimData.jcell_X_FP_TIMESTAMP)
(defun AuthorizeNetSimData.jset_X_FP_TIMESTAMP (value) (setq AuthorizeNetSimData.jcell_X_FP_TIMESTAMP value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_FP_TIMESTAMP AuthorizeNetSimData.jset_X_FP_TIMESTAMP)

(defvar AuthorizeNetSimData.jcell_X_SHOW_FORM :jnone)
(defun AuthorizeNetSimData.jstatic_X_SHOW_FORM ()
  (when (eq AuthorizeNetSimData.jcell_X_SHOW_FORM :jnone) (setq AuthorizeNetSimData.jcell_X_SHOW_FORM nil) (setq AuthorizeNetSimData.jcell_X_SHOW_FORM "x_show_form"))
  AuthorizeNetSimData.jcell_X_SHOW_FORM)
(defun AuthorizeNetSimData.jset_X_SHOW_FORM (value) (setq AuthorizeNetSimData.jcell_X_SHOW_FORM value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_SHOW_FORM AuthorizeNetSimData.jset_X_SHOW_FORM)

(defvar AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM :jnone)
(defun AuthorizeNetSimData.jstatic_X_HEADER_HTML_PAYMENT_FORM ()
  (when (eq AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM :jnone) (setq AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM nil) (setq AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM "x_header_html_payment_form"))
  AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM)
(defun AuthorizeNetSimData.jset_X_HEADER_HTML_PAYMENT_FORM (value) (setq AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_HEADER_HTML_PAYMENT_FORM AuthorizeNetSimData.jset_X_HEADER_HTML_PAYMENT_FORM)

(defvar AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM :jnone)
(defun AuthorizeNetSimData.jstatic_X_FOOTER_HTML_PAYMENT_FORM ()
  (when (eq AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM :jnone) (setq AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM nil) (setq AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM "x_footer_html_payment_form"))
  AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM)
(defun AuthorizeNetSimData.jset_X_FOOTER_HTML_PAYMENT_FORM (value) (setq AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_FOOTER_HTML_PAYMENT_FORM AuthorizeNetSimData.jset_X_FOOTER_HTML_PAYMENT_FORM)

(defvar AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT :jnone)
(defun AuthorizeNetSimData.jstatic_X_HEADER_HTML_RECEIPT ()
  (when (eq AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT :jnone) (setq AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT nil) (setq AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT "x_header_html_receipt"))
  AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT)
(defun AuthorizeNetSimData.jset_X_HEADER_HTML_RECEIPT (value) (setq AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_HEADER_HTML_RECEIPT AuthorizeNetSimData.jset_X_HEADER_HTML_RECEIPT)

(defvar AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT :jnone)
(defun AuthorizeNetSimData.jstatic_X_FOOTER_HTML_RECEIPT ()
  (when (eq AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT :jnone) (setq AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT nil) (setq AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT "x_footer_html_receipt"))
  AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT)
(defun AuthorizeNetSimData.jset_X_FOOTER_HTML_RECEIPT (value) (setq AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_FOOTER_HTML_RECEIPT AuthorizeNetSimData.jset_X_FOOTER_HTML_RECEIPT)

(defvar AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT :jnone)
(defun AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_TEXT ()
  (when (eq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT :jnone) (setq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT nil) (setq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT "x_receipt_link_text"))
  AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT)
(defun AuthorizeNetSimData.jset_X_RECEIPT_LINK_TEXT (value) (setq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_TEXT AuthorizeNetSimData.jset_X_RECEIPT_LINK_TEXT)

(defvar AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL :jnone)
(defun AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_URL ()
  (when (eq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL :jnone) (setq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL nil) (setq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL "x_receipt_link_url"))
  AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL)
(defun AuthorizeNetSimData.jset_X_RECEIPT_LINK_URL (value) (setq AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_URL AuthorizeNetSimData.jset_X_RECEIPT_LINK_URL)

(defvar AuthorizeNetSimData.jcell_X_LOGO_URL :jnone)
(defun AuthorizeNetSimData.jstatic_X_LOGO_URL ()
  (when (eq AuthorizeNetSimData.jcell_X_LOGO_URL :jnone) (setq AuthorizeNetSimData.jcell_X_LOGO_URL nil) (setq AuthorizeNetSimData.jcell_X_LOGO_URL "x_logo_url"))
  AuthorizeNetSimData.jcell_X_LOGO_URL)
(defun AuthorizeNetSimData.jset_X_LOGO_URL (value) (setq AuthorizeNetSimData.jcell_X_LOGO_URL value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_LOGO_URL AuthorizeNetSimData.jset_X_LOGO_URL)

(defvar AuthorizeNetSimData.jcell_X_BACKGROUND_URL :jnone)
(defun AuthorizeNetSimData.jstatic_X_BACKGROUND_URL ()
  (when (eq AuthorizeNetSimData.jcell_X_BACKGROUND_URL :jnone) (setq AuthorizeNetSimData.jcell_X_BACKGROUND_URL nil) (setq AuthorizeNetSimData.jcell_X_BACKGROUND_URL "x_background_url"))
  AuthorizeNetSimData.jcell_X_BACKGROUND_URL)
(defun AuthorizeNetSimData.jset_X_BACKGROUND_URL (value) (setq AuthorizeNetSimData.jcell_X_BACKGROUND_URL value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_BACKGROUND_URL AuthorizeNetSimData.jset_X_BACKGROUND_URL)

(defvar AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND :jnone)
(defun AuthorizeNetSimData.jstatic_X_COLOR_BACKGROUND ()
  (when (eq AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND :jnone) (setq AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND nil) (setq AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND "x_color_background"))
  AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND)
(defun AuthorizeNetSimData.jset_X_COLOR_BACKGROUND (value) (setq AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_COLOR_BACKGROUND AuthorizeNetSimData.jset_X_COLOR_BACKGROUND)

(defvar AuthorizeNetSimData.jcell_X_COLOR_LINK :jnone)
(defun AuthorizeNetSimData.jstatic_X_COLOR_LINK ()
  (when (eq AuthorizeNetSimData.jcell_X_COLOR_LINK :jnone) (setq AuthorizeNetSimData.jcell_X_COLOR_LINK nil) (setq AuthorizeNetSimData.jcell_X_COLOR_LINK "x_color_link"))
  AuthorizeNetSimData.jcell_X_COLOR_LINK)
(defun AuthorizeNetSimData.jset_X_COLOR_LINK (value) (setq AuthorizeNetSimData.jcell_X_COLOR_LINK value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_COLOR_LINK AuthorizeNetSimData.jset_X_COLOR_LINK)

(defvar AuthorizeNetSimData.jcell_X_COLOR_TEXT :jnone)
(defun AuthorizeNetSimData.jstatic_X_COLOR_TEXT ()
  (when (eq AuthorizeNetSimData.jcell_X_COLOR_TEXT :jnone) (setq AuthorizeNetSimData.jcell_X_COLOR_TEXT nil) (setq AuthorizeNetSimData.jcell_X_COLOR_TEXT "x_color_text"))
  AuthorizeNetSimData.jcell_X_COLOR_TEXT)
(defun AuthorizeNetSimData.jset_X_COLOR_TEXT (value) (setq AuthorizeNetSimData.jcell_X_COLOR_TEXT value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_COLOR_TEXT AuthorizeNetSimData.jset_X_COLOR_TEXT)

(defvar AuthorizeNetSimData.jcell_X_RELAY_URL :jnone)
(defun AuthorizeNetSimData.jstatic_X_RELAY_URL ()
  (when (eq AuthorizeNetSimData.jcell_X_RELAY_URL :jnone) (setq AuthorizeNetSimData.jcell_X_RELAY_URL nil) (setq AuthorizeNetSimData.jcell_X_RELAY_URL "x_relay_url"))
  AuthorizeNetSimData.jcell_X_RELAY_URL)
(defun AuthorizeNetSimData.jset_X_RELAY_URL (value) (setq AuthorizeNetSimData.jcell_X_RELAY_URL value))
(gv-define-simple-setter AuthorizeNetSimData.jstatic_X_RELAY_URL AuthorizeNetSimData.jset_X_RELAY_URL)

    
(defun AuthorizeNetSimData.jnew_0 ()
  (let ((this (make-instance 'AuthorizeNetSimData)))
    (AuthorizeNetSimData.jinit_0 this)
    this))

(defun AuthorizeNetSimData.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "AuthorizeNetSimData" "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim")

